page 50121 "TlySalesOrderNoteAPI"
{
    PageType = API;
    Caption = 'salesOrderNote';
    APIPublisher = 'torlys';
    APIGroup = 'sales';
    APIVersion = 'v1.0';
    EntityName = 'salesOrderNote';
    EntitySetName = 'salesOrderNotes';
    SourceTable = "Sales Header";
    SourceTableView = where("Document Type" = const(Order));
    ODataKeyFields = SystemId;
    DelayedInsert = true;
    InsertAllowed = false;
    DeleteAllowed = false;
    ModifyAllowed = true;
    Extensible = false;

    layout
    {
        area(Content)
        {
            repeater(Records)
            {
                field(id; Rec.SystemId)
                {
                    Caption = 'Id';
                    Editable = false;
                }
                field(number; Rec."No.")
                {
                    Caption = 'No.';
                    Editable = false;
                }
                field(note; NoteText)
                {
                    Caption = 'Note';

                    trigger OnValidate()
                    begin
                        AddNote(NoteText);
                    end;
                }
            }
        }
    }

    var
        NoteText: Text;

    local procedure AddNote(Txt: Text)
    var
        RecordLink: Record "Record Link";
        RecordLinkMgt: Codeunit "Record Link Management";
    begin
        if Txt = '' then
            exit;

        RecordLink.Init();
        RecordLink."Record ID" := Rec.RecordId;
        RecordLink.Type := RecordLink.Type::Note;
        RecordLink.Created := CurrentDateTime;
        RecordLink."User ID" := CopyStr(UserId(), 1, MaxStrLen(RecordLink."User ID"));
        RecordLink.Company := CopyStr(CompanyName(), 1, MaxStrLen(RecordLink.Company));
        RecordLink.Description := CopyStr(Txt, 1, MaxStrLen(RecordLink.Description));
        RecordLinkMgt.WriteNote(RecordLink, Txt);
        RecordLink.Insert(true);
    end;
}
