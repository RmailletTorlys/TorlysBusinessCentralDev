pageextension 50011 TlyShipmentMethods extends "Shipment Methods"
{
    layout
    {
        addafter(Description)
        {
            field("ONWATER In-Transit Code"; Rec."ONWATER In-Transit Code")
            {
                ApplicationArea = All;
                Caption = 'ONWATER In-Transit Code';
                ToolTip = 'ONWATER In-Transit Code';
            }
        }
    }
}