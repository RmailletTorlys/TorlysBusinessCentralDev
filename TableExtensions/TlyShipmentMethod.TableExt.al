tableextension 50010 TlyShipmentMethod extends "Shipment Method"
{
    fields
    {
        field(50001; "ONWATER In-Transit Code"; Integer)
        {
            Caption = 'ONWATER In-Transit Code';
            ToolTip = 'ONWATER In-Transit Code';
            TableRelation = Location where("Use As In-Transit" = const(true));
            ObsoleteState = Removed;
            ObsoleteReason = 'setup as integer because I am an idiot';
        }

        field(50002; "On Water In-Transit Code"; Code[10])
        {
            Caption = 'On Water In-Transit Code';
            ToolTip = 'On Water In-Transit Code';
            TableRelation = Location where("Use As In-Transit" = const(true));
        }
    }
}