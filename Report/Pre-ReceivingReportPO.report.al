report 50025 "Receiving Report PO"
{
    DefaultLayout = RDLC;
    RDLCLayout = './Local/Sales/History/ReceivingReportPO.rdlc';
    Caption = 'Receiving Report PO';
    UsageCategory = ReportsAndAnalysis;
    ApplicationArea = All;

    dataset
    {
        dataitem("Purchase Line"; "Purchase Line")
        {
            DataItemTableView = sorting("Container No.") where("Document Type" = filter(Order), Type = Filter(Item | "G/L Account"));
            RequestFilterFields = "Document No.", "Expected Receipt Date", "Container No.";
            dataitem("TPS CMG Container Header"; "TPS CMG Container Header")
            {
                DataItemLink = "No." = field("Container No.");
                DataItemLinkReference = "Purchase Line";

                column(Appointment_At; "Appointment At")
                {

                }
            }
            column(Booking_No_; "Container No.")
            {

            }
            column(Buy_from_Vendor_Name; "Buy-from Vendor Name")
            {

            }
            column(PalletQty; PalletQty)
            {

            }
            column(ItemNumber; ItemNumber)
            {

            }
            column(BinLocation; BinLocation)
            {

            }
            column(QtyCase; QtyCase)
            {

            }
            column(QtyBase; QtyBase)
            {

            }
            column(itemno; itemno)
            {

            }
            column(QCInspection; QCInspection)
            {

            }
            column(QtyPallet; QtyPallet)
            {

            }
            column(Description; Description)
            {

            }
            column(Document_No_; "Document No.")
            {

            }
            column(Confirmation_No_; "Confirmation No.")
            {

            }
            column(Notes; Notes)
            {

            }
            column(CommentLabel; CommentLabel)
            {

            }
            column(Grouped; Grouped)
            {

            }

            dataitem(Pageloop; Integer)
            {
                DataItemTableView = sorting(Number) where(Number = const(1));
                DataItemLinkReference = "Purchase Line";

                trigger OnAfterGetRecord()
                begin
                    If "Purchase Line".Type = "Purchase Line".Type::Item then
                        ItemNumber := "Purchase Line"."No.";
                    Quantity := "Purchase Line".Quantity;
                end;
            }

            trigger OnAfterGetRecord()
            begin
                If HideQuantities then begin
                    QtyCase := 0;
                    QtyPallet := 0;
                    QtyBase := 0;
                end else begin
                    QtyCase := "Purchase Line"."Quantity Case";
                    QtyPallet := "Purchase Line"."Quantity Pallet";
                    QtyBase := "Purchase Line"."Quantity (Base)";

                    if "Purchase Line".Type = "Purchase Line".Type::Item then
                        if Item.Get("Purchase Line"."No.") then
                            if Item."Base Unit of Measure" = 'ROLL' then
                                if ItemUoM.Get(Item."No.", 'PALLET') then begin
                                    QtyPerPallet := ItemUoM."Qty. per Unit of Measure";
                                    if QtyPerPallet > 0 then begin
                                        QtyCase := 0;
                                        QtyPallet := Round("Purchase Line"."Quantity (Base)" / QtyPerPallet, 1, '<');
                                        QtyBase := "Purchase Line"."Quantity (Base)";
                                    end;
                                end;
                end;
                itemno := "Purchase Line"."No.";
                //     If (QtyCase = 0) and (QtyPallet = 0) then
                //         QtyBase := Quantity;
                // end;
                itemno := "Purchase Line"."No.";

                Item.Get("Purchase Line"."No.");
                QCInspection := Item."QC Inspection Required";

                BinLocation := '';
                BinContent.Reset();
                BinContent.SetRange("Location Code", "Location Code");
                BinContent.SetRange("Item No.", "No.");
                if (BinContent.Find('-')) then begin
                    repeat
                        If StrPos(BinLocation, BinContent."Bin Code") = 0 then begin
                            BinLocation := BinLocation + ' ' + BinContent."Bin Code";
                        end;
                    until BinContent.Next = 0;
                end;

                if "Buy-from Vendor No." = 'A197' then
                    CommentLabel := 'Comment(s) / Off Cuts'
                else
                    CommentLabel := 'Comment(s)';
            end;
        }
    }

    requestpage
    {
        SaveValues = true;

        layout
        {
            area(Content)
            {
                group(Options)
                {
                    Caption = 'Options';

                    field(Grouped; Grouped)
                    {
                        ApplicationArea = Basic, Suite;
                    }
                    field(HideQuantities; HideQuantities)
                    {
                        ApplicationArea = Basic, Suite;
                    }
                }
            }
        }
    }

    trigger OnInitReport()
    begin
        Grouped := True;
    end;

    var
        Vendor: Record Vendor;
        BinContent: Record "Bin Content";
        Item: Record Item;
        QCInspection: Boolean;
        HideQuantities: Boolean;
        ItemNumber: Code[20];
        CartageCompany: Code[20];
        BinLocation: Code[200];
        itemno: code[20];
        AppointDate: Date;
        AppointTime: Time;
        AppointAt: DateTime;
        Quantity: Decimal;
        QtyCase: Decimal;
        QtyPallet: Decimal;
        QtyBase: Decimal;
        PalletQty: Integer;
        CommentLabel: Text;
        Grouped: Boolean;
        ItemUoM: Record "Item Unit of Measure";
        QtyPerPallet: Decimal;
}