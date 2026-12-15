page 50143 "Invoice Attachment API"
{
    PageType = API;
    APIPublisher = 'torlys';
    APIGroup = 'approvals';
    APIVersion = 'v1.0';
    EntityName = 'invoiceAttachment';
    EntitySetName = 'invoiceAttachments';
    SourceTable = "Document Attachment";
    SourceTableView = where("Table ID" = const(38));
    ODataKeyFields = SystemId;
    DelayedInsert = true;
    Editable = false;
    InsertAllowed = false;
    ModifyAllowed = false;
    DeleteAllowed = false;

    layout
    {
        area(Content)
        {
            repeater(Group)
            {
                field(id; Rec.SystemId) { }
                field(documentNo; Rec."No.") { }
                field(documentType; Rec."Document Type") { }
                field(fileName; FullFileName) { }
                field(fileContent; FileContent) { }
            }
        }
    }

    var
        FullFileName: Text;
        FileContent: Text;

    trigger OnAfterGetRecord()
    var
        TempBlob: Codeunit "Temp Blob";
        Base64: Codeunit "Base64 Convert";
        OutS: OutStream;
        InS: InStream;
    begin
        FullFileName := Rec."File Name";
        if Rec."File Extension" <> '' then
            FullFileName += '.' + Rec."File Extension";

        FileContent := '';
        if Rec."Document Reference ID".HasValue() then begin
            TempBlob.CreateOutStream(OutS);
            Rec."Document Reference ID".ExportStream(OutS);
            TempBlob.CreateInStream(InS);
            FileContent := Base64.ToBase64(InS);
        end;
    end;
}