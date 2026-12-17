pageextension 55703 TlyLocationCard extends "Location Card"
{
    layout
    {
        addafter("Provincial Tax Area Code")
        {
            field("Sort Order"; Rec."Sort Order")
            {
                Caption = 'Sort Order';
                ToolTip = 'Sort Order';
                ApplicationArea = All;
            }
        }

        addbefore("Do Not Use For Tax Calculation")
        {
            field("Web Short Name - Secondary"; Rec."Web Short Name - Secondary")
            {
                Caption = 'Web Short Name - Secondary';
                ToolTip = 'Web Short Name - Secondary';
                ApplicationArea = All;
            }
        }
    }
}