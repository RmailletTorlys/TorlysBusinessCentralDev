pageextension 57005 TlyPriceListLineReview extends "Price List Line Review"
{
    layout
    {
        moveafter("Source No."; "Currency Code", "Starting Date", "Ending Date", "Asset Type", "Asset No.", Description)

        addafter(Description)
        {
            field("Shipment Method Code"; Rec."Shipment Method Code")
            {
                ApplicationArea = All;
                Caption = 'Shipment Method Code';
                ToolTip = 'Shipment Method Code';
                Visible = IsPurchPrice;
            }
            field("Cost Based On"; Rec."Cost Based On")
            {
                ApplicationArea = All;
                Caption = 'Cost Based On';
                ToolTip = 'Cost Based On';
                Visible = IsPurchPrice;
            }
        }

        moveafter("Cost Based On"; "Unit of Measure Code", "Minimum Quantity", DirectUnitCost)

        addafter("Unit Price")
        {
            field("Unit Price Tier"; UnitPriceTier)
            {
                Caption = 'Unit Price Tier';
                ToolTip = 'Unit Price Tier';
                ApplicationArea = All;
                Editable = false;
                Visible = SaleVisible;
            }
            field("Full Pallet Price"; Rec."Stocking Pallet Price")
            {
                Caption = 'Full Pallet Price';
                ToolTip = 'Full Pallet Price';
                ApplicationArea = All;
                Visible = SaleVisible;
                trigger OnValidate()
                begin
                    UpdateFullPalletPriceTier();
                end;
            }

            field("Full Pallet Price Tier"; FullPalletPriceTier)
            {
                Caption = 'Full Pallet Price Tier';
                ToolTip = 'Full Pallet Price Tier';
                ApplicationArea = All;
                Editable = false;
                Visible = SaleVisible;
            }

            field(SystemCreatedBy; LookupUserId.UserId(Rec.SystemCreatedBy))
            {
                Caption = 'Created By';
                ToolTip = 'Created By';
                ApplicationArea = All;
                Editable = false;
            }

            field(SystemCreatedAt; Rec.SystemCreatedAt)
            {
                Caption = 'Created At';
                ToolTip = 'Created At';
                ApplicationArea = All;
                Editable = false;
            }

            field(SystemModifiedBy; LookupUserId.UserId(Rec.SystemModifiedBy))
            {
                Caption = 'Modified By';
                ToolTip = 'Modified By';
                ApplicationArea = All;
                Editable = false;
            }

            field(SystemModifiedAt; Rec.SystemModifiedAt)
            {
                Caption = 'Modified At';
                ToolTip = 'Modified At';
                ApplicationArea = All;
                Editable = false;
            }
        }

        modify("Variant Code")
        {
            Visible = false;
        }

        modify("Allow Line Disc.")
        {
            Visible = false;
        }

        modify("Allow Invoice Disc.")
        {
            Visible = false;
        }

        modify("Cost Factor")
        {
            Visible = false;
        }

        modify("Asset Type")
        {
            Visible = true;
        }

        modify("Asset No.")
        {
            Visible = true;
        }

        modify(Description)
        {
            Visible = true;
        }

        modify("Minimum Quantity")
        {
            Visible = IsPurchPrice;
        }

        modify("Unit Price")
        {
            Visible = SaleVisible;
            trigger OnAfterValidate()
            begin
                UpdateUnitPriceTier();
            end;
        }
    }

    actions
    {
        addafter(VerifyLines_Promoted)
        {
            actionref(ShowCurrent_Promoted; ShowCurrent)
            {
            }
        }

        addafter(VerifyLines)
        {
            action(ShowCurrent)
            {
                ApplicationArea = All;
                Caption = 'Show Current Only';
                trigger OnAction()
                begin
                    Rec.SetCurrentKey("Assign-to No.", "Price List Code", "Asset Type", "Asset No.", "Starting Date", "Ending Date"); //copied from button on item card and list
                    Rec.SetFilter("Ending Date", '%1|>%2', 0D, WorkDate());
                end;
            }
        }
    }

    var
        LookupUserID: Codeunit TlyLookupUserID;
        UnitPriceTier: Code[20];
        FullPalletPriceTier: Code[20];
        SaleVisible: Boolean;

    trigger OnOpenPage()
    begin
        SaleVisibility();
    end;

    trigger OnAfterGetCurrRecord()
    begin
        UpdateUnitPriceTier();
        UpdateFullPalletPriceTier();
        SaleVisibility();
    end;

    procedure UpdateUnitPriceTier();
    var
        Customer: Record "Customer";
        PriceLine: Record "Price List Line";
    begin
        UnitPriceTier := '';

        if Rec."Assign-to No." = '' then exit;
        if Rec."Source Type" <> Rec."Source Type"::Customer then exit;

        Customer.Get(Rec."Assign-to No.");
        PriceLine.Reset();
        PriceLine.SetFilter("Price List Code", 'TIER*');
        PriceLine.SetFilter("Assign-to No.", Customer."Customer Price Group");
        PriceLine.SetFilter("Product No.", Rec."Product No.");
        PriceLine.SetFilter("Ending Date", '%1', 0D);
        PriceLine.SetRange("Unit Price", Rec."Unit Price");
        if PriceLine.Find('-') then begin
            UnitPriceTier := PriceLine."Price List Code";
        end else begin
            UnitPriceTier := '';
        end;
    end;

    procedure UpdateFullPalletPriceTier();
    var
        Customer: Record "Customer";
        PriceLine: Record "Price List Line";
    begin
        FullPalletPriceTier := '';

        if Rec."Assign-to No." = '' then exit;
        if Rec."Source Type" <> Rec."Source Type"::Customer then exit;

        Customer.Get(Rec."Assign-to No.");
        PriceLine.Reset();
        PriceLine.SetFilter("Price List Code", 'TIER*');
        PriceLine.SetFilter("Assign-to No.", Customer."Customer Price Group");
        PriceLine.SetFilter("Product No.", Rec."Product No.");
        PriceLine.SetFilter("Ending Date", '%1', 0D);
        PriceLine.SetRange("Unit Price", Rec."Stocking Pallet Price");
        if PriceLine.Find('-') then begin
            FullPalletPriceTier := PriceLine."Price List Code";
        end else begin
            FullPalletPriceTier := '';
        end;
    end;

    procedure SaleVisibility(): Boolean
    begin
        SaleVisible := Rec."Price Type" = Rec."Price Type"::Sale;
        exit(SaleVisible);
    end;
}