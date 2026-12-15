page 50144 "Purch. Comment API"
{
    PageType = API;
    APIPublisher = 'torlys';
    APIGroup = 'approvals';
    APIVersion = 'v1.0';
    EntityName = 'purchaseComment';
    EntitySetName = 'purchaseComments';
    SourceTable = "Purch. Comment Line";
    ODataKeyFields = SystemId;
    DelayedInsert = true;
    ModifyAllowed = false;
    DeleteAllowed = false;

    layout
    {
        area(Content)
        {
            repeater(Group)
            {
                field(id; Rec.SystemId) { Editable = false; }
                field(documentType; Rec."Document Type") { }
                field(documentNo; Rec."No.") { }
                field(lineNo; Rec."Line No.") { Editable = false; }
                field(commentDate; Rec.Date) { }
                field(comment; Rec.Comment) { }
            }
        }
    }

    trigger OnInsertRecord(BelowxRec: Boolean): Boolean
    var
        PurchCommentLine: Record "Purch. Comment Line";
    begin
        PurchCommentLine.SetRange("Document Type", Rec."Document Type");
        PurchCommentLine.SetRange("No.", Rec."No.");
        PurchCommentLine.SetRange("Document Line No.", 0);
        if PurchCommentLine.FindLast() then
            Rec."Line No." := PurchCommentLine."Line No." + 10000
        else
            Rec."Line No." := 10000;
        if Rec.Date = 0D then
            Rec.Date := Today();
    end;
}