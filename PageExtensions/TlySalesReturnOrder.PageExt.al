pageextension 56630 TlySalesReturnOrder extends "Sales Return Order"
{
    layout
    {
        addafter("Sell-to Customer No.")
        {
            field("Ship-to Code"; Rec."Ship-to Code")
            {
                Caption = 'Ship-to Code';
                ToolTip = 'Ship-to Code';
                ApplicationArea = All;
                ShowMandatory = true;
            }
        }

        moveafter("Ship-to Code"; "Sell-to Customer Name", "Sell-to Address", "Sell-to Address 2", "Sell-to City", "Sell-to County", "Sell-to Post Code", "Sell-to Country/Region Code")

        addafter("Sell-to Country/Region Code")
        {
            field("Order Method"; Rec."Order Method")
            {
                Caption = 'Order Method';
                ToolTip = 'Order Method';
                ShowMandatory = true;
                ApplicationArea = All;
                trigger OnValidate()
                begin
                    if (Rec."Order Method" = '') and (Rec.Status = Rec.Status::Released) then
                        Error('Cannot delete if order released');
                end;
            }
        }

        moveafter("Order Method"; "Your Reference", "External Document No.")

        addafter("External Document No.")
        {
            field("Tag Name"; Rec."Tag Name")
            {
                Caption = 'Tag Name';
                ToolTip = 'Tag Name';
                ApplicationArea = All;
                ShowMandatory = true;
                trigger OnValidate()
                begin
                    if (Rec."Tag Name" = '') and (Rec.Status = Rec.Status::Released) then
                        Error('Cannot delete if order released');
                end;
            }
            field(ShortcutDimCode3; ShortcutDimCode[3])
            {
                ApplicationArea = Dimensions;
                CaptionClass = '1,2,3';
                ToolTip = 'Global Dimension 3 Code';
                TableRelation = "Dimension Value".Code where("Global Dimension No." = const(3),
                                                                  "Dimension Value Type" = const(Standard),
                                                                  Blocked = const(false));
                Visible = true;
                ShowMandatory = true;
                trigger OnValidate()
                begin
                    // if ShortcutDimCode[3] = 'RETAIL' then Rec."Return Must Return By Date" := WorkDate() + 14;
                    // if ShortcutDimCode[3] = 'BUILDER' then Rec."Return Must Return By Date" := WorkDate() + 28;
                    // if ShortcutDimCode[3] = 'COMMERCIAL' then Rec."Return Must Return By Date" := WorkDate() + 28;
                    // if ShortcutDimCode[3] = 'HOSPITALITY' then Rec."Return Must Return By Date" := WorkDate() + 28;
                    // if ShortcutDimCode[3] = 'DISTRIBUTOR' then Rec."Return Must Return By Date" := WorkDate() + 24;
                    // if ShortcutDimCode[3] = 'RENTAL' then Rec."Return Must Return By Date" := WorkDate() + 28;
                    // if ShortcutDimCode[3] = 'INSURANCE' then Rec."Return Must Return By Date" := WorkDate() + 28;

                    if (ShortcutDimCode[3] = '') and (Rec.Status = Rec.Status::Released) then
                        Error('Cannot delete if order released')
                    else
                        ValidateShortcutDimension(3);
                end;
            }
        }

        moveafter(ShortcutDimCode3; "Campaign No.")

        addafter("Campaign No.")
        {
            field("Reason Code"; Rec."Reason Code")
            {
                Caption = 'Reason Code';
                ToolTip = 'Reason Code';
                ApplicationArea = All;
                ShowMandatory = true;
                trigger OnValidate()
                begin
                    if Rec."Reason Code" = 'CLAIM-OPEN' then Rec.Validate(Rec."Location Code", '');

                    if (Rec."Reason Code" = '') and (Rec.Status = Rec.Status::Released) then
                        Error('Cannot delete if order released');
                end;
            }
            field("Original Invoice No."; Rec."Original Invoice No.")
            {
                Caption = 'Original Invoice No.';
                ToolTip = 'Original Invoice No.';
                ApplicationArea = All;
                Importance = Standard;
                ShowMandatory = true;
                trigger OnValidate()
                // // have to do this on the screen and not the table
                // var
                //     SalesInvoiceHeader: Record "Sales Invoice Header";
                //     DimensionSetEntry: Record "Dimension Set Entry";
                begin
                    //     SalesInvoiceHeader.Get(Rec."Original Invoice No.");
                    //     DimensionSetEntry.Reset();
                    //     DimensionSetEntry.SetRange("Dimension Set ID", SalesInvoiceHeader."Dimension Set ID");
                    //     DimensionSetEntry.SetFilter("Dimension Code", 'CHANNEL');
                    //     if DimensionSetEntry.Find('-') then
                    //         ShortcutDimCode[3] := DimensionSetEntry."Dimension Value Code";
                    if ShortcutDimCode[3] = 'RETAIL' then Rec."Return Must Return By Date" := WorkDate() + 14;
                    if ShortcutDimCode[3] = 'BUILDER' then Rec."Return Must Return By Date" := WorkDate() + 28;
                    if ShortcutDimCode[3] = 'COMMERCIAL' then Rec."Return Must Return By Date" := WorkDate() + 28;
                    if ShortcutDimCode[3] = 'HOSPITALITY' then Rec."Return Must Return By Date" := WorkDate() + 28;
                    if ShortcutDimCode[3] = 'DISTRIBUTOR' then Rec."Return Must Return By Date" := WorkDate() + 24;
                    if ShortcutDimCode[3] = 'RENTAL' then Rec."Return Must Return By Date" := WorkDate() + 28;
                    if ShortcutDimCode[3] = 'INSURANCE' then Rec."Return Must Return By Date" := WorkDate() + 28;
                    if ShortcutDimCode[3] = '' then Rec."Return Must Return By Date" := WorkDate() + 14;
                end;

                //TLY-SD - 11/13/2026 - start - a temporary fix to allow for BC invoice validation but skip for NAV until we can turn TableRelation on      
                trigger OnLookup(var Text: Text): Boolean
                var
                    SalesInvoiceTable: Record "Sales Invoice Header";
                    SalesInvoicePage: Page "Posted Sales Invoices";
                begin
                    //TLY-SD - 11/13/2026 - start - a temporary fix to allow for BC invoice validation but skip for NAV until we can turn TableRelation on
                    SalesInvoiceTable.Reset();
                    SalesInvoiceTable.FilterGroup(2);
                    SalesInvoiceTable.SetRange("Sell-to Customer No.", Rec."Sell-to Customer No.");
                    SalesInvoicePage.SetTableView(SalesInvoiceTable);
                    SalesInvoicePage.LookupMode(true);
                    if SalesInvoicePage.RunModal() = Action::LookupOK then begin
                        SalesInvoicePage.GetRecord(SalesInvoiceTable);
                        Rec.Validate("Original Invoice No.", SalesInvoiceTable."No.");
                    end;
                end;
                //TLY-SD - 11/13/2026 - end
            }

            field("Rebill Invoice No."; Rec."Rebill Invoice No.")
            {
                Caption = 'Rebill Invoice No.';
                ToolTip = 'Rebill Invoice No.';
                ApplicationArea = All;
                Importance = Standard;
            }
            field("Must Return Date"; Rec."Return Must Return By Date")
            {
                Caption = 'Return Must Return Date';
                ToolTip = 'Return Must Return Date';
                ApplicationArea = All;
                Importance = Standard;
            }
            field("Return Claim No."; Rec."Return Claim No.")
            {
                Caption = 'Claim No.';
                ToolTip = 'Claim No.';
                ApplicationArea = All;
                Importance = Additional;
            }
        }

        moveafter("Return Claim No."; "Posting Date", "Order Date", "Location Code")

        addafter("Location Code")
        {
            field("Order Comment"; Rec."Order Comment")
            {
                Caption = 'Order Comment';
                ToolTip = 'Order Comment';
                ApplicationArea = All;
                Importance = Standard;
            }
        }
        moveafter("Order Comment"; Status)

        addafter(Status)
        {
            field("No. Printed"; Rec."No. Printed")
            {
                Caption = 'Quantity Printed';
                ToolTip = 'Quantity Printed';
                ApplicationArea = All;
                Editable = false;
                Importance = Additional;
            }
            field("Entered By"; Rec."Entered By")
            {
                Caption = 'Entered By';
                ToolTip = 'Entered By';
                ApplicationArea = All;
                Importance = Additional;
                Editable = false;
            }
            field("Entered At"; Rec."Entered At")
            {
                Caption = 'Entered At';
                ToolTip = 'Entered At';
                ApplicationArea = All;
                Importance = Additional;
                Editable = false;
            }
            field(SystemCreatedBy; LookupUserId.UserId(Rec.SystemCreatedBy))
            {
                Caption = 'Created By';
                ToolTip = 'Created By';
                ApplicationArea = All;
                Editable = false;
                Importance = Additional;
            }
            field(SystemCreatedAt; Rec.SystemCreatedAt)
            {
                Caption = 'Created Date';
                ToolTip = 'Created Date';
                ApplicationArea = All;
                Editable = false;
                Importance = Additional;
            }
            field(SystemModifiedBy; LookupUserId.UserId(Rec.SystemModifiedBy))
            {
                Caption = 'Modified By';
                ToolTip = 'Modified By';
                ApplicationArea = All;
                Editable = false;
                Importance = Additional;
            }
            field(SystemModifiedAt; Rec.SystemModifiedAt)
            {
                Caption = 'Modified Date';
                ToolTip = 'Modified Date';
                ApplicationArea = All;
                Editable = false;
                Importance = Additional;
            }
        }

        addafter(General)
        {
            group(Warehosue)
            {
                Caption = 'Warehouse';
                field("Return BOL No."; Rec."Return BOL No.")
                {
                    Caption = 'Return BOL No.';
                    ToolTip = 'Return BOL No.';
                    ApplicationArea = All;
                    Importance = Additional;
                }
                field("Shipping Agent Code1"; Rec."Shipping Agent Code")
                {
                    Caption = 'Shipping Agent Code';
                    ToolTip = 'Shipping Agent Code';
                    ApplicationArea = All;
                    Importance = Additional;
                }
                field("Return Received By"; Rec."Received By")
                {
                    Caption = 'Return Received By';
                    ToolTip = 'Return Received By';
                    ApplicationArea = All;
                    Importance = Additional;
                }
                field("Return Damaged Detected"; Rec."Return Damaged Detected")
                {
                    Caption = 'Return Damaged Detected';
                    ToolTip = 'Return Damaged Detected';
                    ApplicationArea = All;
                    Importance = Additional;
                }
                field("Return Bin Location"; Rec."Return Bin Location")
                {
                    Caption = 'Return Bin Location';
                    ToolTip = 'Return Bin Location';
                    ApplicationArea = All;
                    Importance = Additional;
                }
                field("Return Put Away By"; Rec."Return Put Away By")
                {
                    Caption = 'Return Put Away By';
                    ToolTip = 'Return Put Away By';
                    ApplicationArea = All;
                    Importance = Additional;
                }
                field("Return Put Away Date"; Rec."Put Away Date")
                {
                    Caption = 'Return Put Away Date';
                    ToolTip = 'Return Put Away Date';
                    ApplicationArea = All;
                    Importance = Additional;
                }

                field("Warehouse Verify"; Rec."Warehouse Verify")
                {
                    Caption = 'Warehouse Verify';
                    ToolTip = 'Warehouse Verify';
                    ApplicationArea = All;
                    Importance = Additional;
                }
            }
        }

        addafter("Currency Code")
        {
            field("Currency Factor"; Rec."Currency Factor")
            {
                Caption = 'Currency Factor';
                ToolTip = 'Currency Factor';
                ApplicationArea = All;
                Importance = Additional;
            }
        }

        moveafter("Currency Factor"; "Customer Posting Group", "Tax Liable", "Tax Area Code")

        addafter("Tax Area Code")
        {
            field("Tax Exemption No."; Rec."Tax Exemption No.")
            {
                Caption = 'Tax Exemption No.';
                ToolTip = 'Tax Exemption No.';
                ApplicationArea = All;
                Importance = Additional;
            }
        }

        moveafter("Tax Exemption No."; "Shortcut Dimension 1 Code", "Shortcut Dimension 2 Code", "Salesperson Code")

        addafter("Salesperson Code")
        {
            field("Salesperson Commission"; Rec."Salesperson Commission")
            {
                Caption = 'Salesperson Commission';
                ToolTip = 'Salesperson Commission';
                ApplicationArea = All;
                Importance = Additional;
            }
            field("Salesperson Code 2"; Rec."Salesperson Code 2")
            {
                Caption = 'Salesperson Code 2';
                ToolTip = 'Salesperson Code 2';
                ApplicationArea = All;
                Importance = Additional;
            }
            field("Salesperson Commission 2"; Rec."Salesperson Commission 2")
            {
                Caption = 'Salesperson Commission 2';
                ToolTip = 'Salesperson Commission 2';
                ApplicationArea = All;
                Importance = Additional;
            }
            field("Salesperson Code 3"; Rec."Salesperson Code 3")
            {
                Caption = 'Salesperson Code 3';
                ToolTip = 'Salesperson Code 3';
                ApplicationArea = All;
                Importance = Additional;
            }
            field("Salesperson Commission 3"; Rec."Salesperson Commission 3")
            {
                Caption = 'Salesperson Commission 3';
                ToolTip = 'Salesperson Commission 3';
                ApplicationArea = All;
                Importance = Additional;
            }
        }

        moveafter("Salesperson Commission 3"; "Applies-to Doc. Type", "Applies-to Doc. No.", "Applies-to ID")

        moveafter("Shipping Agent Code"; "Shipping Agent Service Code")

        addafter("Shipping Agent Service Code")
        {
            field("Shipping Comment"; Rec."Shipping Comment")
            {
                Caption = 'Shipping Comment';
                ToolTip = 'Shipping Comment';
                ApplicationArea = All;
                Importance = Standard;
                MultiLine = true;
            }

            field("Freight Zone Code"; Rec."Freight Zone Code")
            {
                Caption = 'Freight Zone Code';
                ToolTip = 'Freight Zone Code';
                ApplicationArea = All;
                Importance = Standard;
                TableRelation = TlyFreightZone;
            }
        }

        addbefore("Ship-to Name")
        {
            field("Ship-to Code1"; Rec."Ship-to Code")
            {
                Caption = 'Ship-to Code';
                ToolTip = 'Ship-to Code';
                ApplicationArea = All;
                Importance = Standard;
            }
        }

        addbefore("Bill-to Name")
        {
            field("Bill-to Customer No."; Rec."Bill-to Customer No.")
            {
                Caption = 'Bill-to Customer No.';
                ToolTip = 'Bill-to Customer No.';
                ApplicationArea = All;
                Importance = Standard;
            }
        }

        addafter("Shipping and Billing")
        {
            group("Marketing")
            {
                Caption = 'Marketing';
                field(ShortcutDimCode5; ShortcutDimCode[5])
                {
                    ApplicationArea = Dimensions;
                    CaptionClass = '1,2,5';
                    ToolTip = 'Global Dimension 5 Code';
                    TableRelation = "Dimension Value".Code where("Global Dimension No." = const(5),
                                                            "Dimension Value Type" = const(Standard),
                                                            Blocked = const(false));
                    Visible = true;
                    ShowMandatory = true;
                    // ShowMandatory = Rec."Temporary Hold" = false;
                    trigger OnValidate()
                    begin
                        if (ShortcutDimCode[5] = '') and (Rec.Status = Rec.Status::Released) then
                            Error('Cannot delete if order released')
                        else
                            ValidateShortcutDimension(5);
                    end;
                }
                field("Club"; Rec."Club")
                {
                    Caption = 'Club';
                    ToolTip = 'Club';
                    ApplicationArea = All;
                    Importance = Standard;
                }
                field("Power Up Level"; Rec."Power Up Level")
                {
                    Caption = 'Power Up Level';
                    ToolTip = 'Power Up Level';
                    ApplicationArea = All;
                    Importance = Standard;
                }
                field("Sample Allowance Exclusion"; Rec."Sample Allowance Exclusion")
                {
                    Caption = 'Sample Allowance Exclusion';
                    ToolTip = 'Sample Allowance Exclusion';
                    ApplicationArea = All;
                    Importance = Standard;
                }
            }
        }

        modify("Sell-to Customer No.")
        {
            Importance = Standard;
            Visible = true;
        }
        modify("Sell-to Customer Name")
        {
            //TLY-SD - 03/26/2026 - added here so user can't find records via name which can mess stuff up
            trigger OnLookup(var Text: Text): Boolean
            begin
                //do nothing
            end;
        }

        modify("Your Reference")
        {
            Importance = Standard;
            ShowMandatory = true;
            Caption = 'Requested By';
            trigger OnBeforeValidate()
            begin
                if (Rec."Your Reference" = '') and (Rec.Status = Rec.Status::Released) then
                    Error('Cannot delete if order released');
            end;
        }

        modify("Sell-to")
        {
            Visible = false;
        }

        modify("Shipping Agent Code")
        {
            Importance = Standard;
            Caption = 'Shipping Agent Code';
        }

        modify("Sell-to Address")
        {
            Importance = Additional;
        }

        modify("Sell-to Address 2")
        {
            Importance = Additional;
        }

        modify("Sell-to City")
        {
            Importance = Additional;
        }

        modify("Sell-to County")
        {
            Importance = Additional;
        }

        modify("Sell-to Post Code")
        {
            Importance = Additional;
        }

        modify("Sell-to Country/Region Code")
        {
            Importance = Additional;
        }

        modify("Order Date")
        {
            Importance = Additional;
        }

        modify("Posting Date")
        {
            Importance = Additional;
        }

        modify("Salesperson Code")
        {
            Importance = Standard;
            ShowMandatory = true;
            trigger OnBeforeValidate()
            begin
                if (Rec."Salesperson Code" = '') and (Rec.Status = Rec.Status::Released) then
                    Error('Cannot delete if order released');
            end;
        }

        modify("Payment Terms Code")
        {
            Visible = false;
        }

        modify("Shortcut Dimension 1 Code")
        {
            Importance = Promoted;
            ShowMandatory = true;
        }

        modify("Currency Code")
        {
            Importance = Additional;
        }

        modify("Gen. Bus. Posting Group")
        {
            visible = false;
        }

        modify("Customer Posting Group")
        {
            Importance = Additional;
        }

        modify("Tax Liable")
        {
            Importance = Standard;
        }

        modify("Tax Area Code")
        {
            Importance = Standard;
            ShowMandatory = true;
        }

        modify("Sell-to Contact")
        {
            Visible = false;
        }

        modify("Ship-to Contact")
        {
            Visible = false;
        }

        modify(SellToMobilePhoneNo)
        {
            Visible = false;
        }

        modify(BillToContactEmail)
        {
            Visible = false;
        }

        modify("Sell-to Contact No.")
        {
            Visible = false;
        }

        modify("No. of Archived Versions")
        {
            Visible = false;
        }

        modify("Document Date")
        {
            Visible = false;
        }

        modify("External Document No.")
        {
            Visible = true;
            Importance = Standard;
            ShowMandatory = true;
            trigger OnBeforeValidate()
            begin
                if (Rec."External Document No." = '') and (Rec.Status = Rec.Status::Released) then
                    Error('Cannot delete if order released');
            end;
        }

        modify("Campaign No.")
        {
            // Visible = false;
            Importance = Additional;
        }

        modify("Responsibility Center")
        {
            Visible = false;
        }

        modify("Assigned User ID")
        {
            Visible = false;
        }

        modify("Company Bank Account Code")
        {
            Visible = false;
        }

        modify("VAT Bus. Posting Group")
        {
            Visible = false;
        }

        modify("Ship-to Phone No.")
        {
            Visible = false;
        }

        modify("Package Tracking No.")
        {
            Visible = false;
        }

        modify("Bill-to Name")
        {
            Editable = false;
        }

        modify("Bill-to Address")
        {
            Editable = false;
        }

        modify("Bill-to Address 2")
        {
            Editable = false;
        }

        modify("Bill-to City")
        {
            Editable = false;
        }

        modify("Bill-to County")
        {
            Editable = false;
        }

        modify("Bill-to Post Code")
        {
            Editable = false;
        }

        modify("Bill-to Country/Region Code")
        {
            Editable = false;
        }

        modify("Bill-to Contact No.")
        {
            visible = false;
        }

        modify("Bill-to Contact")
        {
            visible = false;
        }

        modify(BillToContactPhoneNo)
        {
            visible = false;
        }

        modify(BillToContactMobilePhoneNo)
        {
            visible = false;
        }

        modify("No.")
        {
            Visible = false;
        }

        modify("Shortcut Dimension 2 Code")
        {
            Editable = false;
            Importance = Additional;
            ShowMandatory = true;
        }

        modify("Ship-to Country/Region Code")
        {
            Importance = Standard;
        }

        modify("Payment Method Code")
        {
            Visible = false;
        }

        modify("Applies-to Doc. Type")
        {
            Importance = Standard;
        }

        modify("Applies-to Doc. No.")
        {
            Importance = Standard;
        }

        modify("Applies-to ID")
        {
            Importance = Standard;
        }

        modify("Shipment Date")
        {
            Visible = false;
        }

        modify("EU 3-Party Trade")
        {
            Visible = false;
        }

        modify("Shipment Method")
        {
            Visible = true;
        }
    }

    actions
    {
        addlast(Category_Category10)
        {
            actionref(Proforma_Promoted; PrintProforma)
            {
            }
            actionref(B13_Sales; PrintB13Sales)
            {
            }
            actionref(B13_Purchase; PrintB13Purchase)
            {
            }
        }

        addafter(Category_Category6)
        {
            actionref(WarehouseReceive_Promoted; WarehouseReceive)
            {
            }
        }

        addlast(Category_Category11)
        {
            actionref(ChangeLog_Promtoed; ChangeLog)
            { }

            actionref(RRNumberClear_Promoted; RRNumberClear)
            { }
        }

        addbefore(Category_New)
        {
            group("Customer History")
            {
                Visible = true;
                Caption = 'Customer History';
                actionref("OpenSalesOrders"; "Open Sales Orders")
                {
                }
                actionref("PostedSalesInvoices"; "Posted Sales Invoices")
                {
                }
                actionref("OpenCreditMemos"; "Open Credit Memos")
                {
                }
                actionref("OpenReturnOrders"; "Open Return Orders")
                {
                }
                actionref("PostedCreditMemos"; "Posted Credit Memos")
                {
                }
            }

        }
        addafter("Customer History")
        {
            actionref(AddRestocking_Promoted; AddRestocking)
            {
            }
        }

        addlast(Approval)
        {
            action(PrintProforma)
            {
                Caption = 'Print Proforma';
                Image = Print;
                ApplicationArea = Basic, Suite;
                trigger OnAction()
                var
                    TorlysDocPrint: Codeunit TlyDocumentPrint;
                begin
                    TorlysDocPrint.PrintProformaFromRO(Rec);
                end;
            }
            action(PrintB13Sales)
            {
                Caption = 'Print B13 Sales';
                Image = Print;
                ApplicationArea = Basic, Suite;
                trigger OnAction()
                var
                    TorlysDocPrint: Codeunit TlyDocumentPrint;
                begin
                    TorlysDocPrint.PrintB13SalesFromRO(Rec);
                end;
            }
            action(PrintB13Purchase)
            {
                Caption = 'Print B13 Purchase';
                Image = Print;
                ApplicationArea = Basic, Suite;
                trigger OnAction()
                var
                    TorlysDocPrint: Codeunit TlyDocumentPrint;
                begin
                    TorlysDocPrint.PrintB13PurchaseFromRO(Rec);
                end;
            }
        }

        addfirst("P&osting")
        {
            action(WarehouseReceive)
            {
                ToolTip = 'Warehouse Receive';
                Caption = 'Warehouse Receive';
                Image = Receipt;
                ApplicationArea = All;
                trigger OnAction()
                var
                    ReturnRcptHeader: Record "Return Receipt Header";
                    SalesPost: Codeunit "Sales-Post";
                    Text1020001: Label 'Do you want to return and print %1 for customer %2?';
                begin
                    if Rec."Shipping Agent Code" = '' then
                        Error('The Shipping Agent Code cannot be blank!');
                    if Rec."Received By" = '' then
                        Error('The Received By associate cannot be blank!');

                    if Rec."Document Type" = Rec."Document Type"::"Return Order" then begin
                        if not Confirm(Text1020001, false, Rec."No.", Rec."Sell-to Customer No.") then begin
                            Rec."Return Receipt No." := '-1';
                            exit;
                        end;
                        Rec.Receive := true;
                        Rec.Invoice := false;

                        SalesPost.Run(Rec);

                        // ReturnRcptHeader."No." := Rec."Last Return Receipt No.";
                        // ReturnRcptHeader.SetRecFilter();
                        Rec.SetRecFilter();
                        Report.RunModal(50035, true, false, Rec);
                    end;
                end;
            }
        }

        addfirst("F&unctions")
        {
            action("Open Sales Orders")
            {
                Caption = 'Open Sales Orders';
                ToolTip = 'View open sales orders for this customer';
                ApplicationArea = All;
                Image = Order;
                RunObject = Page "Sales Lines";
                RunPageLink = "Sell-to Customer No." = field("Sell-to Customer No."), "Document Type" = const(Order);
            }
            action("Posted Sales Invoices")
            {
                Caption = 'Posted Sales Invoices';
                ToolTip = 'View posted sales invoices for this customer';
                ApplicationArea = All;
                Image = Invoice;
                RunObject = Page "Posted Sales Invoice Lines";
                RunPageLink = "Sell-to Customer No." = field("Sell-to Customer No.");
            }
            action("Open Credit Memos")
            {
                Caption = 'Open Credit Memos';
                ToolTip = 'View open credit memos for this customer';
                ApplicationArea = All;
                Image = CreditMemo;
                RunObject = Page "Sales Lines";
                RunPageLink = "Sell-to Customer No." = field("Sell-to Customer No."), "Document Type" = const("Credit Memo");
            }
            action("Open Return Orders")
            {
                Caption = 'Open Return Orders';
                ToolTip = 'View open return orders for this customer';
                ApplicationArea = All;
                Image = ReturnOrder;
                RunObject = Page "Sales Lines";
                RunPageLink = "Sell-to Customer No." = field("Sell-to Customer No."), "Document Type" = const("Return Order");
            }
            action("Posted Credit Memos")
            {
                Caption = 'Posted Credit Memos';
                ToolTip = 'View posted credt memos for this customer';
                ApplicationArea = All;
                Image = PostedCreditMemo;
                RunObject = Page "Posted Sales Credit Memo Lines";
                RunPageLink = "Sell-to Customer No." = field("Sell-to Customer No.");
            }
            action(AddRestocking)
            {
                ToolTip = 'Add Restocking';
                Caption = 'Add Restocking';
                Image = PickLines;
                ApplicationArea = All;
                trigger OnAction()
                var
                    InsertReturnFees: Codeunit TlyInsertReturnFees;
                begin
                    // AddRestockingLine; //TLY-SD - 11/17/2026 - move to CU
                    InsertReturnFees.RestockingROscreens(Rec); //TLY-SD - 11/17/2026 - move to CU
                    // InsertReturnFees.FreightROscreens(Rec); //TLY-SD - 11/17/2026 - created
                end;
            }

            action(RRNumberClear)
            {
                Caption = 'Return Receipt No. Clear';
                ToolTip = 'Return Receipt No. Clear';
                ApplicationArea = All;
                Image = ClearFilter;
                trigger OnAction()
                begin
                    if Rec."Return Receipt No." = '-1' then begin
                        Rec."Return Receipt No." := '';
                        Message('Return Receipt No. cleared!');
                    end else begin
                        Error('This is not required for this order.');
                    end;
                end;
            }

            action(ChangeLog)
            {
                Caption = 'Change Log';
                ToolTip = 'Change Log';
                ApplicationArea = All;
                Image = ChangeLog;
                RunObject = Page "Change Log Entries";
                RunPageLink = "Primary Key Field 2 Value" = field("No.");
            }

            // action("Remove Posting Hold")
            // {
            //     ToolTip = 'Removes the Posting hold on an Order.';
            //     Caption = 'Remove Posting Hold';
            //     Image = Report;
            //     ApplicationArea = All;
            //     trigger OnAction()
            //     begin
            //         Rec."Temporary Posting Hold" := false;
            //         Rec.Modify(true);
            //         Message('Posting hold removed from %1.', Rec."No.");
            //     end;
            // }

            // action("Add Posting Hold")
            // {
            //     ToolTip = 'Add the Posting hold on an Order.';
            //     Caption = 'Add Posting Hold';
            //     Image = Report;
            //     ApplicationArea = All;
            //     trigger OnAction()
            //     begin
            //         Rec."Temporary Posting Hold" := true;
            //         Rec.Modify(true);
            //         Message('Posting hold removed from %1.', Rec."No.");
            //     end;
            // }
        }
        // modify(GetPostedDocumentLinesToReverse)
        // {
        //     // ApplicationArea = SalesReturnOrder;
        //     // Caption = 'Test';
        //     // ToolTip = 'Test tip';
        //     trigger OnAction()
        //     begin
        //         // Rec.GetPstdDocLinesToReverse();
        //         // CurrPage.SalesLines.Page.ForceTotalsCalculation();
        //         // CurrPage.Update();
        //     end;
        // }

        //TLY-SD - 07/24/2026 - need to hide via each action since they live in the functions menu and cant hide whole menu
        modify(Post)
        {
            Enabled = Rec."Reason Code" <> 'CLAIM-OPEN';
        }

        //TLY-SD - 07/24/2026 - need to hide via each action since they live in the functions menu and cant hide whole menu
        modify("Post and &Print")
        {
            Enabled = Rec."Reason Code" <> 'CLAIM-OPEN';
        }

        //TLY-SD - 07/24/2026 - need to hide via each action since they live in the functions menu and cant hide whole menu
        modify("Preview Posting")
        {
            Enabled = Rec."Reason Code" <> 'CLAIM-OPEN';
        }

        //TLY-SD - 07/24/2026 - need to hide via each action since they live in the functions menu and cant hide whole menu
        modify("Post &Batch")
        {
            Enabled = Rec."Reason Code" <> 'CLAIM-OPEN';
        }

        //TLY-SD - 08/20/2025 - added per LV
        modify(Release)
        {
            trigger OnBeforeAction()
            begin
                if (CopyStr(Rec."Reason Code", 1, 5) = 'CLAIM') and (Rec."Return Claim No." = '') then
                    Error('Return Claim No. not selected');
            end;
        }
    }

    trigger OnAfterGetRecord()
    begin
        Rec.ShowShortcutDimCode(ShortcutDimCode);
    end;

    local procedure ValidateShortcutDimension(DimIndex: Integer)
    var
    begin
        Rec.ValidateShortcutDimCode(DimIndex, ShortcutDimCode[DimIndex]);
    end;

    //TLY-SD - 11/17/2026 - move to CU
    // local procedure AddRestockingLine()
    // var
    //     Cust: Record "Customer";
    //     OrderAmount: Decimal;
    //     RestockingAmount: Decimal;
    //     SalesLine: Record "Sales Line";
    //     SalesSetup: Record "Sales & Receivables Setup";
    // begin
    //     SalesSetup.Get;
    //     Cust.Get(Rec."Sell-to Customer No.");
    //     if Cust."Restocking Fee %" = 0 then Error('No Restocking Fee % setup on customer card for %1.', Rec."Sell-to Customer No.");
    //     if Cust."Restocking Fee Minimum" = 0 then Error('No Restocking Fee Minimum setup on customer card for %1.', Rec."Sell-to Customer No.");

    //     // Check if restocking line exists
    //     SalesLine.Reset;
    //     SalesLine.SetRange("Document Type", Rec."Document Type");
    //     SalesLine.SetRange("Document No.", Rec."No.");
    //     SalesLine.SetRange(Type, SalesLine.Type::"G/L Account");
    //     // SalesLine.SetRange("No.", '40500');
    //     SalesLine.SetFilter("No.", SalesSetup."Restocking G/L Acc. No.");
    //     if SalesLine.Find('-') then
    //         Error('Restocking line already exists, please remove before adding new.');

    //     // Get the total of the sales order
    //     OrderAmount := 0.0;
    //     RestockingAmount := 0.0;
    //     SalesLine.Reset();
    //     SalesLine.SetRange("Document Type", Rec."Document Type");
    //     SalesLine.SetRange("Document No.", Rec."No.");
    //     SalesLine.SetRange(Type, SalesLine.Type::Item);
    //     if SalesLine.find('-') then begin
    //         repeat
    //             OrderAmount := OrderAmount + SalesLine."Line Amount";
    //         until SalesLine.next = 0;
    //     end;

    //     // Check if max has been reached and calculate amount to be charged
    //     if OrderAmount > 0 THEN
    //         if Round(OrderAmount * Cust."Restocking Fee %" / 100, 0.01, '=') < Cust."Restocking Fee Minimum" then
    //             RestockingAmount := Cust."Restocking Fee Minimum"
    //         else
    //             RestockingAmount := Round(OrderAmount * Cust."Restocking Fee %" / 100, 0.01, '=');
    //     if RestockingAmount <> 0 then begin
    //         // Fill in the Sales Line
    //         SalesLine.Reset;
    //         SalesLine.SetRange("Document Type", Rec."Document Type");
    //         SalesLine.SetRange("Document No.", Rec."No.");
    //         SalesLine.Find('+');
    //         SalesLine."Line No." := SalesLine."Line No." + 10000;
    //         SalesLine.Init;
    //         SalesLine.Validate(Type, SalesLine.Type::"G/L Account");
    //         // SalesLine.Validate("No.", '40500');
    //         SalesLine.Validate("No.", SalesSetup."Restocking G/L Acc. No.");
    //         SalesLine.Validate(Quantity, -1);
    //         SalesLine.Validate("Unit Price", RestockingAmount);
    //         SalesLine.Insert;
    //     end;
    // end;

    var
        LookupUserId: Codeunit TlyLookupUserID;
        ShortcutDimCode: array[8] of Code[20];
    // MustReturnDate: Date;
}
