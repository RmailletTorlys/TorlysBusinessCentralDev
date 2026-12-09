tableextension 50045 "Wf Webhook Entry Approver" extends "Workflow Webhook Entry"
{
    fields
    {
        field(50149; "Approver Name"; Text[100])
        {
            Caption = 'Approver Name';
            FieldClass = FlowField;
            CalcFormula = lookup("Flow Approver Log"."Approver Name"
                where("Workflow Step Instance ID" = field("Workflow Step Instance ID")));
            Editable = false;
        }
        field(50150; "Approver Email"; Text[250])
        {
            Caption = 'Approver Email';
            FieldClass = FlowField;
            CalcFormula = lookup("Flow Approver Log"."Approver Email"
                where("Workflow Step Instance ID" = field("Workflow Step Instance ID")));
            Editable = false;
        }
    }
}