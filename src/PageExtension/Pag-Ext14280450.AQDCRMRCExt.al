pageextension 14280450 "AQD CRM RC Ext" extends "AQD CRM RC"
{
    actions
    {
        addafter(Action17)
        {
            action("AQDS&ales Statistics")
            {
                ApplicationArea = All;
                Caption = 'S&ales Statistics';
                Image = "Report";
                RunObject = Report "Customer Sales Statistics";
                ToolTip = 'View detailed information about sales to your customers.';
            }
            action("AQDSalesperson - Sales &Statistics")
            {
                ApplicationArea = All;
                Caption = 'Salesperson - Sales &Statistics';
                Image = "Report";
                RunObject = Report "Salesperson Statistics by Inv.";
                ToolTip = 'View amounts for sales, profit, invoice discount, and payment discount, as well as profit percentage, for each salesperson for a selected period. The report also shows the adjusted profit and adjusted profit percentage, which reflect any changes to the original costs of the items in the sales.';
            }
        }
    }
}
