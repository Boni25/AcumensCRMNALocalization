reportextension 14280450 "AQD Sales Quote NA ext" extends "AQD Sales Quote NA"
{
    dataset
    {
        modify("Sales Comment Line")
        {
            trigger OnBeforePreDataItem()
            begin
                "Sales Comment Line".SetRange("Print On Quote", true);
            end;
        }
        modify(SalesLineComments)
        {
            trigger OnBeforePreDataItem()
            begin
                SalesLineComments.SetRange("Print On Quote", true);
            end;
        }
    }
}