codeunit 14280451 AQDCRMLocalizationMgt
{
    var
        SalesTaxCalc: Codeunit "Sales Tax Calculate";
        TempSalesTaxAmtLine: Record "Sales Tax Amount Line" temporary;
        TaxArea: Record "Tax Area";
        Text003: Label 'Sales Tax Breakdown:';
        Text004: Label 'Other Taxes';

        Text005: Label 'Sales Tax:';
        Text006: Label 'Tax Breakdown:';
        Text007: Label 'Total Tax:';
        Text008: Label 'Sales Tax:';
        Text010: Label 'Sales Tax (%1%):';
        CompanyInformation: Record "Company Information";

    procedure OnSalesLineOnOnAfterGetRecordnCalculateTax(var SalesHeader: Record "Sales Header"; var TempSalesLine: Record "Sales Line" temporary; var SalesTaxCalc: Codeunit "Sales Tax Calculate"; var UseExternalTaxEngine: Boolean);
    begin
        if (SalesHeader."Tax Area Code" <> '') and not UseExternalTaxEngine then
            SalesTaxCalc.AddSalesLine(TempSalesLine);
    end;

    procedure OnSalesHeaderOnPostDataItemOnCalculateTax_SalesTaxCalc(var SalesHeader: Record "Sales Header"; var TempSalesLine: Record "Sales Line" temporary; var SalesTaxCalc: Codeunit "Sales Tax Calculate";
                                                                                           var BreakdownTitle: Text; var BreakdownLabel: array[4] of Text; var BreakdownAmt: array[4] of Decimal;
                                                                                           var TaxRegNo: Text; var TaxRegLabel: Text; var TotalTaxLabel: Text; var BrkIdx: Integer; var PrevPrintOrder: Integer;
                                                                                           var PrevTaxPercent: Decimal; var UseExternalTaxEngine: Boolean; var UseDate: Date);
    begin
        if UseExternalTaxEngine then
            SalesTaxCalc.CallExternalTaxEngineForSales(SalesHeader, true)
        else
            SalesTaxCalc.EndSalesTaxCalculation(UseDate);
        SalesTaxCalc.DistTaxOverSalesLines(TempSalesLine);
        SalesTaxCalc.GetSummarizedSalesTaxTable(TempSalesTaxAmtLine);
        BrkIdx := 0;
        PrevPrintOrder := 0;
        PrevTaxPercent := 0;
        TempSalesTaxAmtLine.Reset;
        TempSalesTaxAmtLine.SetCurrentKey("Print Order", "Tax Area Code for Key", "Tax Jurisdiction Code");
        if TempSalesTaxAmtLine.Find('-') then
            repeat
                if (TempSalesTaxAmtLine."Print Order" = 0) or
                   (TempSalesTaxAmtLine."Print Order" <> PrevPrintOrder) or
                   (TempSalesTaxAmtLine."Tax %" <> PrevTaxPercent)
                then begin
                    BrkIdx := BrkIdx + 1;
                    if BrkIdx > 1 then begin
                        if TaxArea."Country/Region" = TaxArea."Country/Region"::CA then
                            BreakdownTitle := Text006
                        else
                            BreakdownTitle := Text003;
                    end;
                    if BrkIdx > ArrayLen(BreakdownAmt) then begin
                        BrkIdx := BrkIdx - 1;
                        BreakdownLabel[BrkIdx] := Text004;
                    end else
                        BreakdownLabel[BrkIdx] := StrSubstNo(TempSalesTaxAmtLine."Print Description", TempSalesTaxAmtLine."Tax %");
                end;
                BreakdownAmt[BrkIdx] := BreakdownAmt[BrkIdx] + TempSalesTaxAmtLine."Tax Amount";
            until TempSalesTaxAmtLine.Next = 0;
        if BrkIdx = 1 then begin
            Clear(BreakdownLabel);
            Clear(BreakdownAmt);
        end;
    end;

    procedure OnAfterGetRecord_SalesTaxCalc(var SalesHeader: Record "Sales Header"; var SalesTaxCalc: Codeunit "Sales Tax Calculate";
                                                var BreakdownTitle: Text; var BreakdownLabel: array[4] of Text; var BreakdownAmt: array[4] of Decimal; var TaxRegNo: Text;
                                                var TaxRegLabel: Text; var TotalTaxLabel: Text; var BrkIdx: Integer; var PrevPrintOrder: Integer;
                                                var PrevTaxPercent: Decimal; var UseExternalTaxEngine: Boolean);
    begin
        Clear(BreakdownTitle);
        Clear(BreakdownLabel);
        Clear(BreakdownAmt);
        TotalTaxLabel := Text008;
        TaxRegNo := '';
        TaxRegLabel := '';
        CompanyInformation.GET;
        if SalesHeader."Tax Area Code" <> '' then begin
            TaxArea.Get(SalesHeader."Tax Area Code");
            case TaxArea."Country/Region" of
                TaxArea."Country/Region"::US:
                    begin
                        TotalTaxLabel := Text005;
                    end;
                TaxArea."Country/Region"::CA:
                    begin
                        TotalTaxLabel := Text007;
                        TaxRegNo := CompanyInformation."VAT Registration No.";
                        TaxRegLabel := CompanyInformation.FieldCaption("VAT Registration No.");
                    end;
            end;
            UseExternalTaxEngine := TaxArea."Use External Tax Engine";
            SalesTaxCalc.StartSalesTaxCalculation;
        end;
    end;
}
