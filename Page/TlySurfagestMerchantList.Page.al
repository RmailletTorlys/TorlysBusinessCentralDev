page 55101 "Tly Surfagest Merchant List"
{
    Caption = 'Surfagest Merchants';
    PageType = List;
    SourceTable = "Tly Surfagest Merchant";
    ApplicationArea = All;
    UsageCategory = Lists;

    layout
    {
        area(Content)
        {
            repeater(Merchants)
            {
                field("Customer No."; Rec."Customer No.")
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies the Business Central customer this merchant orders as.';
                }
                field("Customer Name"; Rec."Customer Name")
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies the customer name.';
                }
                field(Description; Rec.Description)
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies a note about this key, such as the store or environment it is for.';
                }
                field(Active; Rec.Active)
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies whether this activation key is accepted by the Surfagest integration.';
                }
                field("Customer Blocked"; Rec."Customer Blocked")
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies whether the customer is blocked in Business Central.';
                    StyleExpr = BlockedStyle;
                }
                field("Key Generated At"; Rec."Key Generated At")
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies when the current activation key was generated. Blank means no key yet.';
                }
                field("Last Used At"; Rec."Last Used At")
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies when Surfagest last used this key.';
                }
                field("Key Hash"; Rec."Key Hash")
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies the SHA256 hash of the activation key. Used for troubleshooting only.';
                    Visible = false; // Hidden by default; can be shown with Personalize
                }
            }
        }
    }

    actions
    {
        area(Processing)
        {
            action(GenerateKey)
            {
                Caption = 'Generate Key';
                ToolTip = 'Create a new activation key for this merchant. The key is shown once and never stored.';
                Image = EncryptionKeys;

                trigger OnAction()
                var
                    PlainKey: Text;
                begin
                    CurrPage.SaveRecord(); // Make sure a new line is saved before generating

                    if Rec."Key Hash" <> '' then
                        if not Confirm(ReplaceKeyQst) then
                            exit;

                    PlainKey := Rec.GenerateKey();
                    CurrPage.Update(false);
                    Message(ShowKeyMsg, PlainKey);
                end;
            }
            action(Deactivate)
            {
                Caption = 'Deactivate';
                ToolTip = 'Stop accepting this activation key immediately.';
                Image = Cancel;

                trigger OnAction()
                begin
                    if not Confirm(DeactivateQst, false, Rec."Customer No.") then
                        exit;
                    Rec.Validate(Active, false);
                    Rec.Modify(true);
                end;
            }
        }
        area(Promoted)
        {
            group(Category_Process)
            {
                actionref(GenerateKey_Promoted; GenerateKey) { }
                actionref(Deactivate_Promoted; Deactivate) { }
            }
        }
    }

    trigger OnAfterGetRecord()
    begin
        Rec.CalcFields("Customer Name", "Customer Blocked");
        if Rec."Customer Blocked" <> Rec."Customer Blocked"::" " then
            BlockedStyle := 'Unfavorable'
        else
            BlockedStyle := 'Standard';
    end;

    var
        BlockedStyle: Text;
        ReplaceKeyQst: Label 'This merchant already has a key. Replacing it stops the old key immediately, and the merchant cannot connect until they enter the new one.\\To change keys without downtime, add a new line for the same customer instead, then deactivate this one.\\Replace the key anyway?';
        ShowKeyMsg: Label 'Copy this activation key and send it to the merchant securely. It will not be shown again.\\%1', Comment = '%1 = the activation key';
        DeactivateQst: Label 'Deactivate this activation key for customer %1? Surfagest calls with this key will be refused right away.', Comment = '%1 = customer number';
}
