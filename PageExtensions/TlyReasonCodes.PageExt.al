pageextension 50259 TlyReasonCodes extends "Reason Codes"
{
    layout
    {
        addafter(Description)
        {
            field("Warehouse Verify Required"; Rec."Warehouse Verify Required")
            {
                Caption = 'Warehouse Verify Required';
                ToolTip = 'Warehouse Verify Required';
                ApplicationArea = All;
            }
        }
    }
}