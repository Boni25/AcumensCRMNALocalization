codeunit 14280450 "AQDLocalizationEventsNA"
{
    [EventSubscriber(ObjectType::Table, Database::"AQD Sales Forms Header", OnAfterValidateEvent, 'Ship-to Code', false, false)]
    local procedure AQDSalesFormsHeader_ShiptoCode_OnAfterValidateEvent(var Rec: Record "AQD Sales Forms Header")
    var
        ShiptoAddress: Record "Ship-to Address";
    begin
        Rec."Ship-to UPS Zone" := Shiptoaddress."UPS Zone"
    end;

    [EventSubscriber(ObjectType::Report, Report::"AQD Sales Quote NA", OnSalesLineOnOnAfterGetRecordnCalculateTax, '', false, false)]
    local procedure AQDSalesQuoteNA_OnSalesLineOnOnAfterGetRecordnCalculateTax(var SalesHeader: Record "Sales Header"; var SalesTaxCalc: Codeunit "Sales Tax Calculate"; var TempSalesLine: Record "Sales Line" temporary; var UseExternalTaxEngine: Boolean)
    begin
        AQDLocalizationEventsNA.OnSalesLineOnOnAfterGetRecordnCalculateTax(SalesHeader,
        TempSalesLine, SalesTaxCalc, UseExternalTaxEngine)
    end;

    [EventSubscriber(ObjectType::Report, Report::"AQD Sales Quote NA", OnSalesHeaderOnPostDataItemOnCalculateTax, '', false, false)]
    local procedure AQDSalesQuoteNA_OnSalesHeaderOnPostDataItemOnCalculateTax(var SalesHeader: Record "Sales Header"; var TempSalesLine: Record "Sales Line" temporary; var SalesTaxCalc: Codeunit "Sales Tax Calculate";
                                                   var BreakdownTitle: Text; var BreakdownLabel: array[4] of Text; var BreakdownAmt: array[4] of Decimal;
                                                   var TaxRegNo: Text; var TaxRegLabel: Text; var TotalTaxLabel: Text; var BrkIdx: Integer; var PrevPrintOrder: Integer;
                                                   var PrevTaxPercent: Decimal; var UseExternalTaxEngine: Boolean; var UseDate: Date);
    begin
        AQDLocalizationEventsNA.OnSalesHeaderOnPostDataItemOnCalculateTax_SalesTaxCalc(SalesHeader, TempSalesLine, SalesTaxCalc, BreakdownTitle, BreakdownLabel, BreakdownAmt, TaxRegNo, TaxRegLabel, TotalTaxLabel, BrkIdx,
                                                                 PrevPrintOrder, PrevTaxPercent, UseExternalTaxEngine, UseDate);
    end;

    [EventSubscriber(ObjectType::Report, Report::"AQD Sales Quote NA", OnSalesHeaderOnAfterGetRecordOnCalculateTax, '', false, false)]
    local procedure AQDSalesQuoteNA_OnSalesHeaderOnAfterGetRecordOnCalculateTax(var SalesHeader: Record "Sales Header"; var SalesTaxCalc: Codeunit "Sales Tax Calculate";
                                                          var BreakdownTitle: Text; var BreakdownLabel: array[4] of Text; var BreakdownAmt: array[4] of Decimal;
                                                          var TaxRegNo: Text; var TaxRegLabel: Text; var TotalTaxLabel: Text; var BrkIdx: Integer; var PrevPrintOrder: Integer;
                                                          var PrevTaxPercent: Decimal; var UseExternalTaxEngine: Boolean);
    begin
        AQDLocalizationEventsNA.OnAfterGetRecord_SalesTaxCalc(SalesHeader, SalesTaxCalc, BreakdownTitle, BreakdownLabel, BreakdownAmt, TaxRegNo, TaxRegLabel, TotalTaxLabel, BrkIdx,
                                                                             PrevPrintOrder, PrevTaxPercent, UseExternalTaxEngine);
    end;

    var
        AQDLocalizationEventsNA: Codeunit AQDCRMLocalizationMgt;
}
