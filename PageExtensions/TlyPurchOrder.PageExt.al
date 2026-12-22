pageextension 50050 TlyPurchOrder extends "Purchase Order"
{
    layout
    {
        movefirst(General; "Buy-from Vendor No.")

        addafter("Buy-from Vendor No.")
        {
            field("Manufacturer Code"; Rec."Manufacturer Code")
            {
                Caption = 'Manufacturer Code';
                ToolTip = 'Manufacturer Code';
                ApplicationArea = All;
                Importance = Additional;
            }
        }

        moveafter("Manufacturer Code"; "Buy-from Vendor Name", "Buy-from")

        moveafter("Buy-from"; "Buy-from Address", "Buy-from Address 2", "Buy-from City", "Buy-from County", "Buy-from Post Code", "Buy-from Country/Region Code", "Location Code", "Shipment Method Code", "Posting Date", "Order Date", "Document Date", "Vendor Order No.", "Vendor Shipment No.", "Vendor Invoice No.", Status)

        addafter(Status)
        {
            field("No. Printed"; Rec."No. Printed")
            {
                Caption = 'Quantity Printed';
                ToolTip = 'Quantity Printed';
                ApplicationArea = All;
                Importance = Additional;
            }
        }

        moveafter("No. Printed"; "No. of Archived Versions")

        addafter("No. of Archived Versions")
        {
            field("Last Archived Date"; Rec."Last Archived Date")
            {
                Caption = 'Last Archived Date';
                ToolTip = 'Last Archived Date';
                ApplicationArea = All;
                Importance = Additional;
                Editable = false;
            }

            field(SystemCreatedBy; LookupUserId.UserId(Rec.SystemCreatedBy))
            {
                Caption = 'Created By';
                ToolTip = 'Created By';
                ApplicationArea = All;
                Importance = Additional;
            }

            field(SystemCreatedAt; Rec.SystemCreatedAt)
            {
                Caption = 'Created At';
                ToolTip = 'Created At';
                ApplicationArea = All;
                Importance = Additional;
            }

            field(SystemModifiedBy; LookupUserId.UserId(Rec.SystemModifiedBy))
            {
                Caption = 'Modified By';
                ToolTip = 'Modified By';
                ApplicationArea = All;
                Importance = Additional;
            }

            field(SystemModifiedAt; Rec.SystemModifiedAt)
            {
                Caption = 'Modified At';
                ToolTip = 'Modified At';
                ApplicationArea = All;
                Importance = Additional;
            }
        }

        addafter("Currency Code")
        {
            field("Currency Factor"; Rec."Currency Factor")
            {
                Caption = 'Currency Factor';
                ToolTip = 'Currency Factor';
                ApplicationArea = All;
                Importance = Standard;
            }
        }

        moveafter("Currency Factor"; "Vendor Posting Group", "Payment Method Code", "Payment Terms Code", "Due Date", "Pmt. Discount Date", "Payment Discount %", "Tax Liable", "Tax Area Code", "Tax Exemption No.", "Shortcut Dimension 1 Code", "Shortcut Dimension 2 Code")

        movefirst("Shipping and Payment"; "Lead Time Calculation")

        addafter(ShippingOptionWithLocation)
        {
            field("Location Code1"; Rec."Location Code")
            {
                Caption = 'Location Code';
                ToolTip = 'Location Code';
                ApplicationArea = All;
                Importance = Standard;
            }
        }

        modify("Buy-from Vendor Name")
        {
            //TLY-SD - 03/26/2026 - added here so user can't find records via name which can mess stuff up
            trigger OnLookup(var Text: Text): Boolean
            begin
                //do nothing
            end;
        }
        modify(ShippingOptionWithLocation)
        {
            Importance = Standard;
        }

        modify("Posting Date")
        {
            Importance = Promoted;
            Editable = true;
        }

        modify("Order Date")
        {
            Importance = Promoted;
        }

        modify("Vendor Order No.")
        {
            Importance = Promoted;
        }

        modify("Buy-from Vendor No.")
        {
            Importance = Standard;
            Visible = true;
            Caption = 'Vendor No.';
        }

        modify("Buy-from Contact No.")
        {
            Visible = false;
        }

        modify(BuyFromContactPhoneNo)
        {
            Visible = false;
        }

        modify(BuyFromContactMobilePhoneNo)
        {
            Visible = false;
        }

        modify(BuyFromContactEmail)
        {
            Visible = false;
        }

        modify("Buy-from Contact")
        {
            Visible = false;
        }

        modify("Quote No.")
        {
            Visible = false;
        }

        modify("Order Address Code")
        {
            Visible = true;
            Importance = Additional;
        }

        modify("Responsibility Center")
        {
            Visible = false;
        }

        modify(Status)
        {
            Visible = true;
            Importance = Standard;
        }

        modify("Ship-to Phone No.")
        {
            Visible = false;
        }

        modify(Prepayment)
        {
            Visible = false;
        }

        modify("VAT Bus. Posting Group")
        {
            Visible = false;
        }

        modify("Provincial Tax Area Code")
        {
            Visible = false;
        }

        modify("Payment Reference")
        {
            Visible = false;
        }

        modify("Creditor No.")
        {
            Visible = false;
        }

        modify("On Hold")
        {
            Visible = false;
        }

        modify("Remit-to Code")
        {
            Visible = false;
        }

        modify("Vendor Posting Group")
        {
            Visible = true;
            Importance = Standard;
        }

        modify("Inbound Whse. Handling Time")
        {
            Visible = false;
        }

        modify("Invoice Received Date")
        {
            Visible = false;
        }

        modify("Your Reference")
        {
            Visible = false;
        }

        modify("Vendor Shipment No.")
        {
            Visible = true;
        }

        modify("Assigned User ID")
        {
            Visible = false;
        }

        modify("Sell-to Customer No.")
        {
            Importance = Additional;
        }

        modify("Shortcut Dimension 1 Code")
        {
            Importance = Promoted;
        }
        modify("Shortcut Dimension 2 Code")
        {
            Importance = Promoted;
        }

        modify("Payment Terms Code")
        {
            Visible = true;
            Importance = Standard;
        }

        modify("Payment Discount %")
        {
            Visible = true;
        }

        modify("Currency Code")
        {
            Importance = Standard;
        }

        modify("Tax Liable")
        {
            Importance = Promoted;
        }

        modify("Lead Time Calculation")
        {
            Importance = Additional;
        }

        modify("Requested Receipt Date")
        {
            Importance = Additional;
        }

        modify("Promised Receipt Date")
        {
            Importance = Additional;
        }

        modify("Tax Area Code")
        {
            Importance = Promoted;
        }

        modify("TPS CMG Transfer Order No.")
        {
            Visible = false;
        }

        // modify(PurchaseOrderLinkedToEdoc)
        // {
        //     Visible = false;
        // }

        modify("Location Code")
        {
            Editable = true;
        }

        modify("Purchaser Code")
        {
            Visible = false;
        }

        modify("No.")
        {
            Visible = false;
        }

        modify("Pmt. Discount Date")
        {
            Importance = Standard;
        }

        modify("Due Date")
        {
            Importance = Standard;
        }

        modify("Payment Method Code")
        {
            Importance = Standard;
        }

        modify("Expected Receipt Date")
        {
            Visible = false;
        }
    }
    actions
    {
        addlast(Category_Category10)
        {
            actionref(PrintReceivingPurchase; "Receiving Report (PO)")
            { }
        }

        addlast(Category_Category8)
        {
            actionref(MarkAsTPSInventoryItem_Promoted; MarkAsTPSInventoryItem)
            { }

            actionref(ChangeLog_Promoted; ChangeLog)
            { }
        }

        addlast(Print)
        {
            action("Receiving Report (PO)")
            {
                ApplicationArea = All;
                Caption = 'Receiving Report (PO)';
                Image = Print;
                ToolTip = 'Receiving Report (PO)';
                trigger OnAction()
                var
                    TorlysDocPrint: Codeunit TlyDocumentPrint;
                begin
                    TorlysDocPrint.PrintReceivingPOFromPO(Rec);
                end;
            }
        }

        addfirst("F&unctions")
        {
            action(MarkAsTPSInventoryItem)
            {
                Caption = 'Mark As TPS Inventory Item';
                ToolTip = 'Mark As TPS Inventory Item';
                ApplicationArea = All;
                Image = MakeAgreement;
                trigger OnAction()
                var
                    PurchLine: Record "Purchase Line";
                begin
                    PurchLine.Reset();
                    PurchLine.SetRange("Document No.", Rec."No.");
                    PurchLine.SetFilter(Type, 'Item');
                    PurchLine.SetRange("TPS CMG Inventory Item", false);
                    if PurchLine.FindSet() then begin
                        repeat
                            PurchLine.Validate("TPS CMG Inventory Item", true);
                            PurchLine.Modify(true);
                            Message('Item # %1 (line # %2) now marked as TPS CMG Inventory Item.', PurchLine."No.", PurchLine."Line No.");
                        until PurchLine.Next() = 0;
                    end else begin
                        Message('No changes made, all lines already marked as TPS CMG Inventory Item.');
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
        }

        modify("Create &Whse. Receipt")
        {
            Visible = false;
        }

        modify("Create Inventor&y Put-away/Pick")
        {
            Visible = false;
        }

        modify("Send Intercompany Purchase Order")
        {
            Visible = false;
        }
    }

    var
        LookupUserId: Codeunit TlyLookupUserID;
}
