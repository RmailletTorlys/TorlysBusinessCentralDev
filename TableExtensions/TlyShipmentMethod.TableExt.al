tableextension 50010 TlyShipmentMethod extends "Shipment Method"
{
    fields
    {
        field(50001; "ONWATER In-Transit Code"; Integer)
        {
            Caption = 'ONWATER In-Transit Code';
            ToolTip = 'ONWATER In-Transit Code';
            TableRelation = Location where("Use As In-Transit" = const(true));
        }
    }
}