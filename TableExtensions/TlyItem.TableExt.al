tableextension 50027 TlyItem extends Item
{
    fields
    {
        field(50001; "New Item"; Boolean)
        {
            Caption = 'New Item';
            DataClassification = CustomerContent;
            trigger OnValidate()
            begin
                if "New Item" = true then
                    if "Current Item" = true then
                        Error('Item cannot be NEW and CURRENT')
                    else if "Sunset Item" = true then
                        Error('Item cannot be NEW and SUNSET')
                    else if "Discontinued Item" = true then
                        Error('Item cannot be NEW and DISCONTINUED')
            end;
        }

        field(50002; "Current Item"; Boolean)
        {
            Caption = 'Current Item';
            DataClassification = CustomerContent;
            trigger OnValidate()
            begin
                if "Current Item" = true then
                    if "New Item" = true then
                        Error('Item cannot be CURRENT and NEW')
                    else if "Sunset Item" = true then
                        Error('Item cannot be CURRENT and SUNSET')
                    else if "Discontinued Item" = true then
                        Error('Item cannot be CURRENT and DISCONTINUED');
            end;
        }

        field(50003; "Special Item"; Boolean)
        {
            Caption = 'Special Item';
            DataClassification = CustomerContent;
        }

        field(50004; "Clearance Item"; Boolean)
        {
            Caption = 'Clearance Item';
            DataClassification = CustomerContent;
        }

        field(50005; "Discontinued Item"; Boolean)
        {
            Caption = 'Discontinued Item';
            DataClassification = CustomerContent;
            trigger OnValidate()
            begin
                if "Discontinued Item" = true then
                    if "New Item" = true then
                        Error('Item cannot be DISCONTINUED and NEW')
                    else if "Current Item" = true then
                        Error('Item cannot be DISCONTINUED and CURRENT')
                    else if "Sunset Item" = true then
                        Error('Item cannot be DISCONTINUED and SUNSET');

                if ("Discontinued Item" = false) and (CopyStr("No.", 1, 2) = 'Z-') then
                    Error('If this sku is no longer DISCONTINUED, you must un-Z it!');
            end;
        }

        field(50006; "Discontinued Date"; Date)
        {
            Caption = 'Discontinued Date';
            DataClassification = CustomerContent;
        }

        field(50007; "Inactive Current Item"; Boolean)
        {
            Caption = 'Inactive Current Item';
            DataClassification = CustomerContent;
        }

        field(50008; "Production Date Required"; Boolean)
        {
            Caption = 'Production Date Required';
            DataClassification = CustomerContent;
        }

        field(50010; "Sunset Item"; Boolean)
        {
            Caption = 'Sunset Item';
            DataClassification = CustomerContent;
            trigger OnValidate()
            begin
                if "Sunset Item" = true then
                    if "New Item" = true then
                        Error('Item cannot be SUNSET and NEW')
                    else if "Current Item" = true then
                        Error('Item cannot be SUNSET and CURRENT')
                    else if "Discontinued Item" = true then
                        Error('Item cannot be SUNSET and DISCONTINUED')
            end;
        }

        field(50011; "Sunset Date"; Date)
        {
            Caption = 'Sunset Date';
            DataClassification = CustomerContent;
        }

        field(50015; "High Shade Variation"; Boolean)
        {
            Caption = 'High Shade Variation';
            DataClassification = CustomerContent;
        }

        field(50016; "Automatically Allocate"; Boolean)
        {
            Caption = 'Automatically Allocate';
            DataClassification = CustomerContent;
        }

        field(50017; "Allow SO Unit Cost Edit"; Boolean)
        {
            Caption = 'Allow SO Unit Cost Edit';
            DataClassification = CustomerContent;
        }

        field(50019; "In Catalogue"; Boolean)
        {
            Caption = 'In Catalogue';
            DataClassification = CustomerContent;
        }

        field(50020; "Launch Date"; Date)
        {
            Caption = 'Launch Date';
            DataClassification = CustomerContent;
        }

        field(50021; "Qty. to Ship"; Decimal)
        {
            Caption = 'Qty. to Ship';
            DecimalPlaces = 0 : 5;
            FieldClass = FlowField;
            // CalcFormula = Sum("Sales Line"."Qty. to Ship (Base)" where("Document Type" = const(Order), "No." = field("No."), "Location Code" = field("Location Filter")));
            CalcFormula = sum("Sales Line"."Qty. to Ship (Base)" where("Document Type" = const(Order),
                                                                            Type = const(Item),
                                                                            "No." = field("No."),
                                                                            "Shortcut Dimension 1 Code" = field("Global Dimension 1 Filter"),
                                                                            "Shortcut Dimension 2 Code" = field("Global Dimension 2 Filter"),
                                                                            "Location Code" = field("Location Filter"),
                                                                            "Drop Shipment" = field("Drop Shipment Filter"),
                                                                            "Variant Code" = field("Variant Filter"),
                                                                            "Shipment Date" = field("Date Filter"),
                                                                            "Unit of Measure Code" = field("Unit of Measure Filter")));
            Editable = false;
        }

        field(50022; "Qty. to Ship (Transfer)"; Decimal)
        {
            Caption = 'Quantity to Ship (Transfer)';
            DecimalPlaces = 0 : 5;
            FieldClass = FlowField;
            // CalcFormula = Sum("Transfer Line"."Qty. to Ship (Base)" where("Item No." = field("No."), "Transfer-from Code" = field("Location Filter")));
            CalcFormula = sum("Transfer Line"."Qty. to Ship (Base)" where("Derived From Line No." = const(0),
                                                                              "Item No." = field("No."),
                                                                              "Transfer-from Code" = field("Location Filter"),
                                                                              "Variant Code" = field("Variant Filter"),
                                                                              "Shortcut Dimension 1 Code" = field("Global Dimension 1 Filter"),
                                                                              "Shortcut Dimension 2 Code" = field("Global Dimension 2 Filter"),
                                                                              "Receipt Date" = field("Date Filter"),
                                                                              "Unit of Measure Code" = field("Unit of Measure Filter")));
            Editable = false;
        }

        field(50023; "Qty. to Receive (Transfer)"; Decimal)
        {
            Caption = 'Quantity to Receive (Transfer)';
            DecimalPlaces = 0 : 5;
            FieldClass = FlowField;
            // CalcFormula = Sum("Transfer Line"."Qty. to Receive (Base)" where("Item No." = field("No."), "Transfer-to Code" = field("Location Filter")));
            CalcFormula = sum("Transfer Line"."Qty. to Receive (Base)" where("Derived From Line No." = const(0),
                                                                              "Item No." = field("No."),
                                                                              "Transfer-to Code" = field("Location Filter"),
                                                                              "Variant Code" = field("Variant Filter"),
                                                                              "Shortcut Dimension 1 Code" = field("Global Dimension 1 Filter"),
                                                                              "Shortcut Dimension 2 Code" = field("Global Dimension 2 Filter"),
                                                                              "Receipt Date" = field("Date Filter"),
                                                                              "Unit of Measure Code" = field("Unit of Measure Filter")));
            Editable = false;
        }

        field(50024; "Qty. on Hand (TOR)"; Decimal)
        {
            Caption = 'Quantity on Hand (TOR)';
            DecimalPlaces = 0 : 5;
            FieldClass = FlowField;
            CalcFormula = sum("Item Ledger Entry".Quantity where("Item No." = field("No."),
                                                                  "Global Dimension 1 Code" = field("Global Dimension 1 Filter"),
                                                                  "Global Dimension 2 Code" = field("Global Dimension 2 Filter"),
                                                                  "Location Code" = filter('TOR'),
                                                                  "Drop Shipment" = field("Drop Shipment Filter"),
                                                                  "Variant Code" = field("Variant Filter"),
                                                                  "Lot No." = field("Lot No. Filter"),
                                                                  "Serial No." = field("Serial No. Filter"),
                                                                  "Unit of Measure Code" = field("Unit of Measure Filter"),
                                                                  "Package No." = field("Package No. Filter")));
            Editable = false;
        }

        field(50025; "Qty. on Sales Order (TOR)"; Decimal)
        {
            Caption = 'Quantity on Sales Order - TOR';
            DecimalPlaces = 0 : 5;
            FieldClass = FlowField;
            CalcFormula = Sum("Sales Line"."Outstanding Qty. (Base)" where
                                                        ("Document Type" = const(Order),
                                                        Type = const(Item),
                                                        "No." = field("No."),
                                                        "Shortcut Dimension 1 Code" = field("Global Dimension 1 Filter"),
                                                        "Shortcut Dimension 2 Code" = field("Global Dimension 2 Filter"),
                                                        "Location Code" = filter('TOR'),
                                                        "Drop Shipment" = field("Drop Shipment Filter"),
                                                        "Variant Code" = field("Variant Filter"),
                                                        "Shipment Date" = field("Date Filter")));
            Editable = false;
        }

        field(50026; "Qty. on Hand (QUATOR)"; Decimal)
        {
            Caption = 'Quantity on Hand (QUATOR)';
            DecimalPlaces = 0 : 5;
            FieldClass = FlowField;
            CalcFormula = sum("Item Ledger Entry".Quantity where("Item No." = field("No."),
                                                                  "Global Dimension 1 Code" = field("Global Dimension 1 Filter"),
                                                                  "Global Dimension 2 Code" = field("Global Dimension 2 Filter"),
                                                                  "Location Code" = filter('QUATOR'),
                                                                  "Drop Shipment" = field("Drop Shipment Filter"),
                                                                  "Variant Code" = field("Variant Filter"),
                                                                  "Lot No." = field("Lot No. Filter"),
                                                                  "Serial No." = field("Serial No. Filter"),
                                                                  "Unit of Measure Code" = field("Unit of Measure Filter"),
                                                                  "Package No." = field("Package No. Filter")));
            Editable = false;
        }

        field(50027; "Qty. on Sales Order (CAL)"; Decimal)
        {
            Caption = 'Quantity on Sales Order - CAL';
            DecimalPlaces = 0 : 5;
            FieldClass = FlowField;
            CalcFormula = Sum("Sales Line"."Outstanding Qty. (Base)" where
                                                        ("Document Type" = const(Order),
                                                        Type = const(Item),
                                                        "No." = field("No."),
                                                        "Shortcut Dimension 1 Code" = field("Global Dimension 1 Filter"),
                                                        "Shortcut Dimension 2 Code" = field("Global Dimension 2 Filter"),
                                                        "Location Code" = filter('CAL'),
                                                        "Drop Shipment" = field("Drop Shipment Filter"),
                                                        "Variant Code" = field("Variant Filter"),
                                                        "Shipment Date" = field("Date Filter")));
            Editable = false;
        }

        field(50028; "Previous Full 3 Months Sales"; Decimal)
        {
            Caption = 'Previous Full 3 Months Sales';
            DecimalPlaces = 0 : 5;
            // FieldClass = FlowField;
            Editable = false;
            ObsoleteState = Removed;
            ObsoleteReason = 'TLY-SD - 07/15/2026 - not used, created other field';
        }

        field(50029; "Previous Full 3 Months Filter"; Date)
        {
            Caption = 'Previous Full 3 Months Filter';
            // FieldClass = FlowField;
            Editable = false;
            ObsoleteState = Removed;
            ObsoleteReason = 'TLY-SD - 07/15/2026 - not used, created other field';
        }

        field(50030; "Qty. on Hand (CAL)"; Decimal)
        {
            Caption = 'Quantity on Hand (CAL)';
            DecimalPlaces = 0 : 5;
            FieldClass = FlowField;
            CalcFormula = sum("Item Ledger Entry".Quantity where("Item No." = field("No."),
                                                                  "Global Dimension 1 Code" = field("Global Dimension 1 Filter"),
                                                                  "Global Dimension 2 Code" = field("Global Dimension 2 Filter"),
                                                                  "Location Code" = filter('CAL'),
                                                                  "Drop Shipment" = field("Drop Shipment Filter"),
                                                                  "Variant Code" = field("Variant Filter"),
                                                                  "Lot No." = field("Lot No. Filter"),
                                                                  "Serial No." = field("Serial No. Filter"),
                                                                  "Unit of Measure Code" = field("Unit of Measure Filter"),
                                                                  "Package No." = field("Package No. Filter")));
            Editable = false;
        }

        field(50031; "Qty. on Hand (QUACAL)"; Decimal)
        {
            Caption = 'Quantity on Hand (QUACAL)';
            DecimalPlaces = 0 : 5;
            FieldClass = FlowField;
            CalcFormula = sum("Item Ledger Entry".Quantity where("Item No." = field("No."),
                                                                  "Global Dimension 1 Code" = field("Global Dimension 1 Filter"),
                                                                  "Global Dimension 2 Code" = field("Global Dimension 2 Filter"),
                                                                  "Location Code" = filter('QUACAL'),
                                                                  "Drop Shipment" = field("Drop Shipment Filter"),
                                                                  "Variant Code" = field("Variant Filter"),
                                                                  "Lot No." = field("Lot No. Filter"),
                                                                  "Serial No." = field("Serial No. Filter"),
                                                                  "Unit of Measure Code" = field("Unit of Measure Filter"),
                                                                  "Package No." = field("Package No. Filter")));
            Editable = false;
        }

        field(50032; "Qty. on Hand (CLAIMSTOR)"; Decimal)
        {
            Caption = 'Quantity on Hand (CLAIMSTOR)';
            DecimalPlaces = 0 : 5;
            FieldClass = FlowField;
            CalcFormula = sum("Item Ledger Entry".Quantity where("Item No." = field("No."),
                                                                  "Global Dimension 1 Code" = field("Global Dimension 1 Filter"),
                                                                  "Global Dimension 2 Code" = field("Global Dimension 2 Filter"),
                                                                  "Location Code" = filter('CLAIMS TOR'),
                                                                  "Drop Shipment" = field("Drop Shipment Filter"),
                                                                  "Variant Code" = field("Variant Filter"),
                                                                  "Lot No." = field("Lot No. Filter"),
                                                                  "Serial No." = field("Serial No. Filter"),
                                                                  "Unit of Measure Code" = field("Unit of Measure Filter"),
                                                                  "Package No." = field("Package No. Filter")));
            Editable = false;
        }

        field(50033; "Qty. on Hand (CLAIMSCAL)"; Decimal)
        {
            Caption = 'Quantity on Hand (CLAIMSCAL)';
            DecimalPlaces = 0 : 5;
            FieldClass = FlowField;
            CalcFormula = sum("Item Ledger Entry".Quantity where("Item No." = field("No."),
                                                                  "Global Dimension 1 Code" = field("Global Dimension 1 Filter"),
                                                                  "Global Dimension 2 Code" = field("Global Dimension 2 Filter"),
                                                                  "Location Code" = filter('CLAIMS CAL'),
                                                                  "Drop Shipment" = field("Drop Shipment Filter"),
                                                                  "Variant Code" = field("Variant Filter"),
                                                                  "Lot No." = field("Lot No. Filter"),
                                                                  "Serial No." = field("Serial No. Filter"),
                                                                  "Unit of Measure Code" = field("Unit of Measure Filter"),
                                                                  "Package No." = field("Package No. Filter")));
            Editable = false;
        }

        field(50040; "Qty. on Hand (SCANGLOBAL)"; Decimal)
        {
            Caption = 'Quantity on Hand (SCANGLOBAL)';
            DecimalPlaces = 0 : 5;
            FieldClass = FlowField;
            CalcFormula = sum("Item Ledger Entry".Quantity where("Item No." = field("No."),
                                                                  "Global Dimension 1 Code" = field("Global Dimension 1 Filter"),
                                                                  "Global Dimension 2 Code" = field("Global Dimension 2 Filter"),
                                                                  "Location Code" = filter('SCANGLOBAL'),
                                                                  "Drop Shipment" = field("Drop Shipment Filter"),
                                                                  "Variant Code" = field("Variant Filter"),
                                                                  "Lot No." = field("Lot No. Filter"),
                                                                  "Serial No." = field("Serial No. Filter"),
                                                                  "Unit of Measure Code" = field("Unit of Measure Filter"),
                                                                  "Package No." = field("Package No. Filter")));
            Editable = false;
        }

        field(50041; "Qty. on Hand (KRN)"; Decimal)
        {
            Caption = 'Quantity on Hand (KRN)';
            DecimalPlaces = 0 : 5;
            FieldClass = FlowField;
            CalcFormula = sum("Item Ledger Entry".Quantity where("Item No." = field("No."),
                                                                  "Global Dimension 1 Code" = field("Global Dimension 1 Filter"),
                                                                  "Global Dimension 2 Code" = field("Global Dimension 2 Filter"),
                                                                  "Location Code" = filter('KRN'),
                                                                  "Drop Shipment" = field("Drop Shipment Filter"),
                                                                  "Variant Code" = field("Variant Filter"),
                                                                  "Lot No." = field("Lot No. Filter"),
                                                                  "Serial No." = field("Serial No. Filter"),
                                                                  "Unit of Measure Code" = field("Unit of Measure Filter"),
                                                                  "Package No." = field("Package No. Filter")));
            Editable = false;
        }

        field(50043; "VMI Stock"; Decimal)
        {
            Caption = 'VMI Stock';
            DecimalPlaces = 0 : 5;
            DataClassification = CustomerContent;
            // FieldClass = FlowField;
            // CalcFormula = sum("Purchase Line"."Outstanding Qty. (Base)" where("Document Type" = const(Order),
            //                                                                    Type = const(Item),
            //                                                                    "No." = field("No."),
            //                                                                    "Shortcut Dimension 1 Code" = field("Global Dimension 1 Filter"),
            //                                                                    "Shortcut Dimension 2 Code" = field("Global Dimension 2 Filter"),
            //                                                                    "Location Code" = filter('VMI'),
            //                                                                    "Drop Shipment" = field("Drop Shipment Filter"),
            //                                                                    "Variant Code" = field("Variant Filter"),
            //                                                                    "Expected Receipt Date" = field("Date Filter"),
            //                                                                    "Unit of Measure Code" = field("Unit of Measure Filter")));
            Editable = false;
            ObsoleteState = Removed;
            ObsoleteReason = 'TLY-SD - 07/15/2026 - needed to change field type and it would not let me, so just disco as no one asks about it.';
        }

        field(50044; "Qty. on Transfer Order"; Decimal)
        {
            Caption = 'Quantity on Transfer Order';
            DecimalPlaces = 0 : 5;
            FieldClass = FlowField;
            // CalcFormula = Sum("Transfer Line"."Quantity (Base)" where("Item No." = field("No.")));
            CalcFormula = sum("Transfer Line"."Outstanding Qty. (Base)" where("Derived From Line No." = const(0),
                                                                              "Item No." = field("No."),
                                                                              "Transfer-to Code" = field("Location Filter"),
                                                                              "Variant Code" = field("Variant Filter"),
                                                                              "Shortcut Dimension 1 Code" = field("Global Dimension 1 Filter"),
                                                                              "Shortcut Dimension 2 Code" = field("Global Dimension 2 Filter"),
                                                                              "Receipt Date" = field("Date Filter"),
                                                                              "Unit of Measure Code" = field("Unit of Measure Filter")));
            Editable = false;
        }

        field(50045; "Incoming ROs"; Decimal)
        {
            Caption = 'Incoming ROs';
            DecimalPlaces = 0 : 5;
            // FieldClass = FlowField;
            Editable = false;
            ObsoleteState = Removed;
            ObsoleteReason = 'TLY-SD - 07/15/2026 - not used, created other field';
        }

        field(50046; "Compare Unit of Measure"; Code[20])
        {
            Caption = 'Compare Unit of Measure';
            DataClassification = CustomerContent;
            TableRelation = "Item Unit of Measure".Code where("Item No." = field("No."));
            trigger OnValidate()
            begin
                //TLY-SD - 11/19/2026 - start
                if (Rec."Compare Unit of Measure" <> 'CASE') and (Rec."Compare Unit of Measure" <> '') then
                    Error('This must be set to CASE or blank.');

                if Rec."Compare Unit of Measure" = 'CASE' then begin
                    "NTN Order Decimal Qty. Allow" := 2;
                end else begin
                    "NTN Order Decimal Qty. Allow" := 0;
                end;
                //TLY-SD - 11/19/2026 - end
            end;
        }

        field(50047; "Sales Price Code"; Code[20])
        {
            DataClassification = CustomerContent;
            TableRelation = TlySalesPriceCode;
            Caption = 'Sales Price Code';
        }

        field(50048; "Replacement Cost"; Decimal)
        {
            Caption = 'Replacement Cost';
            FieldClass = FlowField;
            CalcFormula = Lookup(TlyReplacementCosts."Unit Cost (LCY)" where("Item No." = field("No."), "Date" = field("Replacement Cost (Date)")));
            Editable = false;
        }

        field(50049; "Replacement Cost (Date)"; Date)
        {
            Caption = 'Replacement Cost Date';
            FieldClass = FlowField;
            CalcFormula = Max(TlyReplacementCosts."Date" where("Item No." = field("No.")));
            Editable = false;
        }

        field(50050; "Tariff No. (Sales)"; Code[20])
        {
            Caption = 'Tariff No. (Sales)';
            DataClassification = CustomerContent;
            TableRelation = "Tariff Number";
        }

        field(50051; "Tariff Charge Required"; Boolean)
        {
            Caption = 'Tariff Charge Required';
            DataClassification = CustomerContent;
            ObsoleteState = Removed;
            ObsoleteReason = 'TLY-SD - 07/15/2026 - not used, created other field';
        }

        field(50052; "Customs/Tariff Note"; Text[50])
        {
            Caption = 'Customs/Tariff Note';
            DataClassification = CustomerContent;
        }

        field(50053; "Qty. on Hand (TMT)"; Decimal)
        {
            Caption = 'Quantity on Hand (TMT)';
            DecimalPlaces = 0 : 5;
            FieldClass = FlowField;
            CalcFormula = sum("Item Ledger Entry".Quantity where("Item No." = field("No."),
                                                                  "Global Dimension 1 Code" = field("Global Dimension 1 Filter"),
                                                                  "Global Dimension 2 Code" = field("Global Dimension 2 Filter"),
                                                                  "Location Code" = filter('TMT'),
                                                                  "Drop Shipment" = field("Drop Shipment Filter"),
                                                                  "Variant Code" = field("Variant Filter"),
                                                                  "Lot No." = field("Lot No. Filter"),
                                                                  "Serial No." = field("Serial No. Filter"),
                                                                  "Unit of Measure Code" = field("Unit of Measure Filter"),
                                                                  "Package No." = field("Package No. Filter")));
            Editable = false;
        }
        field(50054; "BO - Backorder Status"; Boolean)
        {
            Caption = 'BO - Backorder Status';
            DataClassification = CustomerContent;
            Description = 'TLY-SD - 03/02/2026';
        }
        field(50055; "BO - Low Stock"; Boolean)
        {
            Caption = 'BO - Low Stock';
            DataClassification = CustomerContent;
            Description = 'TLY-SD - 03/02/2026';
        }
        field(50056; "BO - Quality Issue"; Boolean)
        {
            Caption = 'BO - Quality Issue';
            DataClassification = CustomerContent;
            Description = 'TLY-SD - 03/02/2026';
        }
        field(50057; "BO - Production Delay"; Boolean)
        {
            Caption = 'BO - Production Delay';
            DataClassification = CustomerContent;
            Description = 'TLY-SD - 03/02/2026';
        }
        field(50058; "BO - Spike In Sales"; Boolean)
        {
            Caption = 'BO - Spike In Sales';
            DataClassification = CustomerContent;
            Description = 'TLY-SD - 03/02/2026';
        }
        field(50059; "BO - Transit Delay"; Boolean)
        {
            Caption = 'BO - Transit Delay';
            DataClassification = CustomerContent;
            Description = 'TLY-SD - 03/02/2026';
        }
        field(50060; "BO - Get Well Date"; Text[30])
        {
            Caption = 'BO - Get Well Date';
            DataClassification = CustomerContent;
            Description = 'TLY-SD - 03/02/2026';
        }
        field(50061; "Qty. on Hand (ONWATER)"; Decimal)
        {
            Caption = 'Quantity on Hand (ONWATER)';
            DecimalPlaces = 0 : 5;
            FieldClass = FlowField;
            CalcFormula = sum("Item Ledger Entry".Quantity where("Item No." = field("No."),
                                                                  "Global Dimension 1 Code" = field("Global Dimension 1 Filter"),
                                                                  "Global Dimension 2 Code" = field("Global Dimension 2 Filter"),
                                                                  "Location Code" = filter('ONWATER'),
                                                                  "Drop Shipment" = field("Drop Shipment Filter"),
                                                                  "Variant Code" = field("Variant Filter"),
                                                                  "Lot No." = field("Lot No. Filter"),
                                                                  "Serial No." = field("Serial No. Filter"),
                                                                  "Unit of Measure Code" = field("Unit of Measure Filter"),
                                                                  "Package No." = field("Package No. Filter")));
            Editable = false;
        }
        field(50062; "QC Inspection Required"; Boolean)
        {
            Caption = 'QC Inspection Required';
            DataClassification = CustomerContent;
            Description = 'TLY-SD - 03/06/2026 - requested by JK';
        }
        field(50063; "Outbound Duty % to US"; Decimal)
        {
            Caption = 'Outbound Duty % to US';
            FieldClass = FlowField;
            CalcFormula = lookup(TlyItemAdditionalCosts.Amount where("Item Category Code" = field("Item Category Code"), "Additional Cost Type" = filter('DUTY OUTBOUND'), "Ending Date" = filter(0D)));
            Editable = false;
        }
        field(50064; "Sales (Qty.) - 90D"; Decimal)
        {
            CalcFormula = - sum("Value Entry"."Invoiced Quantity" where("Item Ledger Entry Type" = const(Sale),
                                                                        "Item No." = field("No."),
                                                                        "Global Dimension 1 Code" = field("Global Dimension 1 Filter"),
                                                                        "Global Dimension 2 Code" = field("Global Dimension 2 Filter"),
                                                                        "Location Code" = field("Location Filter"),
                                                                        "Drop Shipment" = field("Drop Shipment Filter"),
                                                                        "Variant Code" = field("Variant Filter"),
                                                                        "Posting Date" = field("90D Filter")));
            Caption = 'Sales (Qty.) - 13W';
            DecimalPlaces = 0 : 5;
            Editable = false;
            FieldClass = FlowField;
            AutoFormatType = 0;
        }

        field(50065; "Purchases (Qty.) - 90D"; Decimal)
        {
            CalcFormula = sum("Item Ledger Entry"."Invoiced Quantity" where("Entry Type" = const(Purchase),
                                                                             "Item No." = field("No."),
                                                                             "Global Dimension 1 Code" = field("Global Dimension 1 Filter"),
                                                                             "Global Dimension 2 Code" = field("Global Dimension 2 Filter"),
                                                                             "Location Code" = field("Location Filter"),
                                                                             "Drop Shipment" = field("Drop Shipment Filter"),
                                                                             "Variant Code" = field("Variant Filter"),
                                                                             "Posting Date" = field("90D Filter"),
                                                                             "Lot No." = field("Lot No. Filter"),
                                                                             "Serial No." = field("Serial No. Filter"),
                                                                             "Package No." = field("Package No. Filter")));
            Caption = 'Purchases (Qty.) - 13W';
            DecimalPlaces = 0 : 5;
            Editable = false;
            FieldClass = FlowField;
            AutoFormatType = 0;
        }

        field(50066; "90D Filter"; Date)
        {
            Caption = '13W Filter';
            FieldClass = FlowFilter;
        }

        field(50067; "Qty. on Hand (TR-BRANCH)"; Decimal)
        {
            Caption = 'Quantity on Hand (TR-BRANCH)';
            DecimalPlaces = 0 : 5;
            FieldClass = FlowField;
            CalcFormula = sum("Item Ledger Entry".Quantity where("Item No." = field("No."),
                                                                  "Global Dimension 1 Code" = field("Global Dimension 1 Filter"),
                                                                  "Global Dimension 2 Code" = field("Global Dimension 2 Filter"),
                                                                  "Location Code" = filter('TR-BRANCH'),
                                                                  "Drop Shipment" = field("Drop Shipment Filter"),
                                                                  "Variant Code" = field("Variant Filter"),
                                                                  "Lot No." = field("Lot No. Filter"),
                                                                  "Serial No." = field("Serial No. Filter"),
                                                                  "Unit of Measure Code" = field("Unit of Measure Filter"),
                                                                  "Package No." = field("Package No. Filter")));
            Editable = false;
        }
        field(50068; "Qty. on Hand (TR-WATER)"; Decimal)
        {
            Caption = 'Quantity on Hand (TR-WATER)';
            DecimalPlaces = 0 : 5;
            FieldClass = FlowField;
            CalcFormula = sum("Item Ledger Entry".Quantity where("Item No." = field("No."),
                                                                  "Global Dimension 1 Code" = field("Global Dimension 1 Filter"),
                                                                  "Global Dimension 2 Code" = field("Global Dimension 2 Filter"),
                                                                  "Location Code" = filter('TR-WATER*'),
                                                                  "Drop Shipment" = field("Drop Shipment Filter"),
                                                                  "Variant Code" = field("Variant Filter"),
                                                                  "Lot No." = field("Lot No. Filter"),
                                                                  "Serial No." = field("Serial No. Filter"),
                                                                  "Unit of Measure Code" = field("Unit of Measure Filter"),
                                                                  "Package No." = field("Package No. Filter")));
            Editable = false;
        }

        field(50069; "Qty. in Transit (TOR)"; Decimal)
        {
            CalcFormula = sum("Transfer Line"."Qty. in Transit (Base)" where("Derived From Line No." = const(0),
                                                                              "Item No." = field("No."),
                                                                              "Transfer-to Code" = filter('TOR'),
                                                                              "Variant Code" = field("Variant Filter"),
                                                                              "Shortcut Dimension 1 Code" = field("Global Dimension 1 Filter"),
                                                                              "Shortcut Dimension 2 Code" = field("Global Dimension 2 Filter"),
                                                                              "Receipt Date" = field("Date Filter"),
                                                                              "Unit of Measure Code" = field("Unit of Measure Filter")));
            Caption = 'Qty. in Transit (TOR)';
            ToolTip = 'Specifies the quantity of the items that are currently in transit.';
            DecimalPlaces = 0 : 5;
            Editable = false;
            FieldClass = FlowField;
            AutoFormatType = 0;
        }

        field(50070; "Qty. in Transit (CAL)"; Decimal)
        {
            CalcFormula = sum("Transfer Line"."Qty. in Transit (Base)" where("Derived From Line No." = const(0),
                                                                              "Item No." = field("No."),
                                                                              "Transfer-to Code" = filter('CAL'),
                                                                              "Variant Code" = field("Variant Filter"),
                                                                              "Shortcut Dimension 1 Code" = field("Global Dimension 1 Filter"),
                                                                              "Shortcut Dimension 2 Code" = field("Global Dimension 2 Filter"),
                                                                              "Receipt Date" = field("Date Filter"),
                                                                              "Unit of Measure Code" = field("Unit of Measure Filter")));
            Caption = 'Qty. in Transit (CAL)';
            ToolTip = 'Specifies the quantity of the items that are currently in transit.';
            DecimalPlaces = 0 : 5;
            Editable = false;
            FieldClass = FlowField;
            AutoFormatType = 0;
        }

        modify("Vendor No.")
        {
            trigger OnAfterValidate()
            var
                SKU: Record "Stockkeeping Unit";
                SKUcount: Integer;
            begin
                //TLY-SD - 06/18/2026 - when using SKU, need to update this field
                SKU.Reset();
                SKU.SetRange("Item No.", Rec."No.");
                if SKU.Find('-') then begin
                    repeat
                        SKU."Vendor No." := Rec."Vendor No.";
                        SKU.Modify(true);
                    until SKU.Next() = 0;
                end;
            end;
        }

        modify("Vendor Item No.")
        {
            trigger OnAfterValidate()
            var
                SKU: Record "Stockkeeping Unit";
                SKUcount: Integer;
            begin
                //TLY-SD - 06/18/2026 - when using SKU, need to update this field
                SKU.Reset();
                SKU.SetRange("Item No.", Rec."No.");
                if SKU.Find('-') then begin
                    repeat
                        SKU."Vendor Item No." := Rec."Vendor Item No.";
                        SKU.Modify(true);
                    until SKU.Next() = 0;
                end;
            end;
        }

        modify("NTN Web Enabled")
        {
            trigger OnAfterValidate()
            begin
                //TLY-SD - 11/12/2026
                if Rec."NTN Web Enabled" = true then begin
                    Rec."NTN Show Actual INV. on Web" := true;
                    Rec."NTN Inventory Threshold" := 999999;
                end
            end;
        }
    }

    fieldgroups
    {
        addlast(DropDown; "Description 2", "Item Category Code")
        {
        }
    }

    trigger OnBeforeRename()
    begin
        if (CopyStr("No.", 1, 2) = 'Z-') and (Rec."Discontinued Item" = false) then
            Error('You cannot Z out a sku until it is marked DISCONTINUED!');
        if (CopyStr("No.", 1, 2) = 'Z-') and (Rec."NTN Web Enabled" = true) then
            Error('You cannot Z out a sku until it is not WEB ENABLED!');
        if (CopyStr("No.", 1, 2) = 'Z-') and (Rec."In Catalogue" = true) then
            Error('You cannot Z out a sku until it is not IN CATALOGUE!');
    end;

    procedure ShowShortcutDimCode(var ShortcutDimCode: array[8] of Code[20])
    var
        Dimension: Record "Default Dimension";
    begin
        ClearShortcutDimCode(ShortcutDimCode);
        Dimension.Reset();
        Dimension.SetRange("Table ID", 27);
        Dimension.SetRange("No.", Rec."No.");

        if Dimension.FindSet() then
            repeat
                case Dimension."Dimension Code" of
                    'REGION':
                        ShortcutDimCode[1] := Dimension."Dimension Value Code";
                    'DEPARTMENT':
                        ShortcutDimCode[2] := Dimension."Dimension Value Code";
                    'CHANNEL':
                        ShortcutDimCode[3] := Dimension."Dimension Value Code";
                    'PRODUCT':
                        ShortcutDimCode[4] := Dimension."Dimension Value Code";
                    'BUYING GROUP':
                        ShortcutDimCode[5] := Dimension."Dimension Value Code";
                    'PROJECT':
                        ShortcutDimCode[6] := Dimension."Dimension Value Code";
                    'AUTOMOTIVE':
                        ShortcutDimCode[7] := Dimension."Dimension Value Code";
                    'REBATE GROUP':
                        ShortcutDimCode[8] := Dimension."Dimension Value Code";
                end;
            until Dimension.Next() = 0;
    end;

    local procedure ClearShortcutDimCode(var ShortcutDimCode: array[8] of Code[20])
    var
        i: Integer;
    begin
        for i := 1 to 8 do
            ShortcutDimCode[i] := '';
    end;
}
