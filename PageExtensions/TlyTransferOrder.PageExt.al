pageextension 55740 TlyTransferOrder extends "Transfer Order"
{
    layout
    {
        addbefore("Transfer-from Code")
        {
            field("Transfer Type"; Rec."Transfer Type")
            {
                Caption = 'Transfer Type';
                ToolTip = 'Transfer Type';
                ApplicationArea = All;
                ShowMandatory = true;
                Editable = (Rec.Status = Rec.Status::Open) and EnableTransferFields;
            }
        }

        moveafter("Transfer-from Code"; "Transfer-to Code", "In-Transit Code", "Shortcut Dimension 1 Code", "Shortcut Dimension 2 Code", "Posting Date", "Shipment Date", "Receipt Date", "Shipping Agent Code")

        addafter("Shipping Agent Code")
        {
            field("Shipping Comment"; Rec."Shipping Comment")
            {
                Caption = 'Shipping Comment';
                ToolTip = 'Shipping Comment';
                ApplicationArea = All;
                Importance = Standard;
                Editable = (Rec.Status = Rec.Status::Open) and EnableTransferFields;
            }
            field("Picked By"; Rec."Picked By")
            {
                Caption = 'Picked By';
                ToolTip = 'Picked By';
                ApplicationArea = All;
                Importance = Standard;
                ShowMandatory = true;
                Editable = (Rec.Status = Rec.Status::Open) and EnableTransferFields;
            }
            field("Audited By"; Rec."Audited By")
            {
                Caption = 'Audited By';
                ToolTip = 'Audited By';
                ApplicationArea = All;
                Importance = Standard;
                ShowMandatory = true;
                Editable = (Rec.Status = Rec.Status::Open) and EnableTransferFields;
            }
            field("Received By"; Rec."Received By")
            {
                Caption = 'Received By';
                ToolTip = 'Received By';
                ApplicationArea = All;
                Importance = Standard;
                // Editable = (Rec.Status = Rec.Status::Open) and EnableTransferFields;
            }
            // field("Put Away By"; Rec."Put Away By")
            // {
            //     Caption = 'Put Away By';
            //     ToolTip = 'Put Away By';
            //     ApplicationArea = All;
            //     Importance = Standard;
            //     Editable = (Rec.Status = Rec.Status::Open) and EnableTransferFields;
            // }
            field("BOL No."; Rec."BOL No.")
            {
                Caption = 'BOL No.';
                ToolTip = 'BOL No.';
                ApplicationArea = All;
                Editable = false;
                Importance = Standard;
            }
            field("Package Tracking No."; Rec."Package Tracking No.")
            {
                Caption = 'Package Tracking No.';
                ToolTip = 'Package Tracking No.';
                ApplicationArea = All;
                Editable = false;
                Importance = Standard;
            }
            // field("Booking No."; Rec."Booking No.")
            // {
            //     Caption = 'Booking No.';
            //     ToolTip = 'Booking No.';
            //     ApplicationArea = All;
            //     Importance = Standard;
            // }
            field("Container No."; Rec."TPS CMG Container No.")
            {
                Caption = 'Container No.';
                ToolTip = 'Container No.';
                ApplicationArea = All;
                // Editable = (Rec."Transfer Type" <> Rec."Transfer Type"::"Supplier Purchase");
            }
        }

        moveafter("Container No."; "Shipment Method Code", Status)

        addafter(Status)
        {
            field("Completely Shipped"; Rec."Completely Shipped")
            {
                Caption = 'Completely Shipped';
                ToolTip = 'Completely Shipped';
                ApplicationArea = All;
                Editable = false;
                Importance = Additional;
            }

            field("Last Shipment No."; Rec."Last Shipment No.")
            {
                Caption = 'Last Shipment No.';
                ToolTip = 'Last Shipment No.';
                ApplicationArea = All;
                Editable = false;
                Importance = Additional;
            }
            field("Completely Received"; Rec."Completely Received")
            {
                Caption = 'Completely Received';
                ToolTip = 'Completely Received';
                ApplicationArea = All;
                Editable = false;
                Importance = Additional;
            }
            field("Last Receipt No."; Rec."Last Receipt No.")
            {
                Caption = 'Last Receipt No.';
                ToolTip = 'Last Receipt No.';
                ApplicationArea = All;
                Editable = false;
                Importance = Additional;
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

        // addfirst(Shipment)
        // {
        //     field("Total Weight"; TotalWeight)
        //     {
        //         Caption = 'Total Weight';
        //         ToolTip = 'Total Weight';
        //         ApplicationArea = All;
        //         Editable = false;
        //         Importance = Standard;
        //     }
        //     field("To Ship Weight"; ToShipWeight)
        //     {
        //         Caption = 'To Ship Weight';
        //         ToolTip = 'To Ship Weight';
        //         ApplicationArea = All;
        //         Editable = false;
        //         Importance = Standard;
        //     }
        //     field("To Receive Weight"; ToReceiveWeight)
        //     {
        //         Caption = 'To Receive Weight';
        //         ToolTip = 'To Receive Weight';
        //         ApplicationArea = All;
        //         Editable = false;
        //         Importance = Standard;
        //     }
        // }

        modify("Assigned User ID")
        {
            Visible = false;
        }

        modify("Shortcut Dimension 1 Code")
        {
            ShowMandatory = true;
            Editable = (Rec.Status = Rec.Status::Open) and EnableTransferFields;
        }

        modify("Shortcut Dimension 2 Code")
        {
            ShowMandatory = true;
            Editable = (Rec.Status = Rec.Status::Open) and EnableTransferFields;
        }

        modify("Shipment Date")
        {
            ShowMandatory = true;
            Editable = (Rec.Status = Rec.Status::Open) and EnableTransferFields;
        }

        modify("Receipt Date")
        {
            ShowMandatory = true;
            // Editable = (Rec.Status = Rec.Status::Open) and EnableTransferFields;
            Editable = true;
        }
        modify("Direct Transfer")
        {
            Visible = false;
        }
        modify("Shipping Agent Code")
        {
            // ShowMandatory = true; //TLY-SD - 04/02/2026 - removed per KM
            Editable = true;
        }

        modify("Shipment Method Code")
        {
            Editable = false;
        }
    }

    actions
    {
        addlast(Category_Category6)
        {
            actionref(ChangeLog_Promoted; ChangeLog)
            {
            }
            actionref(PopulateQtyToReceive_Promoted; PopulateQtyToReceive)
            {
            }
            actionref(ViewAndFillJoinedSO_Promoted; ViewAndFillJoinedSO)
            {
            }
            actionref(ViewAndFillLinkedSOViaPO_Promoted; ViewAndFillLinkedSOViaPO)
            {
            }
            actionref(ViewAndFillLinkedSOViaTR_Promoted; ViewAndFillLinkedSOViaTR)
            {
            }
        }

        addlast(Documents)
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
            action(PopulateQtyToReceive)
            {
                ApplicationArea = Location;
                Caption = 'Populate Qty. to Receive';
                ToolTip = 'Populate Qty. to Receive';
                Image = ReceiveLoaner;
                trigger OnAction()
                var
                    TransferLine: Record "Transfer Line";
                    TRQuantity: Decimal;
                    TRQtyShipped: Decimal;
                    TRQtyInTransit: Decimal;
                    TRQtyToReceive: Decimal;
                begin
                    TransferLine.Reset();
                    TransferLine.SetRange("Document No.", Rec."No.");
                    TransferLine.SetFilter("Qty. in Transit", '<>0');
                    if TransferLine.Find('-') then begin
                        repeat
                            TRQuantity += TransferLine.Quantity;
                            TRQtyShipped += TransferLine."Quantity Shipped";
                            TransferLine.Validate(TransferLine."Qty. to Receive", TransferLine."Qty. in Transit");
                            TransferLine.Modify(true);
                            TRQtyInTransit += TransferLine."Qty. in Transit";
                            TRQtyToReceive += TransferLine."Qty. to Receive";
                        until TransferLine.Next() = 0;
                        Message('%1\Please review all numbers below match.\Quantity: %2\Qty. Shipped: %3\Qty. in Transit: %4\Qty. to Receive: %5', Rec."No.", TRQuantity, TRQtyShipped, TRQtyInTransit, TRQtyToReceive);
                    end else begin
                        Message('No lines have been shipped yet.');
                    end;
                end;
            }
            action(ViewAndFillJoinedSO)
            {
                ApplicationArea = Location;
                Caption = 'View and Fill Joined SO';
                ToolTip = 'View and Fill Joined SO';
                Image = Order;
                // Visible = (Rec."Transfer Type" = Rec."Transfer Type"::"Order Fullfillment") or (Rec."Transfer Type" = Rec."Transfer Type"::"Marketing");
                RunObject = Page TlyJoinedSOtoTO;
                RunPageLink = "Transfer Order No." = field("No."), Type = const(Item), "Outstanding Quantity" = filter(<> 0);
            }
            action(ViewAndFillLinkedSOViaPO)
            {
                ApplicationArea = Location;
                Caption = 'View and Fill Linked SO via PO#';
                ToolTip = 'View and Fill Linked SO via PO#';
                Image = OrderTracking;
                // Visible = (Rec."Transfer Type" = Rec."Transfer Type"::"Demand Planning") or (Rec."Transfer Type" = Rec."Transfer Type"::"Supplier Purchase");
                RunObject = Page TlyLinkedSOtoTO;
                //TLY-SD - 11/20/2026 - only order show for the inbound location, if on other order, deal with on exception report
                // RunPageLink = "Container No." = field("TPS CMG Container No."), "Outstanding Quantity" = filter(<> 0);
                RunPageLink = "Container No." = field("TPS CMG Container No."), "Outstanding Quantity" = filter(<> 0), "Location Code" = field("Transfer-to Code");
            }
            action(ViewAndFillLinkedSOViaTR)
            {
                ApplicationArea = Location;
                Caption = 'View and Fill Linked SO via TR#';
                ToolTip = 'View and Fill Linked SO via TR#';
                Image = OrderTracking;
                // Visible = (Rec."Transfer Type" = Rec."Transfer Type"::"Demand Planning") or (Rec."Transfer Type" = Rec."Transfer Type"::"Supplier Purchase");
                RunObject = Page TlyLinkedSOtoTO;
                //TLY-SD - 11/20/2026 - only order show for the inbound location, if on other order, deal with on exception report
                // RunPageLink = "Linked Transfer Order No." = field("No."), "Outstanding Quantity" = filter(<> 0);
                RunPageLink = "Linked Transfer Order No." = field("No."), "Outstanding Quantity" = filter(<> 0), "Location Code" = field("Transfer-to Code");
            }
        }

        addlast(Category_Category8)
        {
            actionref(PrintSummaryPick_Promoted; PrintSummaryPick)
            {
            }
            actionref(PrintTransferLabel_Promoted; PrintTransferLabel)
            {
            }
            // actionref(ReceivingReport; "Receiving Report")
            // {
            // }
        }

        addlast(processing)
        {
            action(PrintSummaryPick)
            {
                Caption = 'Print Summary Pick';
                Image = Print;
                ApplicationArea = Basic, Suite;
                trigger OnAction()
                var
                    TorlysDocPrint: Codeunit TlyDocumentPrint;
                begin
                    TorlysDocPrint.PrintSummaryPickSlipTransfer(Rec);
                end;
            }
            action(PrintTransferLabel)
            {
                Caption = 'Print Transfer Label';
                Image = Print;
                ApplicationArea = Basic, Suite;
                trigger OnAction()
                var
                    TorlysDocPrint: Codeunit TlyDocumentPrint;
                begin
                    TorlysDocPrint.PrintTransferLabel(Rec);
                end;
            }
            // action("Receiving Report")
            // {
            //     Caption = 'Print Receiving Report';
            //     Image = Print;
            //     ApplicationArea = Basic, Suite;
            //     trigger OnAction()
            //     var
            //         TorlysDocPrint: Codeunit TlyDocumentPrint;
            //     begin
            //         TorlysDocPrint.PrintReceivingTransfer(Rec);
            //     end;
            // }
        }

        modify("Create &Whse. Receipt")
        {
            Visible = false;
        }

        modify("Create Inventor&y Put-away/Pick")
        {
            Visible = false;
        }

        modify("Create Whse. S&hipment")
        {
            Visible = false;
        }

        modify("Get Bin Content")
        {
            Visible = false;
        }
    }

    trigger OnAfterGetRecord()
    var
        TransferLine: Record "Transfer Line";
    begin
        TotalWeight := 0;
        ToShipWeight := 0;
        ToReceiveWeight := 0;

        TransferLine.Reset();
        TransferLine.SetRange("Document No.", Rec."No.");
        TransferLine.SetFilter("Derived From Line No.", '0');
        if TransferLine.Find('-') then begin
            repeat
                TotalWeight := TotalWeight + (TransferLine."Net Weight" * TransferLine.Quantity);
                ToShipWeight := ToShipWeight + (TransferLine."Net Weight" * TransferLine."Qty. to Ship");
                ToReceiveWeight := ToReceiveWeight + (TransferLine."Net Weight" * TransferLine."Qty. to Receive");
            until TransferLine.Next() = 0;
        end;
    end;

    var
        LookupUserId: Codeunit TlyLookupUserID;
        TotalWeight: Decimal;
        ToShipWeight: Decimal;
        ToReceiveWeight: Decimal;
}