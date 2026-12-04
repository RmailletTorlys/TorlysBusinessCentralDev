pageextension 57001 TlyPriceListLines extends "Price List Lines"
{
    layout
    {
        addafter("Unit Price")
        {
            field("Unit Price Tier"; UnitPriceTier)
            {
                Caption = 'Unit Price Tier';
                ToolTip = 'Unit Price Tier';
                ApplicationArea = All;
                Editable = false;
            }

            field("Full Pallet Price"; Rec."Stocking Pallet Price")
            {
                Caption = 'Full Pallet Price';
                ToolTip = 'Full Pallet Price';
                ApplicationArea = All;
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
            }
            field(SystemCreatedBy; LookupUserId.UserId(Rec.SystemCreatedBy))
            {
                Caption = 'Created By';
                ToolTip = 'Created By';
                ApplicationArea = All;
            }

            field(SystemCreatedAt; Rec.SystemCreatedAt)
            {
                Caption = 'Created At';
                ToolTip = 'Created At';
                ApplicationArea = All;
            }

            field(SystemModifiedBy; LookupUserId.UserId(Rec.SystemModifiedBy))
            {
                Caption = 'Modified By';
                ToolTip = 'Modified By';
                ApplicationArea = All;
            }
            field(SystemModifiedAt; Rec.SystemModifiedAt)
            {
                Caption = 'Modified At';
                ToolTip = 'Modified At';
                ApplicationArea = All;
            }
        }

        modify("Variant Code")
        {
            Visible = false;
        }

        modify("Variant Code Lookup")
        {
            Visible = false;
        }

        modify("Work Type Code")
        {
            Visible = false;
        }
        modify(VATBusPostingGrPrice)
        {
            Visible = false;
        }

        modify("Allow Invoice Disc.")
        {
            Visible = false;
        }

        modify("Allow Line Disc.")
        {
            Visible = false;
        }

        modify("Minimum Quantity")
        {
            Visible = false;
        }

        modify("Unit of Measure Code")
        {
            Visible = false;
        }

        modify(PriceIncludesVAT)
        {
            Visible = false;
        }

        modify("Unit Price")
        {
            trigger OnAfterValidate()
            begin
                UpdateUnitPriceTier();
            end;
        }
    }

    actions
    {
        addlast(Processing)
        {
            action(ShowCurrent)
            {
                ApplicationArea = All;
                Caption = 'Show Current Only';
                trigger OnAction()
                begin
                    // Rec.Reset();
                    // Rec.SetCurrentKey("Product No.");
                    Rec.SetCurrentKey("Price List Code", "Asset Type", "Asset No.", "Starting Date", "Ending Date"); //should be same at all spots
                    Rec.SetFilter("Ending Date", '%1|>%2', 0D, WorkDate());
                end;
            }
        }
    }

    var
        LookupUserId: Codeunit TlyLookupUserID;
        UnitPriceTier: Code[20];
        FullPalletPriceTier: Code[20];

    trigger OnOpenPage()
    begin
        // key(PK; "Price List Code", "Line No.") this is primary key of table for reference
        Rec.SetCurrentKey("Price List Code", "Asset Type", "Asset No.", "Starting Date", "Ending Date"); //should be same at all spots
    end;

    trigger OnNewRecord(BelowxRec: Boolean)
    var
        PriceListLine: Record "Price List Line";
    begin
        //TLY-SD - 09/30/2026 - had to add the filtering because when creating new, it was producing an error
        PriceListLine.Reset();
        PriceListLine.SetRange("Price List Code", Rec."Price List Code");
        if PriceListLine.Find('-') then
            Rec.Validate(Rec."Starting Date", WorkDate()); //TLY-SD - 09/22/2026 - instead of the header start date, this uses todays date (which is required most of the time)
    end;

    trigger OnAfterGetRecord()
    begin
        UpdateUnitPriceTier();
        UpdateFullPalletPriceTier();
    end;

    procedure UpdateUnitPriceTier();
    var
        Customer: Record "Customer";
        PriceLine: Record "Price List Line";
    begin
        UnitPriceTier := '';

        if Rec."Assign-to No." = '' then exit; //All Customer as type
        // if Rec."Assign-to No." = 'CA' then exit; //CA tiers, insurance, CA promos, buying group
        // if Rec."Assign-to No." = 'QC' then exit; //QC tiers, QC promos
        // if Rec."Assign-to No." = 'US' then exit; //US tiers, US promos
        if Rec."Source Type" <> Rec."Source Type"::Customer then exit; //TLY-SD - 08/26/2026 - changed from above 4 lines to this 1 line

        Customer.Get(Rec."Assign-to No.");
        PriceLine.Reset();
        PriceLine.SetFilter("Price List Code", 'TIER*');
        PriceLine.SetFilter("Assign-to No.", Customer."Customer Price Group");
        PriceLine.SetFilter("Product No.", Rec."Product No.");
        //TLY-SD - 09/30/2026 - start - change filters because if has old price we care what the tier is now, not what it was before
        // PriceLine.SetFilter("Ending Date", '%1|>=%2', 0D, Rec."Starting Date");
        // PriceLine.SetRange("Starting Date", 0D, Rec."Starting Date");
        PriceLine.SetFilter("Ending Date", '%1', 0D);
        //TLY-SD - 09/30/2026 - end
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

        if Rec."Assign-to No." = '' then exit; //All Customer as type
        // if Rec."Assign-to No." = 'CA' then exit; //CA tiers, insurance, CA promos, buying group
        // if Rec."Assign-to No." = 'QC' then exit; //QC tiers, QC promos
        // if Rec."Assign-to No." = 'US' then exit; //US tiers, US promos
        if Rec."Source Type" <> Rec."Source Type"::Customer then exit; //TLY-SD - 08/26/2026 - changed from above 4 lines to this 1 line

        Customer.Get(Rec."Assign-to No.");
        PriceLine.Reset();
        PriceLine.SetFilter("Price List Code", 'TIER*');
        PriceLine.SetFilter("Assign-to No.", Customer."Customer Price Group");
        PriceLine.SetFilter("Product No.", Rec."Product No.");
        //TLY-SD - 09/30/2026 - start - change filters because if has old price we care what the tier is now, not what it was before
        // PriceLine.SetFilter("Ending Date", '%1|>=%2', 0D, Rec."Starting Date");
        // PriceLine.SetRange("Starting Date", 0D, Rec."Starting Date");
        PriceLine.SetFilter("Ending Date", '%1', 0D);
        //TLY-SD - 09/30/2026 - end
        PriceLine.SetRange("Unit Price", Rec."Stocking Pallet Price");
        if PriceLine.Find('-') then begin
            FullPalletPriceTier := PriceLine."Price List Code";
        end else begin
            FullPalletPriceTier := '';
        end;
    end;
}