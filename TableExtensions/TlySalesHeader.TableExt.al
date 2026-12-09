tableextension 50036 TlySalesHeader extends "Sales Header"
{
    fields
    {
        field(50001; "Salesperson Commission"; Decimal)
        {
            Caption = 'Salesperson Commission';
            DecimalPlaces = 2;
            DataClassification = CustomerContent;
        }

        field(50002; "Salesperson Code 2"; code[20])
        {
            Caption = 'Salesperson Code 2';
            TableRelation = "Salesperson/Purchaser";
            DataClassification = CustomerContent;
        }

        field(50003; "Salesperson Commission 2"; Decimal)
        {
            Caption = 'Salesperson Commission 2';
            DecimalPlaces = 2;
            DataClassification = CustomerContent;
        }

        field(50004; "Salesperson Code 3"; code[20])
        {
            Caption = 'Salesperson Code 3';
            TableRelation = "Salesperson/Purchaser";
            DataClassification = CustomerContent;
        }

        field(50005; "Salesperson Commission 3"; Decimal)
        {
            Caption = 'Salesperson Commission 3';
            DecimalPlaces = 2;
            DataClassification = CustomerContent;
        }

        field(50006; "Order Time"; Time)
        {
            Caption = 'Order Time';
            DataClassification = CustomerContent;
            ObsoleteState = Removed;
        }

        field(50007; "Order Type"; Text[20])
        {
            Caption = 'Order Type';
            TableRelation = TlyOrderType;
            DataClassification = CustomerContent;
        }

        field(50008; "Tag Name"; Text[30])
        {
            Caption = 'Tag Name';
            DataClassification = CustomerContent;
        }

        field(50009; "Temporary Hold"; Boolean)
        {
            Caption = 'Temporary Hold';
            DataClassification = CustomerContent;
            trigger OnValidate()
            begin
                if "Temporary Hold" then "Order Type" := 'Hold Order'
            end;
        }

        field(50010; "No. Pick Slips Printed"; Integer)
        {
            Caption = 'No. Pick Slip Printed';
            DataClassification = CustomerContent;
        }

        field(50011; "Pick Slip Printed By"; Code[50])
        {
            Caption = 'Pick Slip Printed By';
            TableRelation = "User Details";
            DataClassification = CustomerContent;
        }

        field(50012; "Pick Slip Printed Date"; Date)
        {
            Caption = 'Pick Slip Printed Date';
            DataClassification = CustomerContent;
        }

        field(50013; "Pick Slip Printed Time"; Time)
        {
            Caption = 'Pick Slip Printed Time';
            DataClassification = CustomerContent;
        }

        field(50014; "Popup Modify By"; Code[20])
        {
            Caption = 'Warehouse Notify By';
            TableRelation = "User Details";
            DataClassification = CustomerContent;
        }

        field(50015; "Popup Modify Date"; Date)
        {
            Caption = 'Warehouse Notify Date';
            DataClassification = CustomerContent;
        }

        field(50016; "Popup Modify Time"; Time)
        {
            Caption = 'Warehouse Notify Time';
            DataClassification = CustomerContent;
        }

        field(50017; "Original Invoice No."; Code[20])
        {
            Caption = 'Original Invoice No.';
            // TableRelation = "Sales Invoice Header"."No." where("Sell-to Customer No." = field("Sell-to Customer No."));
            // TableRelation = if ("Original Invoice No." = const('IN')) "Sales Invoice Header"."No." where("Sell-to Customer No." = field("Sell-to Customer No."));
            DataClassification = CustomerContent;
            trigger OnValidate()
            var
                SalesInvHeader: Record "Sales Invoice Header";
                SalesHeader: Record "Sales Header";
                SalesCrMemo: Record "Sales Cr.Memo Header";
            // SalesInvoiceHeader: Record "Sales Invoice Header";
            begin
                //TLY-SD - 11/12/2026 - start - a temporary fix to allow for BC invoice validation but skip for NAV until we can turn TableRelation on
                if (CopyStr(Rec."Original Invoice No.", 1, 1) = '9') and (StrLen(Rec."Original Invoice No.") = 6) then begin
                    exit;
                end else if Rec."Original Invoice No." = '' then begin
                    exit;
                end else begin
                    SalesInvHeader.Reset();
                    SalesInvHeader.SetRange("Sell-to Customer No.", Rec."Sell-to Customer No.");
                    SalesInvHeader.SetRange("No.", Rec."Original Invoice No.");
                    if not SalesInvHeader.Find('-') then
                        Error('This invoice is not for this customer.');
                end;
                //TLY-SD - 11/12/2026 - end

                if (Rec."Original Invoice No." <> '') and (Rec."Document Type" in [Rec."Document Type"::"Return Order", Rec."Document Type"::"Credit Memo"]) then begin
                    if Rec."Original Invoice No." <> xRec."Original Invoice No." then begin
                        // Check open CM/RO
                        SalesHeader.Reset;
                        SalesHeader.SetRange("Sell-to Customer No.", Rec."Sell-to Customer No.");
                        SalesHeader.SetRange("Original Invoice No.", Rec."Original Invoice No.");
                        // SalesHeader.SetFilter("Document Type", '%1', Rec."Document Type"::"Credit Memo"); //TLY-SD - 11/06/2026 - check all types, not just CM
                        if (SalesHeader.Find('-') and (SalesHeader."No." <> Rec."No.")) then
                            Message('Invoice number %1 exists on open credit memo %3. Please investigate!', Rec."Original Invoice No.", SalesHeader."Document Type", SalesHeader."No.");
                        // Check posted CR
                        SalesCrMemo.Reset;
                        SalesCrMemo.SetRange("Sell-to Customer No.", "Sell-to Customer No.");
                        SalesCrMemo.SetRange("Original Invoice No.", "Original Invoice No.");
                        if SalesCrMemo.Find('-') and (SalesCrMemo."No." <> "No.") then
                            Message('Invoice number %1 exists on posted credit memo %2. Please investigate!', Rec."Original Invoice No.", SalesCrMemo."No.");
                    end;
                    "Return Must Return By Date" := WorkDate() + 14; //TLY-SD - 03/26/2026
                end;

                //     if (Rec."Original Invoice No." <> '') and (Rec."Document Type" in [Rec."Document Type"::"Return Order", Rec."Document Type"::"Credit Memo"]) then begin
                //         SalesInvoiceHeader.Get(Rec."Original Invoice No.");
                //         Rec."External Document No." := SalesInvoiceHeader."External Document No.";
                //         Rec."Tag Name" := SalesInvoiceHeader."Tag Name";
                //         Rec."Salesperson Code" := SalesInvoiceHeader."Salesperson Code";
                //         Rec."Salesperson Commission" := SalesInvoiceHeader."Salesperson Commission";
                //         Rec."Salesperson Code 2" := SalesInvoiceHeader."Salesperson Code 2";
                //         Rec."Salesperson Commission 2" := SalesInvoiceHeader."Salesperson Commission 2";
                //         Rec."Salesperson Code 3" := SalesInvoiceHeader."Salesperson Code 3";
                //         Rec."Salesperson Commission 3" := SalesInvoiceHeader."Salesperson Commission 3";
                //     end;
            end;
        }
        field(50018; "Rebill Invoice No."; Code[20])
        {
            Caption = 'Rebill Invoice No.';
            TableRelation = "Sales Invoice Header"."No." where("Sell-to Customer No." = field("Sell-to Customer No."));
            DataClassification = CustomerContent;
        }

        field(50020; "Qty. to Ship"; Decimal)
        {
            Caption = 'Qty. to ship';
            CalcFormula = Sum("Sales Line"."Qty. to Ship" where("Document No." = field("No.")));
            FieldClass = FlowField;
        }

        field(50021; "Outstanding Quantity"; Decimal)
        {
            Caption = 'Outstanding Quantity';
            CalcFormula = Sum("Sales Line"."Outstanding Quantity" where("Document No." = field("No.")));
            FieldClass = FlowField;
        }

        field(50022; "Sample Allowance Exclusion"; Boolean)
        {
            Caption = 'Sample Allowance Exclusion';
            DataClassification = CustomerContent;
        }

        field(50023; "CM Accuracy Approval By"; code[20])
        {
            Caption = 'CM Accuracy Approval By';
            TableRelation = "User Details";
            DataClassification = CustomerContent;
        }

        field(50024; "CM Accuracy Approval Date"; Date)
        {
            Caption = 'CM Accuracy Approval Date';
            DataClassification = CustomerContent;
        }

        field(50025; "Do Not Mail Credit Note"; Boolean)
        {
            Caption = 'Do Not Mail Credit Note';
            DataClassification = CustomerContent;
        }

        field(50026; "Picked By"; code[20])
        {
            Caption = 'Picked By';
            DataClassification = CustomerContent;
            TableRelation = "Salesperson/Purchaser".Code where("Job Title" = filter('Warehouse Associate'));
        }

        field(50027; "Audited By"; code[20])
        {
            Caption = 'Audited By';
            DataClassification = CustomerContent;
            TableRelation = "Salesperson/Purchaser".Code where("Job Title" = filter('Warehouse Associate'));
        }

        field(50028; "Freight Zone Code"; Code[20])
        {
            Caption = 'Freight Zone Code';
            DataClassification = CustomerContent;
            TableRelation = TlyFreightZone;
        }

        field(50029; "CM Approved By"; code[20])
        {
            Caption = 'CM Approved By';
            TableRelation = "User Details";
            DataClassification = CustomerContent;
        }

        field(50030; "CM Approved Date"; Date)
        {
            Caption = 'CM Approved Date';
            DataClassification = CustomerContent;
        }

        field(50031; "Order Method"; Text[20])
        {
            Caption = 'Order Method';
            DataClassification = CustomerContent;
            TableRelation = TlyOrderMethod;
        }

        field(50037; "Shipping Instructions"; Text[20])
        {
            Caption = 'Shipping Instructions';
            DataClassification = CustomerContent;
            TableRelation = TlyShippingInstructions;
        }

        field(50040; "Shipping Comment"; Text[100])
        {
            Caption = 'Shipping Comment';
            DataClassification = CustomerContent;
        }

        field(50041; "MK Required"; Boolean)
        {
            Caption = 'MK Required';
            DataClassification = CustomerContent;
        }

        field(50042; "MK Required Type"; Enum TlyMKRequiredType)
        {
            Caption = 'MK Required Type';
            DataClassification = CustomerContent;
            // OptionMembers = " ","Plank","Swatch","Chainset","Custom";
        }
        field(50043; "MK Staged"; Boolean)
        {
            Caption = 'MK Staged';
            DataClassification = CustomerContent;
        }
        field(50044; "MK Staged Location"; Code[20])
        {
            Caption = 'MK Staged Location';
            TableRelation = TlyMKStagedLocation;
            DataClassification = CustomerContent;
        }
        field(50045; "MK Intransit"; Boolean)
        {
            Caption = 'MK Intransit';
            DataClassification = CustomerContent;
        }
        field(50046; "MK Received"; Boolean)
        {
            Caption = 'MK Received';
            DataClassification = CustomerContent;
        }

        field(50047; "Club"; Enum TlyClub)
        {
            Caption = 'Club';
            FieldClass = FlowField;
            CalcFormula = Lookup(Customer.Club where("No." = field("Sell-to Customer No.")));
            // OptionMembers = None,"Power Up","Power Up National","Power Up Assurance","Power Up USA";
            Editable = false;
        }

        field(50048; "Power Up Level"; Enum TlyPowerUpLevel)
        {
            Caption = 'Club';
            FieldClass = FlowField;
            CalcFormula = Lookup(Customer."Power Up Level" where("No." = field("Sell-to Customer No.")));
            // OptionMembers = None,"Premier","Elite","Designer";
            Editable = false;
        }
        field(50049; "BOL No."; Code[20])
        {
            Caption = 'BOL No.';
            TableRelation = TlyBillOfLadingHeader;
            DataClassification = CustomerContent;
        }

        field(50050; "MK Staged Quantity"; Integer)
        {
            Caption = 'MK Staged Quantity';
            DataClassification = CustomerContent;
        }

        field(50051; "Received By"; Code[20])
        {
            Caption = 'Received By';
            DataClassification = CustomerContent;
            TableRelation = "Salesperson/Purchaser".Code where("Job Title" = filter('Warehouse Associate'));
        }

        field(50052; "Put Away Date"; Date)
        {
            Caption = 'Return Put Away Date';
            DataClassification = CustomerContent;
        }
        field(50053; "Return Claim No."; Code[20])
        {
            Caption = 'Return Claim No.';
            DataClassification = CustomerContent;
        }
        field(50054; "Return BOL No."; Code[20])
        {
            Caption = 'Return BOL No.';
            DataClassification = CustomerContent;
        }
        field(50055; "Order Comment"; Text[30])
        {
            Caption = 'Order Comment';
            DataClassification = CustomerContent;
        }

        field(50056; "Temporary Posting Hold"; Boolean)
        {
            Caption = 'Temporary Posting Hold';
            DataClassification = CustomerContent;
        }

        field(50057; "Warehouse Notify Modify Field"; Text[20])
        {
            Caption = 'Warehouse Notify Field';
            DataClassification = CustomerContent;
        }

        field(50058; "Entered By"; Code[50])
        {
            Caption = 'Entered By';
            DataClassification = CustomerContent;
        }
        field(50059; "Entered At"; DateTime)
        {
            Caption = 'Entered At';
            DataClassification = CustomerContent;
        }

        field(50060; "Pick Slip Printed At"; DateTime)
        {
            Caption = 'Pick Slip Printed At';
            DataClassification = CustomerContent;
        }

        field(50061; "Warehouse Notify At"; DateTime)
        {
            Caption = 'Warehouse Notify At';
            DataClassification = CustomerContent;
        }

        field(50062; "Return Must Return By Date"; Date)
        {
            Caption = 'Return Must Return By Date';
            DataClassification = CustomerContent;
        }

        field(50063; "Return Damaged Detected"; Boolean)
        {
            Caption = 'Return Damaged Detected';
            DataClassification = CustomerContent;
        }

        field(50064; "Return Put Away By"; Code[20])
        {
            Caption = 'Return Put Away By';
            DataClassification = CustomerContent;
            TableRelation = "Salesperson/Purchaser".Code where("Job Title" = filter('Warehouse Associate'));
        }
        field(50065; "Return Bin Location"; Code[20])
        {
            Caption = 'Return Bin Location';
            DataClassification = CustomerContent;
            TableRelation = "Bin".Code where("Location Code" = field("Location Code"));
        }

        field(50066; "Requested Shipment Date"; Date)
        {
            Caption = 'Requested Shipment Date';
            DataClassification = CustomerContent;
        }

        field(50067; "Shipping Total Incl. VAT"; Decimal)
        {
            Caption = 'Shipping Total Incl. Tax';
            Editable = false;
            CalcFormula = sum("Sales Line"."Outstanding Amount"
                          where("Document Type" = field("Document Type"),
                                 "Document No." = field("No."), "Qty. to Ship" = Filter(<> 0),
                                 Type = const(Item)));
            FieldClass = FlowField;
            ObsoleteState = Removed;
            ObsoleteReason = 'Removed 06/23/2026. Never correct, just did a calculated field on the SO list instead.';
        }

        field(50068; "MK Staged By"; Code[20])
        {
            Caption = 'MK Staged By';
            DataClassification = CustomerContent;
            TableRelation = "Salesperson/Purchaser".Code where("Job Title" = filter('Warehouse Associate'));
        }

        field(50069; "Channel Code"; Code[20])
        {
            Caption = 'Channel Code';
            FieldClass = FlowField;
            CalcFormula = lookup("Dimension Set Entry"."Dimension Value Code" where("Dimension Set ID" = field("Dimension Set ID"), "Dimension Code" = filter('CHANNEL')));
            Editable = false;
        }

        field(50070; "Warehouse Verify"; Boolean)
        {
            Caption = 'Warehouse Verify';
            DataClassification = CustomerContent;
        }

        modify("Sell-to Customer No.")
        {
            trigger OnAfterValidate()
            var
                CommentLine: Record "Comment Line";
            begin
                //TLY-SD - customer comments copy to sales header
                CopyCommentsFromCustCardToSalesHeader();

                // TLY-SD - popup comments from customer record
                CommentLine.Reset();
                CommentLine.SetRange("Table Name", Enum::"Comment Line Table Name"::Customer);
                CommentLine.SetFilter(CommentLine."No.", "Sell-to Customer No.");
                if CommentLine.Find('-') then begin
                    repeat
                        if CommentLine."Popup" = true then
                            Message('%1', CommentLine.Comment);
                    until CommentLine.Next = 0;
                end;

                // TLY-SD - default values for SWATCH SAMPLE
                if Rec."Sell-to Customer No." = 'SWATCH SAMPLE' then begin
                    Rec.Validate("Order Method", 'ONLINE');
                    Rec.Validate("Your Reference", 'SHOP AT HOME');
                    Rec.Validate("Order Type", 'SHOP AT HOME');
                    Rec.Validate("Shipping Instructions", 'SCHEDULED');
                    Rec.Validate("MK Required", true);
                    Rec.Validate("MK Required Type", Rec."MK Required Type"::Swatch);
                end;

                UpdateRegionFromSellToCust();
            end;
        }

        modify("Bill-to Customer No.")
        {
            trigger OnAfterValidate()
            // var
            // Customer: Record Customer;
            begin
                //TLY-SD - 11/24/2026 - start
                //check bill-to info and hold right away if needed
                //this is really just a temp fix for TSS orders until can get CU 50343 to work
                Customer.Reset();
                Customer.Get(Rec."Bill-to Customer No.");

                if (Rec."Document Type" = Rec."Document Type"::"Order") and (Customer."Credit Warnings" = Customer."Credit Warnings"::"Hold All") then begin
                    Rec."On Hold" := 'CR';
                end;
                //TLY-SD - 11/24/2026 - end

                UpdateRegionFromSellToCust();
            end;
        }

        modify("Ship-to Code")
        {
            trigger OnAfterValidate()
            begin
                if (Rec."Document Type" = Rec."Document Type"::Order) and (Rec."Ship-to Code" <> xRec."Ship-to Code") then begin
                    WarehouseNotifyFieldChanged := 'Ship-to Code';
                    UpdateWarehouseNotify;
                end;

                CheckShippingDays; //TLY-SD - 06/30/2026 - went live
            end;
        }

        modify("External Document No.")
        {
            trigger OnAfterValidate()
            var
                SalesHeader: Record "Sales Header";
                SalesInvoiceHeader: Record "Sales Invoice Header";
            begin
                if ("Document Type" in ["Document Type"::Order, "Document Type"::Invoice]) then begin
                    if "External Document No." <> xRec."External Document No." then begin
                        // Check open OR/SI
                        SalesHeader.Reset();
                        SalesHeader.SetRange("Sell-to Customer No.", "Sell-to Customer No.");
                        SalesHeader.SetRange("External Document No.", "External Document No.");
                        SalesHeader.SetFilter("Document Type", '%1|%2', "Document Type"::Order, "Document Type"::Invoice);
                        if (SalesHeader.Find('-') and (SalesHeader."No." <> "No.")) then
                            Error('Customer PO # %1 exists on order # %2!', "External Document No.", SalesHeader."No.");
                        // Check posted invoices
                        SalesInvoiceHeader.Reset();
                        SalesInvoiceHeader.SetRange("Sell-to Customer No.", "Sell-to Customer No.");
                        SalesInvoiceHeader.SetRange("External Document No.", "External Document No.");
                        if (SalesInvoiceHeader.Find('-')) then
                            Error('Customer PO # %1 exists on invoice # %2!', "External Document No.", SalesInvoiceHeader."No.");
                    end;
                end;
            end;
        }

        modify("Shipment Date")
        {
            trigger OnAfterValidate()
            begin
                Rec."Requested Shipment Date" := Rec."Shipment Date";

                CheckShippingDays; //TLY-SD - 06/30/2026 - went live
            end;
        }

        modify("Shipping Agent Code")
        {
            trigger OnAfterValidate()
            begin
                if (Rec."Document Type" = Rec."Document Type"::Order) and (Rec."Shipping Agent Code" <> xRec."Shipping Agent Code") then begin
                    WarehouseNotifyFieldChanged := 'Shipping Agent Code';
                    UpdateWarehouseNotify;
                end;
            end;
        }

        // modify("Location Code")
        // {
        //     trigger OnAfterValidate()
        //     begin
        //         if Rec."Location Code" = 'CAL' then begin
        //             Message('test %1', rec."Location Code");
        //             // rec.validate(Rec."SCX Ship-from Code", 'CALGARY');
        //             // rec.Modify(true);
        //         end;
        //     end;
        // }
    }

    var
        WarehouseNotifyFieldChanged: Text[20];

    trigger OnAfterInsert()
    begin
        "Entered By" := UserId;
        "Entered At" := CurrentDateTime;
        // "Order Time" := Time;
        Rec."Requested Shipment Date" := Rec."Shipment Date"; //TLY-SD - 05/08/2026
        UpdateRegionFromSellToCust();
        Rec.Modify(true);
        CopyCommentsFromCustCardToSalesHeader(); //this fires here (for new creation) and on change of customer #
    end;

    trigger OnBeforeDelete()
    var
        SalesLineCount: Record "Sales Line";
    begin
        // TLY-SD - 03/20/2026 - add this here as an extra check
        // can't delete if there are lines
        SalesLineCount.Reset();
        SalesLineCount.SetRange("Document No.", "No.");
        if SalesLineCount.Find('-') then Error('Must delete lines before deleting header.');
    end;

    procedure ShowShortcutDimCode(var ShortcutDimCode: array[8] of Code[20])
    var
        DimMgt: Codeunit "DimensionManagement";
    begin
        DimMgt.GetShortcutDimensions(Rec."Dimension Set ID", ShortcutDimCode);
    end;

    procedure UpdateWarehouseNotify()
    begin
        // populate below field only when:
        // 1) delete a line (Sales Line)
        // 2) modify Qty to Ship (Sales Line)
        // 3) modify Ship-to Code (Sales Header) //TLY-SD - 09/25/2026 - added
        // 4) modify Shipping Agent Code (Sales Header) //TLY-SD - 09/25/2026 - added
        // - for whatever reason this only works when there is a line on the order, but if there is no lines, who cares if this is modified
        // - but this makes no sense, i swear it worked at some point
        Rec."Popup Modify By" := UserId;
        Rec."Popup Modify Date" := WorkDate();
        Rec."Popup Modify Time" := Time;
        Rec."Warehouse Notify At" := CurrentDateTime;
        Rec."Warehouse Notify Modify Field" := WarehouseNotifyFieldChanged;
    end;

    local procedure CopyCommentsFromCustCardToSalesHeader()
    var
        CommentLine: Record "Comment Line";
        SalesCommentLine: Record "Sales Comment Line";
        LineNo: Integer;
    begin
        if Rec."Sell-to Customer No." = '' then
            exit;

        CommentLine.Reset();
        CommentLine.SetRange("Table Name", Enum::"Comment Line Table Name"::Customer);
        CommentLine.SetRange("No.", Rec."Sell-to Customer No.");
        CommentLine.SetRange("Copy to Sales Order", true);
        if CommentLine.FindSet() then begin
            SalesCommentLine.Reset();
            SalesCommentLine.SetCurrentKey("Document Type", "No.");
            SalesCommentLine.SetRange("Document Type", "Document Type");
            SalesCommentLine.SetRange("No.", "No.");
            if SalesCommentLine.Find('+') then
                LineNo := SalesCommentLine."Line No.";
            LineNo += 10000;
            repeat
                SalesCommentLine.Init();
                SalesCommentLine."Document Type" := Rec."Document Type";
                SalesCommentLine."No." := Rec."No.";
                SalesCommentLine."Comment Type" := CommentLine."Comment Type";
                SalesCommentLine."Line No." := LineNo;
                LineNo += 10000;
                SalesCommentLine.Date := CommentLine.Date;
                SalesCommentLine.Comment := CommentLine.Comment;
                SalesCommentLine."Print on Quote" := CommentLine."Print on Quote";
                SalesCommentLine."Print on Pick Ticket" := CommentLine."Print on Pick Ticket";
                SalesCommentLine."Print on Order Confirmation" := CommentLine."Print on Order Confirmation";
                SalesCommentLine."Print on Shipment" := CommentLine."Print on Shipment";
                SalesCommentLine."Print on Invoice" := CommentLine."Print on Invoice";
                SalesCommentLine."Print on Credit Memo" := CommentLine."Print on Credit Memo";
                SalesCommentLine."Print on Return Authorization" := CommentLine."Print on Return Authorization";
                SalesCommentLine."Print on Return Receipt" := CommentLine."Print on Return Receipt";
                SalesCommentLine.Insert();
            until CommentLine.Next() = 0;
        end;
    end;

    procedure GetShippingDays(): Text
    var
        ShippingDaysBoo: array[5] of Boolean;
        ShipToAddress: Record "Ship-to Address";
        ShippingDaysText: array[5] of Text;
        ShippingDaysOutput: Text;
        i: Integer;
    begin
        ShipToAddress.Reset();
        ShipToAddress.SetRange("Customer No.", Rec."Sell-to Customer No.");
        ShipToAddress.SetRange(Code, Rec."Ship-to Code");
        if ShipToAddress.Find('-') then begin

            ShippingDaysBoo[1] := ShipToAddress."Ships On - Monday";
            ShippingDaysBoo[2] := ShipToAddress."Ships On - Tuesday";
            ShippingDaysBoo[3] := ShipToAddress."Ships On - Wednesday";
            ShippingDaysBoo[4] := ShipToAddress."Ships On - Thursday";
            ShippingDaysBoo[5] := ShipToAddress."Ships On - Friday";

            ShippingDaysText[1] := 'Monday';
            ShippingDaysText[2] := 'Tuesday';
            ShippingDaysText[3] := 'Wednesday';
            ShippingDaysText[4] := 'Thursday';
            ShippingDaysText[5] := 'Friday';

            for i := 1 to ArrayLen(ShippingDaysBoo) do begin
                if ShippingDaysBoo[i] then begin
                    if ShippingDaysOutput <> '' then
                        ShippingDaysOutput += ', ';
                    ShippingDaysOutput += ShippingDaysText[i];
                end;
            end;

            exit(ShippingDaysOutput);
        end;
    end;

    procedure CheckShippingDays()
    var
        ShipToAddress: Record "Ship-to Address";
    begin
        if Rec."Document Type" = Rec."Document Type"::Order then begin
            ShipToAddress.Reset();
            ShipToAddress.SetRange("Customer No.", Rec."Sell-to Customer No.");
            ShipToAddress.SetRange(Code, Rec."Ship-to Code");
            if ShipToAddress.Find('-') then begin
                if (Date2DWY(Rec."Shipment Date", 1) = 1) AND (not ShipToAddress."Ships On - Monday") then Message('%1 is not a ship day for this customer/ship-to code. They can ship on %2.', Format(Rec."Shipment Date", 0, '<Weekday Text>'), GetShippingDays);
                if (Date2DWY(Rec."Shipment Date", 1) = 2) AND (not ShipToAddress."Ships On - Tuesday") then Message('%1 is not a ship day for this customer/ship-to code. They can ship on %2.', Format(Rec."Shipment Date", 0, '<Weekday Text>'), GetShippingDays);
                if (Date2DWY(Rec."Shipment Date", 1) = 3) AND (not ShipToAddress."Ships On - Wednesday") then Message('%1 is not a ship day for this customer/ship-to code. They can ship on %2.', Format(Rec."Shipment Date", 0, '<Weekday Text>'), GetShippingDays);
                if (Date2DWY(Rec."Shipment Date", 1) = 4) AND (not ShipToAddress."Ships On - Thursday") then Message('%1 is not a ship day for this customer/ship-to code. They can ship on %2.', Format(Rec."Shipment Date", 0, '<Weekday Text>'), GetShippingDays);
                if (Date2DWY(Rec."Shipment Date", 1) = 5) AND (not ShipToAddress."Ships On - Friday") then Message('%1 is not a ship day for this customer/ship-to code. They can ship on %2.', Format(Rec."Shipment Date", 0, '<Weekday Text>'), GetShippingDays);
            end;
        end;
    end;

    procedure UpdateRegionFromSellToCust()
    //TLY-SD - before we did this, always took the region from the bill-to, we want from sell-to
    begin
        GetCust(Rec."Sell-to Customer No.");
        Rec.Validate(Rec."Shortcut Dimension 1 Code", Customer."Global Dimension 1 Code");
    end;
}