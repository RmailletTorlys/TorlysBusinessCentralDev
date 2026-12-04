pageextension 56660 TlyPostedReturnRcpt extends "Posted Return Receipt"
{
    layout
    {
        moveafter("Sell-to Customer No."; "Ship-to Code", "Sell-to Customer Name", "Sell-to Address", "Sell-to Address 2", "Sell-to City", "Sell-to County", "Sell-to Post Code", "Sell-to Country/Region Code")

        addafter("Sell-to Country/Region Code")
        {
            field("Order Method"; Rec."Order Method")
            {
                Caption = 'Order Method';
                ToolTip = 'Order Method';
                ApplicationArea = All;
            }
        }

        addafter("Order Method")
        {
            field("Your Reference"; Rec."Your Reference")
            {
                Caption = 'Your Reference';
                ToolTip = 'Your Reference';
                ApplicationArea = All;
            }
        }


        moveafter("Your Reference"; "External Document No.")

        addafter("External Document No.")
        {
            field("Tag Name"; Rec."Tag Name")
            {
                Caption = 'Tag Name';
                ToolTip = 'Tag Name';
                ApplicationArea = All;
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
                Editable = false;
            }
            field("Order Comment"; Rec."Order Comment")
            {
                Caption = 'Order Comment';
                ToolTip = 'Order Comment';
                ApplicationArea = All;
            }
            field("Reason Code"; Rec."Reason Code")
            {
                Caption = 'Reason Code';
                ToolTip = 'Reason Code';
                ApplicationArea = All;
            }
            field("Original Invoice No."; Rec."Original Invoice No.")
            {
                Caption = 'Original Invoice No.';
                ToolTip = 'Original Invoice No.';
                ApplicationArea = All;
                Importance = Standard;
                trigger OnDrillDown()
                var
                    SalesInv: Record "Sales Invoice Header";
                begin
                    //TLY-SD - 11/13/2026 - start - a temporary fix to allow for BC invoice validation but skip for NAV until we can turn TableRelation on
                    SalesInv.Reset();
                    SalesInv.SetRange("No.", Rec."Original Invoice No.");
                    if SalesInv.Find('-') then begin
                        Page.Run(132, SalesInv);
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
        }

        moveafter("Rebill Invoice No."; "Return Order No.", "Posting Date")

        addafter("Posting Date")
        {
            field("Order Date"; Rec."Order Date")
            {
                Caption = 'Order Date';
                ToolTip = 'Order Date';
                ApplicationArea = All;
                Editable = false;
                Importance = Standard;
            }
        }

        moveafter("Order Date"; "Location Code", "No. Printed")

        addafter("No. Printed")
        {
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

        addbefore("Ship-to Name")
        {
            field("Ship-to Code1"; Rec."Ship-to Code")
            {
                Caption = 'Ship-to Code';
                ToolTip = 'Ship-to Code';
                ApplicationArea = All;
                Importance = Standard;
                Editable = false;
            }
        }

        addafter("Shipping Agent Code")
        {
            field("Shipping Comment"; Rec."Shipping Comment")
            {
                Caption = 'Shipping Comment';
                ToolTip = 'Shipping Comment';
                ApplicationArea = All;
                Importance = Standard;
                MultiLine = true;
            }
        }

        moveafter("Shortcut Dimension 2 Code"; "Salesperson Code")

        modify("Sell-to Contact No.")
        {
            Visible = false;
        }

        modify("Sell-to")
        {
            Visible = false;
        }

        modify("Sell-to Contact")
        {
            Visible = false;
        }

        modify(SellToPhoneNo)
        {
            Visible = false;
        }

        modify(SellToMobilePhoneNo)
        {
            Visible = false;
        }

        modify(SellToEmail)
        {
            Visible = false;
        }

        modify("Document Date")
        {
            Visible = false;
        }

        modify("Responsibility Center")
        {
            Visible = false;
        }

        modify("Bill-to Contact No.")
        {
            Visible = false;
        }

        modify("Bill-to Contact")
        {
            Visible = false;
        }

        modify(BillToContactPhoneNo)
        {
            Visible = false;
        }

        modify(BillToContactMobilePhoneNo)
        {
            Visible = false;
        }

        modify(BillToContactEmail)
        {
            Visible = false;
        }

        modify("Ship-to Phone No.")
        {
            Visible = false;
        }

        modify("Ship-to Contact")
        {
            Visible = false;
        }

        modify("Package Tracking No.")
        {
            Visible = false;
        }

        modify("Shipment Date")
        {
            Visible = false;
        }

        modify("Shipping Agent Code")
        {
            Importance = Standard;
        }

    }

    var
        LookupUserId: Codeunit TlyLookupUserID;
        ShortcutDimCode: array[8] of Code[20];

    trigger OnAfterGetRecord()
    begin
        Rec.ShowShortcutDimCode(ShortcutDimCode);
    end;
}
