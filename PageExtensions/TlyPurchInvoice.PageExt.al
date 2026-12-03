pageextension 50051 TlyPurchInvoice extends "Purchase Invoice"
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

        moveafter("Buy-from"; "Buy-from Address", "Buy-from Address 2", "Buy-from City", "Buy-from County", "Buy-from Post Code", "Buy-from Country/Region Code", "Location Code", "Posting Date", "Document Date", "Vendor Invoice No.", "Purchaser Code", Status)

        addafter(Status)
        {
            field("No. Printed"; Rec."No. Printed")
            {
                Caption = 'Quantity Printed';
                ToolTip = 'Quantity Printed';
                ApplicationArea = All;
                Importance = Additional;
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
            }
        }

        moveafter("Currency Factor"; "Vendor Posting Group", "Payment Method Code", "Payment Terms Code", "Due Date", "Pmt. Discount Date", "Payment Discount %", "Tax Liable", "Tax Area Code", "Tax Exemption No.", "Shortcut Dimension 1 Code", "Shortcut Dimension 2 Code")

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
            importance = Standard;
        }

        modify(PayToOptions)
        {
            Importance = Standard;
        }

        modify("Remit-to Code")
        {
            visible = false;
        }

        modify("No.")
        {
            Visible = false;
        }

        modify("Purchaser Code")
        {
            Importance = Standard;
        }

        modify("Campaign No.")
        {
            Visible = false;
        }

        modify("Responsibility Center")
        {
            Visible = false;
        }

        modify("Assigned User ID")
        {
            Visible = false;
        }

        modify("Buy-from Contact")
        {
            Visible = false;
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

        modify("Expected Receipt Date")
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

        modify("Buy-from Vendor No.")
        {
            Importance = Promoted;
        }

        modify("Invoice Received Date")
        {
            visible = false;
        }

        modify("Status")
        {
            Importance = Standard;
            Visible = true;
        }

        modify("Vendor Posting Group")
        {
            Importance = Standard;
        }

        modify("Payment Method Code")
        {
            Importance = Standard;
        }

        modify("Pmt. Discount Date")
        {
            Importance = Standard;
        }

        modify("Shortcut Dimension 1 Code")
        {
            Visible = true;
        }

        modify("Shortcut Dimension 2 Code")
        {
            Visible = true;
        }

        modify("Posting Date")
        {
            Editable = true;
            Importance = Promoted;
        }
    }

    actions
    {
        addlast(Category_Category5)
        {
            actionref(ChangeLog_Promoted; ChangeLog)
            { }
        }

        addfirst("F&unctions")
        {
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
    }

    var
        LookupUserId: Codeunit TlyLookupUserID;
}
