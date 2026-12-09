table 50148 "Flow Approver Log"
{
    Caption = 'Flow Approver Log';
    DataClassification = CustomerContent;

    fields
    {
        field(1; "Entry No."; Integer) { AutoIncrement = true; }
        field(2; "Workflow Step Instance ID"; Guid) { }
        field(3; "Approver Name"; Text[100]) { }
        field(4; "Approver Email"; Text[250]) { }
        field(5; Response; Text[30]) { }
        field(6; "Responded At"; DateTime) { }
    }

    keys
    {
        key(PK; "Entry No.") { Clustered = true; }
        key(StepInstance; "Workflow Step Instance ID") { }
    }
}