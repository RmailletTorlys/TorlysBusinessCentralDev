pageextension 50085 "Flow Entries Approver" extends "Workflow Webhook Entries"
{
    layout
    {
        addafter(Response)
        {
            field("Approver Name"; Rec."Approver Name") { ApplicationArea = All; }
            field("Approver Email"; Rec."Approver Email") { ApplicationArea = All; }
        }
    }
}