pageextension 50030 TlyItemCard extends "Item Card"
{
    // DeleteAllowed = false;

    layout
    {
        //Item Group Start
        // addafter("No.")
        // {
        //     field("No. 2"; Rec."No. 2")
        //     {
        //         Caption = 'No. 2';
        //         ToolTip = 'Specifies the collection that the item belongs to.';
        //         ApplicationArea = All;
        //         Visible = true;
        //         Importance = Standard;
        //     }
        // }

        // moveafter("No. 2"; Description, "Description 2", Type)

        moveafter("No."; "No. 2", Description, "Description 2", Type)

        addafter("Base Unit of Measure")
        {
            field("Compare Unit of Measure"; Rec."Compare Unit of Measure")
            {
                Caption = 'Compare Unit of Measure';
                ToolTip = 'Specifies the unit of measure for rounding in sales and purchase orders.';
                ApplicationArea = All;
                Visible = true;
                Importance = Additional;
            }
        }

        moveafter("Compare Unit of Measure"; "Gross Weight", "Net Weight")

        addafter("Net Weight")
        {
            field("Created By"; LookupUserId.UserId(Rec."SystemCreatedBy"))
            {
                ApplicationArea = All;
                Caption = 'Created By';
                Visible = true;
                ToolTip = 'This field is the user who created the customer account.';
                Importance = Additional;
            }
            field("Created At"; Rec."SystemCreatedAt")
            {
                ApplicationArea = All;
                Caption = 'Created At';
                Visible = true;
                ToolTip = 'This field is the date the customer account was created.';
                Importance = Additional;
            }

            field("Modified By"; LookupUserId.UserId(Rec.SystemModifiedBy))
            {
                Caption = 'Modified By';
                ToolTip = 'Modified By';
                ApplicationArea = All;
                Importance = Additional;
            }
            field("Modified At"; Rec."SystemModifiedAt")
            {
                ApplicationArea = All;
                Caption = 'Modified At';
                Visible = true;
                ToolTip = 'This field is the date the customer account was last modified.';
                Importance = Additional;
            }
        }
        //Item Group End

        //NTN Group Start

        moveafter("NTN Allow Decimal Qty. When Ordering"; "NTN Show Actual Inventory on Web", "NTN Inventory Threshold")

        //NTN Group End

        //Attributes Group Start
        addafter("Item")
        {
            group("Attributes")
            {
                Caption = 'Attributes';
                Visible = IsInventoriable;
                field("In Catalogue"; Rec."In Catalogue")
                {
                    ApplicationArea = All;
                    Visible = true;
                    Caption = 'In Catalogue';
                    ToolTip = 'In Catalogue';
                    Importance = Standard;
                }
                field("Launch Date"; Rec."Launch Date")
                {
                    ApplicationArea = All;
                    Visible = true;
                    Caption = 'Launch Date';
                    ToolTip = 'Date the Item launched';
                    Importance = Additional;
                }
                field("New Item"; Rec."New Item")
                {
                    ApplicationArea = All;
                    Visible = true;
                    Caption = 'New Item';
                    ToolTip = 'Specifies if this item is a new item for selling purposes.';
                    Importance = Standard;
                }
                field("Current Item"; Rec."Current Item")
                {
                    ApplicationArea = All;
                    Visible = true;
                    Caption = 'Current Item';
                    ToolTip = 'Specifies if this item is currently being stocked for selling purposes.';
                    Importance = Standard;
                }
                field("Inactive Current Item"; Rec."Inactive Current Item")
                {
                    ApplicationArea = All;
                    Visible = true;
                    Caption = 'Inactive Current Item';
                    ToolTip = 'Inactive Current Item';
                    Importance = Standard;
                }
                field("Sunset Item"; Rec."Sunset Item")
                {
                    ApplicationArea = All;
                    Visible = true;
                    Caption = 'Sunset Item';
                    ToolTip = 'Sunset Item';
                    Importance = Standard;
                }
                field("Discontinued Item"; Rec."Discontinued Item")
                {
                    ApplicationArea = All;
                    Visible = true;
                    Caption = 'Discontinued Item';
                    ToolTip = 'Specifies if this item is no longer being replenished and no longer actively marketed.';
                    Importance = Standard;
                }
                field("Discontined Date"; Rec."Discontinued Date")
                {
                    ApplicationArea = All;
                    Visible = true;
                    Caption = 'Discontinued Date';
                    ToolTip = 'Specifies the date when this item was discontinued.';
                    Importance = Additional;
                }
                field("Special Item"; Rec."Special Item")
                {
                    ApplicationArea = All;
                    Visible = true;
                    Caption = 'Special Item';
                    ToolTip = 'Specifies if this item is a special item and only stocked for specified purposes. Please refer to the notes section for details.';
                    Importance = Standard;
                }
                field("Clearance Item"; Rec."Clearance Item")
                {
                    ApplicationArea = All;
                    Visible = true;
                    Caption = 'Clearance Item';
                    ToolTip = 'Specifies if this item is no longer being actively replenished and no longer marketed but the stock level is above 10,000 Sq. Ft.';
                    Importance = Standard;
                }

                field("High Shade Variation"; Rec."High Shade Variation")
                {
                    Caption = 'High Shade Variation';
                    ToolTip = 'High Shade Variation';
                    ApplicationArea = All;
                    Visible = true;
                    Importance = Standard;
                }
                field("Production Date Required"; Rec."Production Date Required")
                {
                    ApplicationArea = All;
                    Visible = true;
                    Caption = 'Production Date Required';
                    ToolTip = 'Production Date Required';
                    Importance = Standard;
                }
                field("QC Inspection Required"; Rec."QC Inspection Required")
                {
                    ApplicationArea = All;
                    Visible = true;
                    Caption = 'QC Inspection Required';
                    ToolTip = 'QC Inspection Required';
                    Importance = Standard;
                }
            }
        }

        moveafter("QC Inspection Required"; "Automatic Ext. Texts", "Sales Blocked", "Purchasing Blocked", Blocked)

        addafter(Blocked)
        {
            field("Assembly BOM"; Rec."Assembly BOM")
            {
                Caption = 'Assembly BOM';
                ToolTip = 'The Item No. for the Kit Bill of Material';
                ApplicationArea = All;
                Visible = true;
                Importance = Additional;
            }
        }
        //Attributes Group End

        //Inventory Group Start
        addafter(Inventory)
        {
            field("Inventory Value"; Rec."Unit Cost" * Rec.Inventory)
            {
                Caption = 'Inventory Value';
                ToolTip = 'The value of the Item Inventory';
                ApplicationArea = All;
                Visible = true;
                Importance = Additional;
            }
        }

        // moveafter("Inventory Value"; "Qty. on Sales Order")

        addafter("Qty. on Sales Order")
        {
            field("Qty. to Ship"; Rec."Qty. to Ship")
            {
                Caption = 'Qty. to Ship';
                ToolTip = 'The quantity to ship on open sales orders';
                ApplicationArea = All;
                Visible = true;
                Importance = Additional;
            }
        }

        addafter("Qty. to Ship")
        {
            field("Qty. on Transfer Order"; Rec."Qty. on Transfer Order")
            {
                Caption = 'Qty. on Transfer Order';
                ToolTip = 'The quantity on all open transfer orders';
                ApplicationArea = All;
                Visible = true;
                Importance = Additional;
            }
            field("Qty. to Ship (Transfer)"; Rec."Qty. to Ship (Transfer)")
            {
                Caption = 'Qty. to Ship (Transfer)';
                ToolTip = 'The quantity to Ship on  open transfer orders';
                ApplicationArea = All;
                Visible = true;
                Importance = Additional;
            }
        }

        moveafter("Qty. to Ship (Transfer)"; "Qty. in Transit", "Qty. on Purch. Order")

        addafter("Qty. on Purch. Order")
        {
            field("Sales (Qty.)"; Rec."Sales (Qty.)")
            {
                Caption = 'Sales (Qty.)';
                ToolTip = 'Sales (Qty.)';
                ApplicationArea = All;
                Visible = true;
                Importance = Additional;
            }

            field("Sales (Qty.) - 13W"; Rec."Sales (Qty.) - 90D")
            {
                Caption = 'Sales (Qty.) - 13W';
                ToolTip = 'Sales (Qty.) - 13W';
                ApplicationArea = All;
                Visible = true;
                Importance = Additional;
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
                Importance = Additional;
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
                Caption = 'Purchases (Qty.)';
                ToolTip = 'Purchases (Qty.)';
                ApplicationArea = All;
                Visible = true;
                Importance = Additional;
            }
            field("Purchases (Qty.) - 13W"; Rec."Purchases (Qty.) - 90D")
            {
                Caption = 'Purchases (Qty.) - 13W';
                ToolTip = 'Purchases (Qty.) - 13W';
                ApplicationArea = All;
                Visible = true;
                Importance = Additional;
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
        }

        moveafter("Costing Method"; "Inventory Value Zero", "Standard Cost", "Unit Cost", "Cost is Adjusted", "Cost is Posted to G/L")

        addafter("Cost is Posted to G/L")
        {
            field("Replacement Cost"; Rec."Replacement Cost")
            {
                Caption = 'Replacement Cost (CAD)';
                ToolTip = 'The cost of replacement of the current item.';
                ApplicationArea = All;
                Visible = true;
                Importance = Additional;
            }
            field("Replacement Cost Date"; Rec."Replacement Cost (Date)")
            {
                Caption = 'Replacement Cost Date';
                ToolTip = 'The date that the replacement cost is valid as of.';
                ApplicationArea = All;
                Visible = true;
                Importance = Additional;
            }

            field("Outbound Duty % to US"; Rec."Outbound Duty % to US")
            {
                Caption = 'Outbound Duty % to US';
                ToolTip = 'Outbound Duty % to US';
                ApplicationArea = All;
                Visible = true;
                Importance = Additional;
            }
        }

        moveafter("Outbound Duty % to US"; "Last Direct Cost")

        addafter("Last Direct Cost")
        {
            field("Allow SO Unit Cost Edit"; Rec."Allow SO Unit Cost Edit")
            {
                Caption = 'Allow SO Unit Cost Edit';
                ToolTip = 'If this field is enabled, users are allowed to edit the unit cost in a Sales Order.';
                ApplicationArea = All;
                Visible = true;
                Importance = Additional;
            }
        }
        moveafter("Gen. Prod. Posting Group"; "Inventory Posting Group")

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
                ShowMandatory = true;
                trigger OnValidate()
                begin
                    ValidateShortcutDimension(4);
                end;
            }
        }

        moveafter(ShortcutDimCode4; "Item Category Code", "Tax Group Code")

        addafter("Tariff No.")
        {
            field("Tariff No. (Sales)"; Rec."Tariff No. (Sales)")
            {
                Caption = 'Tariff No. (Sales)';
                ToolTip = 'Tariff No. for Sales Purposes.';
                ApplicationArea = All;
                Visible = true;
                Importance = Standard;
                ShowMandatory = true;
            }
        }

        moveafter("Tariff No. (Sales)"; "Country/Region of Origin Code")

        addafter("Unit Price")
        {
            field("Web Suggested Price"; Rec."NTN Web Suggested Price")
            {
                Caption = 'Web Suggested Price';
                ToolTip = 'Web Suggested Price';
                ApplicationArea = All;
                Visible = false;
                Importance = Standard;
            }
            field("Sales Price Code"; Rec."Sales Price Code")
            {
                Caption = 'Sales Price Code';
                ToolTip = 'The Sales Price Code';
                ApplicationArea = All;
                Visible = true;
                Importance = Standard;
            }
            field("Automatically Allocate"; Rec."Automatically Allocate")
            {
                Caption = 'Automatically Allocate';
                ToolTip = 'Allocate stock for the order automatically';
                ApplicationArea = All;
                Visible = true;
                Importance = Additional;
            }
        }

        movefirst(Replenishment; "Stockkeeping Unit Exists")

        moveafter("Lead Time Calculation"; "Vendor No.", "Manufacturer Code", "Vendor Item No.", "Minimum Order Quantity")

        addafter("Minimum Order Quantity")
        {
            field("BO - Backorder Status"; Rec."BO - Backorder Status")
            {
                Caption = 'BO - Backorder Status';
                ToolTip = 'BO - Backorder Status';
                ApplicationArea = All;
                Visible = true;
                Importance = Standard;
            }
            field("BO - Low Stock"; Rec."BO - Low Stock")
            {
                Caption = 'BO - Low Stock';
                ToolTip = 'BO - Low Stock';
                ApplicationArea = All;
                Visible = true;
                Importance = Standard;
            }
            field("BO - Quality Issue"; Rec."BO - Quality Issue")
            {
                Caption = 'BO - Quality Issue';
                ToolTip = 'BO - Quality Issue';
                ApplicationArea = All;
                Visible = true;
                Importance = Standard;
            }
            field("BO - Production Delay"; Rec."BO - Production Delay")
            {
                Caption = 'BO - Production Delay';
                ToolTip = 'BO - Production Delay';
                ApplicationArea = All;
                Visible = true;
                Importance = Standard;
            }
            field("BO - Spike In Sales"; Rec."BO - Spike In Sales")
            {
                Caption = 'BO - Spike In Sales';
                ToolTip = 'BO - Spike In Sales';
                ApplicationArea = All;
                Visible = true;
                Importance = Standard;
            }
            field("BO - Transit Delay"; Rec."BO - Transit Delay")
            {
                Caption = 'BO - Transit Delay';
                ToolTip = 'BO - Transit Delay';
                ApplicationArea = All;
                Visible = true;
                Importance = Standard;
            }
            field("BO - Get Well Date"; Rec."BO - Get Well Date")
            {
                Caption = 'BO - Get Well Date';
                ToolTip = 'BO - Get Well Date';
                ApplicationArea = All;
                Visible = true;
                Importance = Standard;
            }
        }

        modify("Sales Blocked")
        {
            Importance = Additional;
        }

        modify("Purchasing Blocked")
        {
            Importance = Additional;
        }

        modify("Blocked")
        {
            Importance = Additional;
        }

        modify("NTN Web Search Rank")
        {
            Visible = false;
        }

        modify("NTN Qty. on Web Order")
        {
            Visible = false;
        }

        modify("NTN NAV Modified by")
        {
            Visible = false;
        }

        modify("NTN NAV Modified Date")
        {
            Visible = false;
        }

        modify("NTN NAV Created Date")
        {
            Visible = false;
        }

        modify("NTN Previously Modified Date")
        {
            Visible = false;
        }

        modify("NTN Master Item")
        {
            Visible = false;
        }

        modify("NTN Web Variant Enabled")
        {
            Visible = false;
        }

        modify("NTN Web Suggested Price")
        {
            Visible = false;
        }

        modify("NTN Display Line Discount")
        {
            Visible = false;
        }

        modify("NTN Display Sales Price Brackets")
        {
            Visible = false;
        }

        modify("NTN Item Template")
        {
            Visible = false;
        }

        modify("NTN Print Template")
        {
            Visible = false;
        }

        // modify("NTN Web Enabled")
        // {
        //     Importance = Additional;
        // }

        //         modify(NTNInventory)
        // {
        //     Importance = Additional;
        // }

        modify("NTN Display Only")
        {
            Importance = Additional;
        }

        modify("NTN Staging")
        {
            Importance = Additional;
        }

        modify(NTNTemplates)
        {
            Visible = false;
        }

        modify("Manufacturer Code")
        {
            Visible = true;
        }

        modify("Minimum Order Quantity")
        {
            Visible = true;
            Editable = true;
            Enabled = true;
        }

        modify("Shelf No.")
        {
            Visible = false;
        }

        modify("Created From Nonstock Item")
        {
            Visible = false;
        }

        modify("Search Description")
        {
            Visible = false;
        }

        modify("Qty. on Assembly Order")
        {
            Visible = false;
        }

        modify("Qty. on Asm. Component")
        {
            Visible = false;
        }

        modify(StockoutWarningDefaultNo)
        {
            Visible = false;
        }

        modify(StockoutWarningDefaultYes)
        {
            Visible = false;
        }

        modify(PreventNegInventoryDefaultNo)
        {
            Visible = false;
        }

        modify(PreventNegInventoryDefaultYes)
        {
            Visible = false;
        }

        modify("Unit Volume")
        {
            Visible = false;
        }
        modify("Over-Receipt Code")
        {
            Visible = false;
        }
        modify("Inventory Value Zero")
        {
            Visible = true;
        }
        modify(GTIN)
        {
            Visible = false;
        }
        modify(VariantMandatoryDefaultNo)
        {
            Visible = false;
        }
        modify(VariantMandatoryDefaultYes)
        {
            Visible = false;
        }
        modify("Common Item No.")
        {
            Visible = false;
        }
        modify("Indirect Cost %")
        {
            Visible = true;
        }
        modify("Net Invoiced Qty.")
        {
            Visible = false;
        }
        modify("Default Deferral Template Code")
        {
            Visible = false;
        }
        modify("Replenishment System")
        {
            Importance = Standard;
        }
        modify("Lead Time Calculation")
        {
            Importance = Promoted;
        }
        modify("Purchasing Code")
        {
            visible = false;
        }
        modify("Last Date Modified")
        {
            visible = false;
        }
        modify("Vendor No.")
        {
            Importance = Promoted;
        }
        modify(CalcUnitPriceExclVAT)
        {
            Visible = false;
        }
        modify("Price/Profit Calculation")
        {
            Visible = false;
        }
        modify("Profit %")
        {
            Visible = false;
        }
        modify("Vendor Item No.")
        {
            Importance = Promoted;
        }
        modify("Allow Invoice Disc.")
        {
            Visible = false;
        }
        modify("Sales Unit of Measure")
        {
            Visible = false;
        }
        modify(Purchase)
        {
            Visible = false;
        }
        modify(Replenishment_Production)
        {
            Visible = false;
        }
        modify(Replenishment_Assembly)
        {
            Visible = false;
        }
        modify("Description 2")
        {
            Visible = true;
        }
        modify("Item Disc. Group")
        {
            Visible = false;
        }
        modify(Planning)
        {
            Visible = false;
        }
        modify(ItemTracking)
        {
            Visible = false;
        }
        modify(Warehouse)
        {
            Visible = false;
        }
        modify("Qty. on Job Order")
        {
            Visible = false;
        }
        modify(SpecialSalesPriceListTxt)
        {
            Visible = false;
        }
        modify(SpecialPurchPriceListTxt)
        {
            Visible = false;
        }
        modify("Gen. Prod. Posting Group")
        {
            ShowMandatory = true;
        }
        modify("Inventory Posting Group")
        {
            ShowMandatory = true;
        }
        modify("Tax Group Code")
        {
            ShowMandatory = true;
        }
        modify("Gross Weight")
        {
            ShowMandatory = true;
        }
        modify("Net Weight")
        {
            ShowMandatory = true;
        }
        modify("Item Category Code")
        {
            ShowMandatory = true;
        }
        modify("Stockkeeping Unit Exists")
        {
            Visible = true;
            Importance = Standard;
        }

        modify("Tariff No.")
        {
            ShowMandatory = true;
        }

        modify("Country/Region of Origin Code")
        {
            ShowMandatory = true;
        }

        modify("No. 2")
        {
            Visible = true;
        }

        modify("Standard Cost")
        {
            Caption = 'Standard Cost (CAD)';
        }

        modify("Unit Cost")
        {
            Caption = 'Landed Cost (CAD)';
        }

        modify("Last Direct Cost")
        {
            Caption = 'Last Direct Cost (CAD)';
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

        addafter("Cost Shares_Promoted")
        {
            actionref(ChangeLog_Promoted; ChangeLog)
            { }
        }

        addafter(SalesPriceLists_Promoted)
        {
            actionref(TierPrices_Promoted; TierPrices)
            { }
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

        addafter("Cost Shares")
        {
            action(ChangeLog)
            {
                Caption = 'Change Log';
                ToolTip = 'Change Log';
                ApplicationArea = All;
                Image = ChangeLog;
                RunObject = Page "Change Log Entries";
                RunPageLink = "Primary Key Field 1 Value" = field("No.");
            }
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
        }

        modify(ApplyTemplate_Promoted)
        {
            Visible = false;
        }

        modify("&Create Stockkeeping Unit_Promoted")
        {
            Visible = false;
        }

        modify(SalesPriceListsDiscounts_Promoted)
        {
            Visible = false;
        }

        modify(PurchPriceListsDiscounts_Promoted)
        {
            Visible = false;
        }
    }

    var
        LookupUserId: Codeunit TlyLookupUserID;
        ShortcutDimCode: array[8] of Code[20];
        ProfitPercentage: Decimal; //TLY-SD - 12/07/2026

    trigger OnOpenPage()
    var
        UserSetup: Record "User Setup";
    begin
        CurrPage.Editable := false;

        if UserSetup.Get(UserId) then begin
            if (UserSetup.Department = UserSetup.Department::IT) or (UserSetup.Department = UserSetup.Department::Executive) or
                (UserSetup.Department = UserSetup.Department::"Supply Chain") or (UserSetup.Department = UserSetup.Department::PID) or
                (UserSetup.Department = UserSetup.Department::Marketing) then
                CurrPage.Editable := true;
        end;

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

    // procedure QuantityOfItem(Item: Record Item): Decimal
    // begin
    //     exit(Item."Qty. on Sales Order")
    // end;

    // procedure QuantityAvailable(Item: Record Item): Decimal
    // begin
    //     exit(Item."Qty. on Purch. Order" - Item."Qty. on Sales Order")
    // end;
}