tableextension 50231 TlyReasonCode extends "Reason Code"
{
    fields
    {
        field(50001; "Warehouse Verify Required"; Boolean)
        {
            Caption = 'Warehouse Verify Required';
            DataClassification = CustomerContent;
        }
    }

    fieldgroups
    {
        addlast(DropDown; "Code", Description, "Warehouse Verify Required")
        {
        }
        addlast(Brick; "Code", Description, "Warehouse Verify Required")
        {
        }
    }
}