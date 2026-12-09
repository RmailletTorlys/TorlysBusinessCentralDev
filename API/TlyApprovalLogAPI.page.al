page 50145 "Approver Log API"
{
    PageType = API;
    APIPublisher = 'torlys';
    APIGroup = 'approvals';
    APIVersion = 'v1.0';
    EntityName = 'approverLog';
    EntitySetName = 'approverLogs';
    SourceTable = "Flow Approver Log";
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
                field(workflowStepInstanceId; Rec."Workflow Step Instance ID") { }
                field(approverName; Rec."Approver Name") { }
                field(approverEmail; Rec."Approver Email") { }
                field(response; Rec.Response) { }
                field(respondedAt; Rec."Responded At") { }
            }
        }
    }
}