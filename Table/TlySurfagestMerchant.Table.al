table 55101 "Tly Surfagest Merchant"
{
    Caption = 'Surfagest Merchant';
    DataClassification = CustomerContent;
    LookupPageId = "Tly Surfagest Merchant List";
    DrillDownPageId = "Tly Surfagest Merchant List";

    fields
    {
        field(1; "Entry No."; Integer)
        {
            Caption = 'Entry No.';
            AutoIncrement = true;
            DataClassification = SystemMetadata;
            Editable = false;
        }
        field(2; "Customer No."; Code[20])
        {
            Caption = 'Customer No.';
            TableRelation = Customer."No.";
            NotBlank = true;

            trigger OnValidate()
            begin
                // Once a key exists, don't let it be moved to another customer.
                if ("Key Hash" <> '') and ("Customer No." <> xRec."Customer No.") then
                    Error(CannotChangeCustomerErr);
                CalcFields("Customer Name", "Customer Blocked");
            end;
        }
        field(3; "Customer Name"; Text[100])
        {
            Caption = 'Customer Name';
            FieldClass = FlowField;
            CalcFormula = lookup(Customer.Name where("No." = field("Customer No.")));
            Editable = false;
        }
        field(4; "Customer Blocked"; Enum "Customer Blocked")
        {
            Caption = 'Customer Blocked';
            FieldClass = FlowField;
            CalcFormula = lookup(Customer.Blocked where("No." = field("Customer No.")));
            Editable = false;
        }
        field(5; Description; Text[100])
        {
            Caption = 'Description';
            // e.g. "Main store - Surfagest production"
        }
        field(6; "Key Hash"; Text[64])
        {
            Caption = 'Key Hash';
            Editable = false;
            // SHA256 of the activation key, lowercase hex. The plain key is never stored.
        }
        field(7; Active; Boolean)
        {
            Caption = 'Active';
            InitValue = true;
        }
        field(8; "Key Generated At"; DateTime)
        {
            Caption = 'Key Generated At';
            Editable = false;
        }
        field(9; "Last Used At"; DateTime)
        {
            Caption = 'Last Used At';
            Editable = false;
            // Updated in batches by n8n, not on every API call.
        }
    }

    keys
    {
        key(PK; "Entry No.")
        {
            Clustered = true;
        }
        key(KeyHash; "Key Hash")
        {
            // Speeds up the n8n lookup: filter keyHash eq '...'
        }
        key(Customer; "Customer No.")
        {
        }
    }

    trigger OnDelete()
    begin
        // Keep an audit trail: deactivate first, delete only if really needed.
        if Active and ("Key Hash" <> '') then
            Error(DeactivateBeforeDeleteErr);
    end;

    /// <summary>
    /// Creates a new random activation key, stores only its SHA256 hash,
    /// and returns the plain key so it can be shown to the user once.
    /// </summary>
    procedure GenerateKey(): Text
    var
        CryptographyManagement: Codeunit "Cryptography Management";
        HashAlgorithmType: Option MD5,SHA1,SHA256,SHA384,SHA512;
        PlainKey: Text;
    begin
        TestField("Customer No.");

        // Two GUIDs, braces and dashes removed = 64 random hex characters.
        PlainKey := LowerCase(DelChr(Format(CreateGuid()) + Format(CreateGuid()), '=', '{}-'));

        // Lowercase so it matches n8n's hex output exactly.
        "Key Hash" := LowerCase(CryptographyManagement.GenerateHash(PlainKey, HashAlgorithmType::SHA256));
        "Key Generated At" := CurrentDateTime();
        Active := true;
        Modify(true);

        exit(PlainKey);
    end;

    var
        CannotChangeCustomerErr: Label 'This entry already has an activation key. Create a new entry for the other customer instead.';
        DeactivateBeforeDeleteErr: Label 'Deactivate this activation key before deleting the entry.';
}
