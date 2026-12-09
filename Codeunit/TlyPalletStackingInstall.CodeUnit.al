codeunit 50142 "TlyPalletStackingInstall"
{
    Subtype = Install;

    trigger OnInstallAppPerCompany()
    var
        PalletStackingMgt: Codeunit "TlyPalletStackingMgt";
    begin
        PalletStackingMgt.EnsureAttribute();
    end;
}

codeunit 50143 "TlyPalletStackingMgt"
{
    var
        AttributeNameTxt: Label 'Pallet Stacking Information', Locked = true;
        UnitOfMeasureTxt: Label 'pallets', Locked = true;

    procedure EnsureAttribute(): Integer
    var
        ItemAttribute: Record "Item Attribute";
    begin
        ItemAttribute.SetRange(Name, AttributeNameTxt);
        if ItemAttribute.FindFirst() then
            exit(ItemAttribute.ID);

        ItemAttribute.Init();
        ItemAttribute.Validate(Name, AttributeNameTxt);
        ItemAttribute.Validate(Type, ItemAttribute.Type::Decimal);
        ItemAttribute.Validate("Unit of Measure", UnitOfMeasureTxt);
        ItemAttribute.Insert(true);
        exit(ItemAttribute.ID);
    end;

    procedure SetSafetyHeight(ItemNo: Code[20]; SafetyHeight: Decimal)
    var
        ItemAttributeValue: Record "Item Attribute Value";
        ItemAttributeValueMapping: Record "Item Attribute Value Mapping";
        AttributeId: Integer;
    begin
        AttributeId := EnsureAttribute();

        ItemAttributeValue.SetRange("Attribute ID", AttributeId);
        ItemAttributeValue.SetRange("Numeric Value", SafetyHeight);
        if not ItemAttributeValue.FindFirst() then begin
            ItemAttributeValue.Init();
            ItemAttributeValue."Attribute ID" := AttributeId;
            ItemAttributeValue.Validate(Value, Format(SafetyHeight));
            ItemAttributeValue.Insert(true);
        end;

        if ItemAttributeValueMapping.Get(Database::Item, ItemNo, AttributeId) then begin
            ItemAttributeValueMapping."Item Attribute Value ID" := ItemAttributeValue.ID;
            ItemAttributeValueMapping.Modify(true);
        end else begin
            ItemAttributeValueMapping.Init();
            ItemAttributeValueMapping."Table ID" := Database::Item;
            ItemAttributeValueMapping."No." := ItemNo;
            ItemAttributeValueMapping."Item Attribute ID" := AttributeId;
            ItemAttributeValueMapping."Item Attribute Value ID" := ItemAttributeValue.ID;
            ItemAttributeValueMapping.Insert(true);
        end;
    end;

    procedure GetSafetyHeight(ItemNo: Code[20]): Decimal
    var
        ItemAttribute: Record "Item Attribute";
        ItemAttributeValue: Record "Item Attribute Value";
        ItemAttributeValueMapping: Record "Item Attribute Value Mapping";
    begin
        ItemAttribute.SetRange(Name, AttributeNameTxt);
        if not ItemAttribute.FindFirst() then
            exit(0);

        if not ItemAttributeValueMapping.Get(Database::Item, ItemNo, ItemAttribute.ID) then
            exit(0);

        if not ItemAttributeValue.Get(ItemAttribute.ID, ItemAttributeValueMapping."Item Attribute Value ID") then
            exit(0);

        exit(ItemAttributeValue."Numeric Value");
    end;
}
