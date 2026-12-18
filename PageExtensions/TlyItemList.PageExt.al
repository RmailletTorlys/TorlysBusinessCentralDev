pageextension 50031 TlyItemList extends "Item List"
{
    DeleteAllowed = false;

    layout
    {
        moveafter("No."; Description, "Item Category Code", "Base Unit of Measure")

        addafter("Base Unit of Measure")
        {
            field("Compare Unit of Measure"; Rec."Compare Unit of Measure")
            {
                ApplicationArea = Dimensions;
                Caption = 'Compare Unit of Measure';
                ToolTip = 'Compare Unit of Measure';
                Visible = true;
            }

            field("Gross Weight"; Rec."Gross Weight")
            {
                ApplicationArea = Dimensions;
                Caption = 'Gross Weight';
                ToolTip = 'Gross Weight';
                DecimalPlaces = 3;
                Visible = false;
            }

            field("Net Weight"; Rec."Net Weight")
            {
                ApplicationArea = Dimensions;
                Caption = 'Net Weight';
                ToolTip = 'Net Weight';
                DecimalPlaces = 3;
                Visible = false;
            }

            field("New Item"; Rec."New Item")
            {
                ApplicationArea = Dimensions;
                Caption = 'New Item';
                ToolTip = 'New Item';
                Visible = true;
            }

            field("Current Item"; Rec."Current Item")
            {
                ApplicationArea = Dimensions;
                Caption = 'Current Item';
                ToolTip = 'Current Item';
                Visible = true;
            }

            field("Inactive Current Item"; Rec."Inactive Current Item")
            {
                ApplicationArea = Dimensions;
                Caption = 'Inactive Current Item';
                ToolTip = 'Inactive Current Item';
                Visible = true;
            }

            field("Sunset Item"; Rec."Sunset Item")
            {
                ApplicationArea = Dimensions;
                Caption = 'Sunset Item';
                ToolTip = 'Sunset Item';
                Visible = true;
            }
            field("Discontinued Item"; Rec."Discontinued Item")
            {
                ApplicationArea = Dimensions;
                Caption = 'Discontinued Item';
                ToolTip = 'Discontinued Item';
                Visible = true;
            }

            field("Special Item"; Rec."Special Item")
            {
                ApplicationArea = Dimensions;
                Caption = 'Special Item';
                ToolTip = 'Special Item';
                Visible = true;
            }

            field("Clearance Item"; Rec."Clearance Item")
            {
                ApplicationArea = Dimensions;
                Caption = 'Clearance Item';
                ToolTip = 'Clearance Item';
                Visible = true;
            }

            field("Sales Blocked"; Rec."Sales Blocked")
            {
                ApplicationArea = Dimensions;
                Caption = 'Sales Blocked';
                ToolTip = 'Sales Blocked';
                Visible = false;
            }

            field("Purchasing Blocked"; Rec."Purchasing Blocked")
            {
                ApplicationArea = Dimensions;
                Caption = 'Purchase Blocked';
                ToolTip = 'Purchase Blocked';
                Visible = false;
            }
        }

        moveafter("Purchasing Blocked"; "Blocked", InventoryField, "Unit Cost")

        addafter("Unit Cost")
        {
            field("Inventory Value"; Rec."Unit Cost" * Rec.Inventory)
            {
                ApplicationArea = Dimensions;
                Caption = 'Inventory Value';
                ToolTip = 'Inventory Value';
                DecimalPlaces = 2;
                Editable = false;
                Visible = true;
            }
            field("Qty. on Hand (TOR)"; Rec."Qty. on Hand (TOR)")
            {
                ApplicationArea = Dimensions;
                Caption = 'Qty. on Hand (TOR)';
                ToolTip = 'Qty. on Hand (TOR)';
                DecimalPlaces = 2;
                Editable = false;
                Visible = true;
            }
            field("Qty. on Hand (QUATOR)"; Rec."Qty. on Hand (QUATOR)")
            {
                ApplicationArea = Dimensions;
                Caption = 'Qty. on Hand (QUATOR)';
                ToolTip = 'Qty. on Hand (QUATOR)';
                DecimalPlaces = 2;
                Editable = false;
                Visible = false;
            }
            field("Qty. on Hand (CLAIMSTOR)"; Rec."Qty. on Hand (CLAIMSTOR)")
            {
                ApplicationArea = Dimensions;
                Caption = 'Qty. on Hand (CLAIMSTOR)';
                ToolTip = 'Qty. on Hand (CLAIMSTOR)';
                DecimalPlaces = 2;
                Editable = false;
                Visible = false;
            }
            field("Qty. on Hand (TMT)"; Rec."Qty. on Hand (TMT)")
            {
                ApplicationArea = Dimensions;
                Caption = 'Qty. on Hand (TMT)';
                ToolTip = 'Qty. on Hand (TMT)';
                DecimalPlaces = 2;
                Editable = false;
                Visible = true;
            }
            field("Qty. on Hand (CAL)"; Rec."Qty. on Hand (CAL)")
            {
                ApplicationArea = Dimensions;
                Caption = 'Qty. on Hand (CAL)';
                ToolTip = 'Qty. on Hand (CAL)';
                DecimalPlaces = 2;
                Editable = false;
                Visible = true;
            }
            field("Qty. on Hand (QUACAL)"; Rec."Qty. on Hand (QUACAL)")
            {
                ApplicationArea = Dimensions;
                Caption = 'Qty. on Hand (QUACAL)';
                ToolTip = 'Qty. on Hand (QUACAL)';
                DecimalPlaces = 2;
                Editable = false;
                Visible = false;
            }
            field("Qty. on Hand (CLAIMSCAL)"; Rec."Qty. on Hand (CLAIMSCAL)")
            {
                ApplicationArea = Dimensions;
                Caption = 'Qty. on Hand (CLAIMSCAL)';
                ToolTip = 'Qty. on Hand (CLAIMSCAL)';
                DecimalPlaces = 2;
                Editable = false;
                Visible = false;
            }

            field("Qty. on Hand (KRN)"; Rec."Qty. on Hand (KRN)")
            {
                ApplicationArea = Dimensions;
                Caption = 'Qty. on Hand (KRN)';
                ToolTip = 'Qty. on Hand (KRN)';
                DecimalPlaces = 2;
                Editable = false;
                Visible = false;
            }
            field("Qty. on Hand (ONWATER)"; Rec."Qty. on Hand (ONWATER)")
            {
                ApplicationArea = Dimensions;
                Caption = 'Qty. on Hand (ONWATER)';
                ToolTip = 'Qty. on Hand (ONWATER)';
                DecimalPlaces = 2;
                Editable = false;
                Visible = false;
            }
            field("Qty. on Hand (TR-WATER)"; Rec."Qty. on Hand (TR-WATER)")
            {
                ApplicationArea = Dimensions;
                Caption = 'Qty. on Hand (TR-WATER)';
                ToolTip = 'Qty. on Hand (TR-WATER)';
                DecimalPlaces = 2;
                Editable = false;
                Visible = true;
            }
            field("Qty. on Hand (TR-BRANCH)"; Rec."Qty. on Hand (TR-BRANCH)")
            {
                ApplicationArea = Dimensions;
                Caption = 'Qty. on Hand (TR-BRANCH)';
                ToolTip = 'Qty. on Hand (TR-BRANCH)';
                DecimalPlaces = 2;
                Editable = false;
                Visible = true;
            }

            // field("VMI Stock"; Rec."VMI Stock")
            // {
            //     ApplicationArea = Dimensions;
            //     Caption = 'VMI Stock';
            //     ToolTip = 'VMI Stock';
            //     DecimalPlaces = 2;
            //     Editable = false;
            //     Visible = true;
            // }

            field("Qty. on Sales Order"; Rec."Qty. on Sales Order")
            {
                ApplicationArea = Dimensions;
                Caption = 'Qty. on Sales Order';
                ToolTip = 'Qty. on Sales Order';
                DecimalPlaces = 2;
                Editable = false;
                Visible = true;
            }

            field("Qty. to Ship"; Rec."Qty. to Ship")
            {
                ApplicationArea = Dimensions;
                Caption = 'Qty. to Ship';
                ToolTip = 'Qty. to Ship';
                DecimalPlaces = 2;
                Editable = false;
                Visible = true;
            }

            field("Qty. on Purch. Order"; Rec."Qty. on Purch. Order")
            {
                ApplicationArea = Dimensions;
                Caption = 'Qty. on Purchase Order';
                ToolTip = 'Qty. on Purchase Order';
                DecimalPlaces = 2;
                Editable = false;
                Visible = true;
            }

            field("Qty. on Transfer Order"; Rec."Qty. on Transfer Order")
            {
                ApplicationArea = Dimensions;
                Caption = 'Qty. on Transfer Order';
                ToolTip = 'Qty. on Transfer Order';
                DecimalPlaces = 2;
                Editable = false;
                Visible = true;
            }

            field("Qty. to Ship (Transfer)"; Rec."Qty. to Ship (Transfer)")
            {
                ApplicationArea = Dimensions;
                Caption = 'Qty. to Ship (Transfer)';
                ToolTip = 'Qty. to Ship (Transfer)';
                DecimalPlaces = 2;
                Editable = false;
                Visible = true;
            }
            field("Qty. in Transit"; Rec."Qty. in Transit")
            {
                ApplicationArea = Dimensions;
                Caption = 'Qty. in Transit';
                ToolTip = 'Qty. in Transit';
                DecimalPlaces = 2;
                Editable = false;
                Visible = true;
            }

            field("Qty. in Transit (TOR)"; Rec."Qty. in Transit (TOR)")
            {
                Caption = 'Qty. in Transit (TOR)';
                ToolTip = 'Qty. in Transit (TOR)';
                ApplicationArea = All;
                DecimalPlaces = 2;
                Editable = false;
                Visible = true;
            }

            field("Qty. in Transit (CAL)"; Rec."Qty. in Transit (CAL)")
            {
                Caption = 'Qty. in Transit (CAL)';
                ToolTip = 'Qty. in Transit (CAL)';
                ApplicationArea = All;
                DecimalPlaces = 2;
                Editable = false;
                Visible = true;
            }
            field("Sales (Qty.)"; Rec."Sales (Qty.)")
            {
                ApplicationArea = Dimensions;
                Caption = 'Sales (Qty.)';
                ToolTip = 'Sales (Qty.)';
                DecimalPlaces = 2;
                Editable = false;
                Visible = true;
            }
            field("Sales (Qty.) - 13W"; Rec."Sales (Qty.) - 90D")
            {
                ApplicationArea = Dimensions;
                Caption = 'Sales (Qty.) - 13W';
                ToolTip = 'Sales (Qty.) - 13W';
                DecimalPlaces = 2;
                Editable = false;
                Visible = true;
            }
            field("Sales ($)"; Rec."Sales (LCY)")
            {
                ApplicationArea = Dimensions;
                Caption = 'Sales ($)';
                ToolTip = 'Sales ($)';
                DecimalPlaces = 2;
                Editable = false;
                Visible = true;
            }
            field("COGS ($)"; Rec."COGS (LCY)")
            {
                ApplicationArea = Dimensions;
                Caption = 'COGS ($)';
                ToolTip = 'COGS ($)';
                DecimalPlaces = 2;
                Editable = false;
                Visible = true;
            }
            field("Profit ($)"; Rec."Sales (LCY)" - Rec."COGS (LCY)")
            {
                ApplicationArea = Dimensions;
                Caption = 'Profit ($)';
                ToolTip = 'Profit ($)';
                DecimalPlaces = 2;
                Editable = false;
                Visible = true;
            }

            field("Profit (%)"; ProfitPercentage)
            {
                ApplicationArea = Dimensions;
                Caption = 'Profit (%)';
                ToolTip = 'Profit (%)';
                DecimalPlaces = 2;
                Editable = false;
                Visible = true;
            }
            field("Purchases (Qty.)"; Rec."Purchases (Qty.)")
            {
                ApplicationArea = Dimensions;
                Caption = 'Purchases (Qty.)';
                ToolTip = 'Purchases (Qty.)';
                DecimalPlaces = 2;
                Editable = false;
                Visible = true;
            }
            field("Purchases (Qty.) - 13W"; Rec."Purchases (Qty.) - 90D")
            {
                ApplicationArea = Dimensions;
                Caption = 'Purchases (Qty.) - 13W';
                ToolTip = 'Purchases (Qty.) - 13W';
                DecimalPlaces = 2;
                Editable = false;
                Visible = true;
            }
            field("Purchases ($)"; Rec."Purchases (LCY)")
            {
                ApplicationArea = Dimensions;
                Caption = 'Purchases ($)';
                ToolTip = 'Purchases ($)';
                DecimalPlaces = 2;
                Editable = false;
                Visible = true;
            }

            field("Replacement Cost"; Rec."Replacement Cost")
            {
                Caption = 'Replacement Cost (CAD)';
                ToolTip = 'The cost of replacement of the current item.';
                ApplicationArea = All;
                Visible = true;
            }
            field("Replacement Cost Date"; Rec."Replacement Cost (Date)")
            {
                Caption = 'Replacement Cost Date';
                ToolTip = 'The date that the replacement cost is valid as of.';
                ApplicationArea = All;
                Visible = true;
            }

            field("Sales Price Code"; Rec."Sales Price Code")
            {
                ApplicationArea = Dimensions;
                Caption = 'Sales Price Code';
                ToolTip = 'Sales Price Code';
                Editable = false;
                Visible = true;
            }
        }

        moveafter("Sales Price Code"; "Unit Price", "Costing Method", "Gen. Prod. Posting Group", "Inventory Posting Group")

        addafter("Inventory Posting Group")
        {
            field(ShortcutDimCode4; ShortcutDimCode[4])
            {
                ApplicationArea = Dimensions;
                CaptionClass = '1,2,4';
                ToolTip = 'Global Dimension 4 Code';
                TableRelation = "Dimension Value".Code where("Global Dimension No." = const(4),
                                                                  "Dimension Value Type" = const(Standard),
                                                                  Blocked = const(false));
                Visible = true;
                // trigger OnValidate()
                // begin
                //     ValidateShortcutDimension(4);
                // end;
            }

            field("Country/Region of Origin"; Rec."Country/Region of Origin Code")
            {
                ApplicationArea = Dimensions;
                Caption = 'Country/Region of Origin';
                ToolTip = 'Country/Region of Origin';
                Visible = true;
            }
        }
        moveafter("Country/Region of Origin"; "Tariff No.")

        addafter("Tariff No.")
        {
            field("Tariff No. (Sales)"; Rec."Tariff No. (Sales)")
            {
                ApplicationArea = Dimensions;
                Caption = 'Tariff No. (Sales)';
                ToolTip = 'Tariff No. (Sales)';
                Visible = true;
            }
            field("QC Inspection Required"; Rec."QC Inspection Required")
            {
                ApplicationArea = Dimensions;
                Caption = 'QC Inspection Required';
                ToolTip = 'QC Inspection Required';
                Visible = true;
            }
        }

        moveafter("Tariff No. (Sales)"; "Vendor No.", "Vendor Item No.")

        addafter("Vendor Item No.")
        {
            field(SystemCreatedBy; LookupUserId.UserId(Rec.SystemCreatedBy))
            {
                ApplicationArea = Dimensions;
                Caption = 'Created By';
                ToolTip = 'Created By';
                Editable = false;
                Visible = true;
            }
            field(SystemCreatedAt; Rec.SystemCreatedAt)
            {
                ApplicationArea = Dimensions;
                Caption = 'Created At';
                ToolTip = 'Created At';
                Editable = false;
                Visible = true;
            }
            field(SystemModifiedBy; LookupUserId.UserId(Rec.SystemModifiedBy))
            {
                ApplicationArea = Dimensions;
                Caption = 'Modified By';
                ToolTip = 'Modified By';
                Editable = false;
                Visible = true;
            }
            field(SystemModifiedAt; Rec.SystemModifiedAt)
            {
                ApplicationArea = Dimensions;
                Caption = 'Modified At';
                ToolTip = 'Modified At';
                Editable = false;
                Visible = true;
            }
        }

        modify("Item Category Code")
        {
            Visible = true;
        }

        modify("Tariff No.")
        {
            Visible = true;
        }

        modify(Blocked)
        {
            Visible = false;
        }

        modify("Costing Method")
        {
            Visible = false;
        }

        modify("Standard Cost")
        {
            Visible = false;
        }

        modify("Gen. Prod. Posting Group")
        {
            Visible = false;
        }

        modify("Inventory Posting Group")
        {
            Visible = false;
        }

        modify("Replenishment System")
        {
            Visible = false;
        }

        modify("Vendor Item No.")
        {
            Visible = false;
        }

        modify(Type)
        {
            Visible = false;
        }

        modify("Substitutes Exist")
        {
            Visible = false;
        }

        modify("Assembly BOM")
        {
            Visible = false;
        }

        modify("Cost is Adjusted")
        {
            Visible = false;
        }

        // modify("Unit Price")
        // {
        //     Visible = false;
        // }

        modify("Default Deferral Template Code")
        {
            Visible = false;
        }

        modify(InventoryField)
        {
            Caption = 'Qty. on Hand';
        }

        modify("Unit Cost")
        {
            Caption = 'Landed Cost (CAD)';
        }
    }

    actions
    {
        addlast(Category_Process)
        {
            actionref(UOM_Promoted; "&Units of Measure")
            { }
            actionref(StockkeepingUnits_Promoted; "Stockkeepin&g Units")
            { }
            actionref("Item Additional Costs"; ItemAdditionalCosts)
            { }
            actionref(ItemAttributes_Promoted; Attributes)
            { }
            actionref(ItemAccessories_Promoted; ItemAccessories)
            { }
            actionref(ItemAccessoriesReversal_Promoted; ItemAccessoriesReversal)
            { }
            actionref(ItemAvailability_Promoted; ItemAvailability)
            { }
            actionref(BinContent_Promoted; "&Bin Contents")
            { }
            actionref(Turnover_Promoted; "T&urnover")
            { }
        }

        addafter(SalesPriceLists_Promoted)
        {
            actionref(TierPrices_Promoted; TierPrices)
            { }
        }

        addafter(Attributes_Promoted)
        {
            actionref(BCItemAttributeMapping_Promoted; BCItemAttributeMapping)
            { }
            actionref(NTNItemAttributeMapping_Promoted; NTNItemAttributeMapping)
            { }
        }

        addafter(SalesPriceLists)
        {
            action(TierPrices)
            {
                Caption = 'Tier Prices';
                ToolTip = 'Tier Prices';
                ApplicationArea = All;
                Image = SalesPrices;
                RunObject = Page "Price List Line Review";
                RunPageLink = "Price Type" = filter('Sale'), "Asset No." = field("Sales Price Code"), "Price List Code" = filter('TIER*');
                RunPageView = sorting("Assign-to No.", "Price List Code", "Asset Type", "Asset No.", "Starting Date", "Ending Date");
            }
        }

        addafter(Attributes)
        {
            action(BCItemAttributeMapping)
            {
                ApplicationArea = Basic, Suite;
                Caption = 'BC Item Attribute Mapping';
                Image = ItemGroup;
                RunObject = Page TlyItemAttributeValueMapping;
                RunPageLink = "No." = field("No.");
            }

            action(NTNItemAttributeMapping)
            {
                ApplicationArea = Basic, Suite;
                Caption = 'NTN Item Attribute Mapping';
                Image = ItemSubstitution;
                RunObject = Page "NTN Item Attribute List";
                RunPageLink = "Item No." = field("No.");
            }
        }

        addafter(ApplyTemplate)
        {
            action(ItemAdditionalCosts)
            {
                ApplicationArea = Basic, Suite;
                Caption = 'Item Additional Costs';
                Image = ItemCosts;
                RunObject = Page TlyItemAdditionalCosts;
                RunPageLink = "Item Category Code" = field("Item Category Code");
            }

            action(ItemAccessories)
            {
                Caption = 'Item Accessories';
                ToolTip = 'Item Accessories';
                ApplicationArea = All;
                Image = Order;
                RunObject = Page "NTN Web Related Items";
                RunPageLink = "No." = field("No.");
                RunPageMode = View;
            }

            action(ItemAccessoriesReversal)
            {
                Caption = 'Item Accessories Reversal';
                ToolTip = 'Item Accessories Reversal';
                ApplicationArea = All;
                Image = Order;
                RunObject = Page "NTN Web Related Items";
                RunPageLink = "Related Item No." = field("No.");
                RunPageMode = View;
            }

            action(ItemAvailability)
            {
                ApplicationArea = Basic, Suite;
                Caption = 'Item Availability';
                Ellipsis = true;
                Image = ItemAvailability;
                ToolTip = 'Item Availability';
                trigger OnAction()
                var
                    Item: Record "Item";
                begin
                    Item.Reset();
                    Item.SetRange("No.", Rec."No.");
                    Page.Run(Page::TlyItemAvailability, Item);
                end;
            }
        }

        modify(SalesPriceListsDiscounts)
        {
            Visible = false;
        }

        modify(PurchPriceListsDiscounts)
        {
            Visible = false;
        }
    }

    views
    {
        addlast
        {
            view(Marketing)
            {
                Caption = 'Marketing Items';
                Filters = where("Gen. Prod. Posting Group" = filter('MK*'));
            }

            view(NonMarketing)
            {
                Caption = 'Non-Marketing Items';
                Filters = where("Gen. Prod. Posting Group" = filter('<>MK*'));
            }

            view(NewItems)
            {
                Caption = 'New Items';
                Filters = where("Gen. Prod. Posting Group" = filter('<>MK*'), "New Item" = filter('Yes'));
            }

            view(CurrentItems)
            {
                Caption = 'Current Items';
                Filters = where("Gen. Prod. Posting Group" = filter('<>MK*'), "Current Item" = filter('Yes'));
            }

            view(NonActiveCurrentItems)
            {
                Caption = 'Inactive Current Items';
                Filters = where("Gen. Prod. Posting Group" = filter('<>MK*'), "Inactive Current Item" = filter('Yes'));
            }

            view(SunsetItems)
            {
                Caption = 'Sunset Items';
                Filters = where("Gen. Prod. Posting Group" = filter('<>MK*'), "Sunset Item" = filter('Yes'));
            }

            view(DiscontinuedItems)
            {
                Caption = 'Discontinued Items';
                Filters = where("Gen. Prod. Posting Group" = filter('<>MK*'), "Discontinued Item" = filter('Yes'));
            }

            view(SpecialItems)
            {
                Caption = 'Special Items';
                Filters = where("Gen. Prod. Posting Group" = filter('<>MK*'), "Special Item" = filter('Yes'));
            }

            view(ClearanceItems)
            {
                Caption = 'Clearance Items';
                Filters = where("Gen. Prod. Posting Group" = filter('<>MK*'), "Clearance Item" = filter('Yes'));
            }
        }
    }

    var
        LookupUserId: Codeunit TlyLookupUserID;
        ShortcutDimCode: array[8] of Code[20];
        ProfitPercentage: Decimal; //TLY-SD - 12/07/2026

    trigger OnOpenPage()
    begin
        Rec.FilterGroup(2);
        Rec.SetRange(Rec."90D Filter", WorkDate() - 91, WorkDate());
    end;

    trigger OnAfterGetRecord()
    begin
        Rec.ShowShortcutDimCode(ShortcutDimCode);

        //TLY-SD - 12/07/2026 - start
        if Rec."Sales (LCY)" = 0 then begin
            ProfitPercentage := 0;
        end else begin
            ProfitPercentage := ((Rec."Sales (LCY)" - Rec."COGS (LCY)") / Rec."Sales (LCY)") * 100;
        end;
        //TLY-SD - 12/07/2026 - end
    end;

    local procedure ValidateShortcutDimension(DimIndex: Integer)
    var
    begin
        Rec.ValidateShortcutDimCode(DimIndex, ShortcutDimCode[DimIndex]);
    end;
}