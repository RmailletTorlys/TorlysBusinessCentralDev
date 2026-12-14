table 55001 TlyFreightZone
{
    DrillDownPageID = TlyFreightZoneList;
    LookupPageID = TlyFreightZoneList;
    DataClassification = CustomerContent;
    Caption = 'Freight Zones';

    fields
    {
        field(1; "Code"; Code[10])
        {
            Caption = 'Code';
            DataClassification = CustomerContent;
        }
        field(2; "Description"; Text[150])
        {
            Caption = 'Description';
            DataClassification = CustomerContent;
        }
        field(3; "Start Date"; Date)
        {
            Caption = 'Start Date';
            DataClassification = CustomerContent;
        }
        field(4; "End Date"; Date)
        {
            Caption = 'End Date';
            DataClassification = CustomerContent;
        }
        field(5; "Rate per sqft (floor)"; Decimal)
        {
            Caption = 'Rate per sqft (floor)';
            DataClassification = CustomerContent;
        }
        field(6; "Minimum Charge"; Decimal)
        {
            Caption = 'Minimum Charge';
            DataClassification = CustomerContent;
        }
        field(7; "Rate per Roll (underlay)"; Decimal)
        {
            Caption = 'Rate per Roll (underlay)';
            DataClassification = CustomerContent;
        }
        field(8; "Rate per Case (sheet underlay)"; Decimal)
        {
            Caption = 'Rate per Case (sheet underlay)';
            DataClassification = CustomerContent;
        }
        field(9; "Minimum Charge (moulding)"; Decimal)
        {
            Caption = 'Minimum Charge (moulding)';
            DataClassification = CustomerContent;
        }
        field(10; "Tailgate Charge"; Decimal)
        {
            Caption = 'Tailgate Charge';
            DataClassification = CustomerContent;
        }
        field(11; "Ships on - Monday"; Boolean)
        {
            Caption = 'Ships on - Monday';
            DataClassification = CustomerContent;
        }
        field(12; "Ships on - Tuesday"; Boolean)
        {
            Caption = 'Ships on - Tuesday';
            DataClassification = CustomerContent;
        }
        field(13; "Ships on - Wednesday"; Boolean)
        {
            Caption = 'Ships on - Wednesday';
            DataClassification = CustomerContent;
        }
        field(14; "Ships on - Thursday"; Boolean)
        {
            Caption = 'Ships on - Thursday';
            DataClassification = CustomerContent;
        }
        field(15; "Ships on - Friday"; Boolean)
        {
            Caption = 'Ships on - Friday';
            DataClassification = CustomerContent;
        }
        field(16; "Shipping Agent Code"; Code[10])
        {
            Caption = 'Shipping Agent Code';
            DataClassification = CustomerContent;
            TableRelation = "Shipping Agent".Code;
        }
    }

    keys
    {
        key(key1; "Code")
        {
            Clustered = true;
        }

        key(key2; "Description")
        {

        }

        key(key3; "Start Date")
        {

        }

        key(key4; "End Date")
        {

        }
    }

    fieldgroups
    {
        fieldgroup(Dropdown; "Code", "Description")
        {
            Caption = 'Drop Down';
        }
    }
}