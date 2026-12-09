page 50140 "Purchaser API"
{
    PageType = API;
    APIPublisher = 'torlys';
    APIGroup = 'approvals';
    APIVersion = 'v1.0';
    EntityName = 'purchaser';
    EntitySetName = 'purchasers';
    SourceTable = "Salesperson/Purchaser";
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
                field(code; Rec.Code) { }
                field(name; Rec.Name) { }
                field(email; Rec."E-Mail") { }
            }
        }
    }
}