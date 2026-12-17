pageextension 50011 TlyShipmentMethods extends "Shipment Methods"
{
    layout
    {
        addafter(Description)
        {
            field("On Water In-Transit Code"; Rec."On Water In-Transit Code")
            {
                ApplicationArea = All;
                Caption = 'On Water In-Transit Code';
                ToolTip = 'On Water In-Transit Code';
            }
        }
    }
}