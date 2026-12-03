report 50088 "TlySteelAlumDerivativeSH"
{
    Caption = 'Steel and Aluminum Derivative Breakout (Sales Shipment)';
    UsageCategory = ReportsAndAnalysis;
    ApplicationArea = All;
    DefaultRenderingLayout = RDLCLayout;

    dataset
    {
        dataitem(SalesShipmentHeader; "Sales Shipment Header")
        {
            RequestFilterFields = "No.", "Sell-to Customer No.", "Posting Date";
            RequestFilterHeading = 'Sales Shipment';

            column(ShipmentNo; "No.") { }
            column(OrderNo; "Order No.") { }
            column(ExternalDocNo; "External Document No.") { }
            column(ReferenceNo; ReferenceNo) { }
            column(ShipToAddressText; ShipToAddressText) { }
            column(CurrencyCodeText; CurrencyCodeText) { }
            column(ReportTitle; ReportTitleLbl) { }
            column(RECaption; RECaptionLbl) { }
            column(ShippingToCaption; ShippingToCaptionLbl) { }
            column(ItemDescriptionCaption; ItemDescriptionCaptionLbl) { }
            column(HTSCodeCaption; HTSCodeCaptionLbl) { }
            column(CountryOfOriginCaption; CountryOfOriginCaptionLbl) { }

            dataitem(ItemLoop; Integer)
            {
                DataItemTableView = sorting(Number);

                column(ItemLoopNo; Number) { }
                column(ItemNo; TempItemShptLine."No.") { }
                column(ItemHeading; ItemHeading) { }
                column(HTSCodeText; HTSCodeText) { }
                column(CountryOfOriginText; CountryOfOriginText) { }
                column(ItemQuantity; TempItemShptLine.Quantity) { }
                column(ItemLineValue; ItemLineValue) { }

                dataitem(QuestionLoop; Integer)
                {
                    DataItemTableView = sorting(Number);

                    column(QuestionLoopNo; Number) { }
                    column(QuestionNo; TempQuestion.ID) { }
                    column(QuestionText; TempQuestion.Name) { }
                    column(AnswerText; TempQuestion.Value) { }

                    trigger OnPreDataItem()
                    begin
                        SetRange(Number, 1, TempQuestion.Count());
                    end;

                    trigger OnAfterGetRecord()
                    begin
                        if Number = 1 then
                            TempQuestion.FindSet()
                        else
                            TempQuestion.Next();
                    end;
                }

                trigger OnPreDataItem()
                begin
                    TempItemShptLine.Reset();
                    TempItemShptLine.SetCurrentKey("Document No.", "Line No.");
                    SetRange(Number, 1, TempItemShptLine.Count());
                end;

                trigger OnAfterGetRecord()
                begin
                    if Number = 1 then
                        TempItemShptLine.FindSet()
                    else
                        TempItemShptLine.Next();

                    BuildItemInfo(TempItemShptLine);
                    BuildQuestions(TempItemShptLine);
                end;
            }

            trigger OnPreDataItem()
            begin
                CompanyInfo.Get();
                GLSetup.Get();
            end;

            trigger OnAfterGetRecord()
            begin
                BuildItemBuffer(SalesShipmentHeader);
                if TempItemShptLine.IsEmpty() then
                    CurrReport.Skip();

                CurrencyCodeText := "Currency Code";
                if CurrencyCodeText = '' then
                    CurrencyCodeText := GLSetup."LCY Code";

                case ReferenceSource of
                    ReferenceSource::"Order No.":
                        ReferenceNo := "Order No.";
                    ReferenceSource::"External Document No.":
                        ReferenceNo := "External Document No.";
                    ReferenceSource::"Shipment No.":
                        ReferenceNo := "No.";
                end;
                if ReferenceNo = '' then
                    ReferenceNo := "No.";

                ShipToAddressText := BuildShipToAddress(SalesShipmentHeader);
            end;
        }
    }

    requestpage
    {
        SaveValues = true;

        layout
        {
            area(Content)
            {
                group(Options)
                {
                    Caption = 'Options';

                    field(ReferenceSourceField; ReferenceSource)
                    {
                        ApplicationArea = All;
                        Caption = 'RE: Reference';
                        ToolTip = 'Specifies which number prints on the RE: line.';
                    }
                    field(ShowItemsWithoutMetalField; ShowItemsWithoutMetal)
                    {
                        ApplicationArea = All;
                        Caption = 'Show Items Without Steel/Aluminum';
                        ToolTip = 'Specifies if items with no steel or aluminum attributes are also printed.';
                    }
                }
            }
        }
    }

    rendering
    {
        layout(RDLCLayout)
        {
            Type = RDLC;
            LayoutFile = './Layouts/TlySteelAlumDerivativeSH.rdlc';
            Caption = 'Steel and Aluminum Derivative Breakout (RDLC)';
        }
    }

    var
        CompanyInfo: Record "Company Information";
        GLSetup: Record "General Ledger Setup";
        TempItemShptLine: Record "Sales Shipment Line" temporary;
        TempQuestion: Record "Name/Value Buffer" temporary;
        LineValueByItem: Dictionary of [Code[20], Decimal];
        AttributeIdCache: Dictionary of [Text, Integer];
        ReferenceSource: Option "Order No.","External Document No.","Shipment No.";
        ShowItemsWithoutMetal: Boolean;
        ReferenceNo: Code[35];
        ShipToAddressText: Text;
        CurrencyCodeText: Code[10];
        ItemHeading: Text;
        HTSCodeText: Text;
        CountryOfOriginText: Text;
        ItemLineValue: Decimal;
        NextQuestionNo: Integer;

        ReportTitleLbl: Label 'Steel and Aluminum Derivative Breakout';
        RECaptionLbl: Label 'RE:';
        ShippingToCaptionLbl: Label 'SHIPPING TO:';
        ItemDescriptionCaptionLbl: Label 'Item Description:';
        HTSCodeCaptionLbl: Label 'HTS Code:';
        CountryOfOriginCaptionLbl: Label 'Country of Origin:';
        NotApplicableLbl: Label 'N/A';
        NoMetalContentLbl: Label 'No steel or aluminum content declared for this item.';
        PhoneLbl: Label '%1', Locked = true;

        QAlumNonValueLbl: Label 'Value of Non-Aluminum Content';
        QAlumValueLbl: Label 'Value of Aluminum Content';
        QAlumKgLbl: Label 'KGs of Aluminum Content';
        QAlumPrimaryMeltLbl: Label 'Primary Country of Melt:';
        QAlumSecondaryMeltLbl: Label 'Secondary Country of Melt (if applicable)';
        QAlumPourLbl: Label 'Country of Pour:';
        QSteelNonValueLbl: Label 'Value of Non-Steel Content';
        QSteelValueLbl: Label 'Value of Steel Content';
        QSteelKgLbl: Label 'KGs of Steel Content';
        QSteelMeltLbl: Label 'Country of Melt (Steel):';
        QSteelPourLbl: Label 'Country of Pour (Steel):';

        // Item Attribute names, make sure to have same names in BC Item Attributes.  These are used to retrieve the values for each item.
        // Values are per BASE unit of measure of the item.
        AttrAlumValuePctLbl: Label 'Aluminum Value %', Locked = true;
        AttrAlumValuePerUnitLbl: Label 'Aluminum Value per Unit', Locked = true;
        AttrAlumKgPerUnitLbl: Label 'Aluminum KG per Unit', Locked = true;
        AttrAlumPrimaryMeltLbl: Label 'Aluminum Primary Melt Country', Locked = true;
        AttrAlumSecondaryMeltLbl: Label 'Aluminum Secondary Melt Country', Locked = true;
        AttrAlumPourLbl: Label 'Aluminum Pour Country', Locked = true;
        AttrSteelValuePctLbl: Label 'Steel Value %', Locked = true;
        AttrSteelValuePerUnitLbl: Label 'Steel Value per Unit', Locked = true;
        AttrSteelKgPerUnitLbl: Label 'Steel KG per Unit', Locked = true;
        AttrSteelMeltLbl: Label 'Steel Melt Country', Locked = true;
        AttrSteelPourLbl: Label 'Steel Pour Country', Locked = true;

    local procedure BuildItemBuffer(ShptHeader: Record "Sales Shipment Header")
    var
        ShptLine: Record "Sales Shipment Line";
        LineValue: Decimal;
        ExistingValue: Decimal;
    begin
        TempItemShptLine.Reset();
        TempItemShptLine.DeleteAll();
        Clear(LineValueByItem);

        ShptLine.SetRange("Document No.", ShptHeader."No.");
        ShptLine.SetRange(Type, ShptLine.Type::Item);
        ShptLine.SetFilter(Quantity, '<>0');
        if not ShptLine.FindSet() then
            exit;

        repeat
            if ShowItemsWithoutMetal or HasMetalContent(ShptLine."No.") then begin
                LineValue := Round(ShptLine.Quantity * ShptLine."Unit Price" * (1 - ShptLine."Line Discount %" / 100), 0.01);

                // One block per item: merge lines for the same item number.
                TempItemShptLine.SetRange("No.", ShptLine."No.");
                if TempItemShptLine.FindFirst() then begin
                    TempItemShptLine.Quantity += ShptLine.Quantity;
                    TempItemShptLine."Quantity (Base)" += ShptLine."Quantity (Base)";
                    TempItemShptLine.Modify();
                end else begin
                    TempItemShptLine := ShptLine;
                    TempItemShptLine.Insert();
                end;
                TempItemShptLine.SetRange("No.");

                if LineValueByItem.Get(ShptLine."No.", ExistingValue) then
                    LineValueByItem.Set(ShptLine."No.", ExistingValue + LineValue)
                else
                    LineValueByItem.Add(ShptLine."No.", LineValue);
            end;
        until ShptLine.Next() = 0;
    end;

    local procedure BuildItemInfo(ShptLine: Record "Sales Shipment Line")
    var
        Item: Record Item;
        CountryRegion: Record "Country/Region";
    begin
        ItemHeading := ShptLine."No.";
        if ShptLine.Description <> '' then
            ItemHeading += ' – ' + ShptLine.Description;

        HTSCodeText := '';
        CountryOfOriginText := '';
        if Item.Get(ShptLine."No.") then begin
            HTSCodeText := Item."Tariff No.";
            CountryOfOriginText := Item."Country/Region of Origin Code";
            if CountryRegion.Get(Item."Country/Region of Origin Code") then
                CountryOfOriginText := CountryRegion.Name;
        end;

        if not LineValueByItem.Get(ShptLine."No.", ItemLineValue) then
            ItemLineValue := 0;
    end;

    local procedure BuildQuestions(ShptLine: Record "Sales Shipment Line")
    var
        AlumValue: Decimal;
        AlumKg: Decimal;
        SteelValue: Decimal;
        SteelKg: Decimal;
        HasAlum: Boolean;
        HasSteel: Boolean;
    begin
        TempQuestion.Reset();
        TempQuestion.DeleteAll();
        NextQuestionNo := 0;

        HasAlum := HasAluminum(ShptLine."No.");
        HasSteel := HasSteelContent(ShptLine."No.");

        if HasAlum then begin
            AlumValue := GetMetalValue(ShptLine, AttrAlumValuePerUnitLbl, AttrAlumValuePctLbl);
            AlumKg := Round(ShptLine."Quantity (Base)" * GetAttributeDecimal(ShptLine."No.", AttrAlumKgPerUnitLbl), 0.01);

            AddQuestion(QAlumNonValueLbl, FormatAmount(ItemLineValue - AlumValue));
            AddQuestion(QAlumValueLbl, FormatAmount(AlumValue));
            AddQuestion(QAlumKgLbl, FormatKg(AlumKg));
            AddQuestion(QAlumPrimaryMeltLbl, CountryOrNA(GetAttributeText(ShptLine."No.", AttrAlumPrimaryMeltLbl)));
            AddQuestion(QAlumSecondaryMeltLbl, CountryOrNA(GetAttributeText(ShptLine."No.", AttrAlumSecondaryMeltLbl)));
            AddQuestion(QAlumPourLbl, CountryOrNA(GetAttributeText(ShptLine."No.", AttrAlumPourLbl)));
        end;

        if HasSteel then begin
            SteelValue := GetMetalValue(ShptLine, AttrSteelValuePerUnitLbl, AttrSteelValuePctLbl);
            SteelKg := Round(ShptLine."Quantity (Base)" * GetAttributeDecimal(ShptLine."No.", AttrSteelKgPerUnitLbl), 0.01);

            AddQuestion(QSteelNonValueLbl, FormatAmount(ItemLineValue - SteelValue));
            AddQuestion(QSteelValueLbl, FormatAmount(SteelValue));
            AddQuestion(QSteelKgLbl, FormatKg(SteelKg));
            AddQuestion(QSteelMeltLbl, CountryOrNA(GetAttributeText(ShptLine."No.", AttrSteelMeltLbl)));
            AddQuestion(QSteelPourLbl, CountryOrNA(GetAttributeText(ShptLine."No.", AttrSteelPourLbl)));
        end;

        if not (HasAlum or HasSteel) then
            AddLine(0, NoMetalContentLbl, '');
    end;

    local procedure GetMetalValue(ShptLine: Record "Sales Shipment Line"; PerUnitAttr: Text; PctAttr: Text): Decimal
    var
        PerUnit: Decimal;
        Pct: Decimal;
    begin
        PerUnit := GetAttributeDecimal(ShptLine."No.", PerUnitAttr);
        if PerUnit <> 0 then
            exit(Round(ShptLine."Quantity (Base)" * PerUnit, 0.01));

        Pct := GetAttributeDecimal(ShptLine."No.", PctAttr);
        exit(Round(ItemLineValue * Pct / 100, 0.01));
    end;

    local procedure AddQuestion(QuestionText: Text; AnswerText: Text)
    begin
        NextQuestionNo += 1;
        AddLine(NextQuestionNo, QuestionText, AnswerText);
    end;

    local procedure AddLine(QuestionNo: Integer; QuestionText: Text; AnswerText: Text)
    begin
        TempQuestion.Init();
        TempQuestion.ID := QuestionNo;
        TempQuestion.Name := CopyStr(QuestionText, 1, MaxStrLen(TempQuestion.Name));
        TempQuestion.Value := CopyStr(AnswerText, 1, MaxStrLen(TempQuestion.Value));
        TempQuestion.Insert();
    end;

    local procedure HasMetalContent(ItemNo: Code[20]): Boolean
    begin
        exit(HasAluminum(ItemNo) or HasSteelContent(ItemNo));
    end;

    local procedure HasAluminum(ItemNo: Code[20]): Boolean
    begin
        exit(
            (GetAttributeDecimal(ItemNo, AttrAlumValuePctLbl) <> 0) or
            (GetAttributeDecimal(ItemNo, AttrAlumValuePerUnitLbl) <> 0) or
            (GetAttributeDecimal(ItemNo, AttrAlumKgPerUnitLbl) <> 0) or
            (GetAttributeText(ItemNo, AttrAlumPrimaryMeltLbl) <> ''));
    end;

    local procedure HasSteelContent(ItemNo: Code[20]): Boolean
    begin
        exit(
            (GetAttributeDecimal(ItemNo, AttrSteelValuePctLbl) <> 0) or
            (GetAttributeDecimal(ItemNo, AttrSteelValuePerUnitLbl) <> 0) or
            (GetAttributeDecimal(ItemNo, AttrSteelKgPerUnitLbl) <> 0) or
            (GetAttributeText(ItemNo, AttrSteelMeltLbl) <> ''));
    end;

    local procedure GetAttributeId(AttributeName: Text): Integer
    var
        ItemAttribute: Record "Item Attribute";
        AttrId: Integer;
    begin
        if AttributeIdCache.Get(AttributeName, AttrId) then
            exit(AttrId);

        ItemAttribute.SetRange(Name, CopyStr(AttributeName, 1, MaxStrLen(ItemAttribute.Name)));
        ItemAttribute.SetRange(Blocked, false);
        if ItemAttribute.FindFirst() then
            AttrId := ItemAttribute.ID
        else
            AttrId := 0;

        AttributeIdCache.Add(AttributeName, AttrId);
        exit(AttrId);
    end;

    local procedure GetAttributeValueRec(ItemNo: Code[20]; AttributeName: Text; var ItemAttributeValue: Record "Item Attribute Value"): Boolean
    var
        ItemAttributeValueMapping: Record "Item Attribute Value Mapping";
        AttrId: Integer;
    begin
        AttrId := GetAttributeId(AttributeName);
        if AttrId = 0 then
            exit(false);
        if not ItemAttributeValueMapping.Get(Database::Item, ItemNo, AttrId) then
            exit(false);
        exit(ItemAttributeValue.Get(AttrId, ItemAttributeValueMapping."Item Attribute Value ID"));
    end;

    local procedure GetAttributeText(ItemNo: Code[20]; AttributeName: Text): Text
    var
        ItemAttributeValue: Record "Item Attribute Value";
    begin
        if not GetAttributeValueRec(ItemNo, AttributeName, ItemAttributeValue) then
            exit('');
        exit(DelChr(ItemAttributeValue.Value, '<>', ' '));
    end;

    local procedure GetAttributeDecimal(ItemNo: Code[20]; AttributeName: Text): Decimal
    var
        ItemAttributeValue: Record "Item Attribute Value";
        Result: Decimal;
        ValueText: Text;
    begin
        if not GetAttributeValueRec(ItemNo, AttributeName, ItemAttributeValue) then
            exit(0);
        if ItemAttributeValue."Numeric Value" <> 0 then
            exit(ItemAttributeValue."Numeric Value");

        ValueText := DelChr(ItemAttributeValue.Value, '=', '% $KGkg');
        if Evaluate(Result, ValueText) then
            exit(Result);
        exit(0);
    end;

    local procedure CountryOrNA(CountryText: Text): Text
    begin
        if CountryText = '' then
            exit(NotApplicableLbl);
        exit(UpperCase(CountryText));
    end;

    local procedure FormatAmount(Amount: Decimal): Text
    begin
        exit('$' + Format(Amount, 0, '<Precision,2:2><Standard Format,0>') + ' ' + CurrencyCodeText);
    end;

    local procedure FormatKg(Kg: Decimal): Text
    begin
        exit(Format(Kg, 0, '<Precision,0:2><Standard Format,0>') + ' KG');
    end;

    local procedure BuildShipToAddress(ShptHeader: Record "Sales Shipment Header"): Text
    var
        FormatAddress: Codeunit "Format Address";
        ShipToAddr: array[8] of Text[100];
        AddressText: Text;
        CRLF: Text[2];
        i: Integer;
    begin
        CRLF[1] := 13;
        CRLF[2] := 10;

        FormatAddress.SalesShptShipTo(ShipToAddr, ShptHeader);
        for i := 1 to ArrayLen(ShipToAddr) do
            if ShipToAddr[i] <> '' then begin
                if AddressText <> '' then
                    AddressText += CRLF;
                AddressText += ShipToAddr[i];
            end;

        if ShptHeader."Ship-to Phone No." <> '' then
            AddressText += CRLF + StrSubstNo(PhoneLbl, ShptHeader."Ship-to Phone No.");

        exit(AddressText);
    end;
}
