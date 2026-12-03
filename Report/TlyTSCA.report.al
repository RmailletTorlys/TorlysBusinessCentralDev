report 50090 "TlyTSCASH"
{
    Caption = 'TSCA Certification (Sales Shipment)';
    UsageCategory = ReportsAndAnalysis;
    ApplicationArea = All;
    DefaultRenderingLayout = TSCA_RDLC;

    dataset
    {
        dataitem(SalesShipmentHeader; "Sales Shipment Header")
        {
            DataItemTableView = sorting("No.");
            RequestFilterFields = "No.", "Sell-to Customer No.", "Posting Date";

            column(ShipmentNo; "No.") { }
            column(CertDateText; CertDateText) { }
            column(ReferenceNo; ReferenceNo) { }
            column(PositiveMark; PositiveMark) { }
            column(NegativeMark; NegativeMark) { }
            column(CompanyNameTxt; CompanyNameTxt) { }
            column(CompanyAddressTxt; CompanyAddressTxt) { }
            column(CertifierName; CertifierName) { }
            column(CertifierTitle; CertifierTitle) { }
            column(CertifierPhone; CertifierPhone) { }
            column(CertifierEmail; CertifierEmail) { }

            dataitem(ProductSlot; Integer)
            {
                DataItemTableView = sorting(Number);

                column(SlotNo; Number) { }
                column(ProductDesc; ProductDesc) { }

                trigger OnPreDataItem()
                var
                    SlotCount: Integer;
                begin
                    SlotCount := ProductList.Count();
                    if SlotCount < MinProductRows() then
                        SlotCount := MinProductRows();
                    SetRange(Number, 1, SlotCount);
                end;

                trigger OnAfterGetRecord()
                begin
                    ProductDesc := '';
                    if Number <= ProductList.Count() then
                        ProductDesc := ProductList.Get(Number);
                end;
            }

            trigger OnAfterGetRecord()
            var
                CertDateToUse: Date;
            begin
                BuildProductList();
                if ProductList.Count() = 0 then
                    CurrReport.Skip();

                // Date
                CertDateToUse := CertDate;
                if CertDateToUse = 0D then
                    CertDateToUse := "Shipment Date";
                if CertDateToUse = 0D then
                    CertDateToUse := "Posting Date";
                CertDateText := UpperCase(Format(CertDateToUse, 0, '<Month Text> <Day>, <Year4>'));

                // reference number
                case RefSource of
                    RefSource::"Order No.":
                        ReferenceNo := "Order No.";
                    RefSource::"Shipment No.":
                        ReferenceNo := "No.";
                    RefSource::"External Document No.":
                        ReferenceNo := "External Document No.";
                end;
                if ReferenceNo = '' then
                    ReferenceNo := "No.";

                // Positive and Negative checkbox
                PositiveMark := '';
                NegativeMark := '';
                case CertMode of
                    CertMode::Positive:
                        PositiveMark := 'X';
                    CertMode::Negative:
                        NegativeMark := 'X';
                    CertMode::"Automatic (Item Attribute)":
                        if AnyTSCAItem then
                            PositiveMark := 'X'
                        else
                            NegativeMark := 'X';
                end;

                // On a Positive certificate list only the items flagged TSCA = Yes
                if (PositiveMark = 'X') and OnlyTSCAItemsOnPositive and (TSCAProductList.Count() > 0) then
                    ProductList := TSCAProductList.GetRange(1, TSCAProductList.Count());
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
                group(CertificationGrp)
                {
                    Caption = 'Certification';
                    field(CertModeFld; CertMode)
                    {
                        ApplicationArea = All;
                        Caption = 'Certification Type';
                        ToolTip = 'Positive = composite wood / TSCA compliant. Negative = not subject to TSCA. Automatic = Positive if any shipped item has Item Attribute TSCA = Yes, otherwise Negative.';
                    }
                    field(CertDateFld; CertDate)
                    {
                        ApplicationArea = All;
                        Caption = 'Certification Date';
                        ToolTip = 'Leave blank to use the Shipment Date of each shipment.';
                    }
                    field(RefSourceFld; RefSource)
                    {
                        ApplicationArea = All;
                        Caption = 'Reference Number From';
                        ToolTip = 'Which shipment field prints as the Waybill or reference number.';
                    }
                    field(OnlyTSCAItemsFld; OnlyTSCAItemsOnPositive)
                    {
                        ApplicationArea = All;
                        Caption = 'Positive: List Only TSCA Items';
                        ToolTip = 'On a Positive certificate, list only items whose TSCA item attribute is Yes.';
                    }
                    field(ShowTSCACheckFld; ShowTSCACheck)
                    {
                        ApplicationArea = All;
                        Caption = 'Show TSCA Attribute Check (testing)';
                        ToolTip = 'Prints the item no. and the TSCA attribute value next to each product. Testing only.';
                    }
                    field(IncludeDesc2Fld; IncludeDesc2)
                    {
                        ApplicationArea = All;
                        Caption = 'Include Description 2';
                    }
                }
                group(CertifierGrp)
                {
                    Caption = 'Certifier';
                    field(CertifierNameFld; CertifierName)
                    {
                        ApplicationArea = All;
                        Caption = 'Certifier Name';
                    }
                    field(CertifierTitleFld; CertifierTitle)
                    {
                        ApplicationArea = All;
                        Caption = 'Certifier Title';
                    }
                    field(CertifierPhoneFld; CertifierPhone)
                    {
                        ApplicationArea = All;
                        Caption = 'Certifier Phone No.';
                    }
                    field(CertifierEmailFld; CertifierEmail)
                    {
                        ApplicationArea = All;
                        Caption = 'Certifier Email';
                    }
                }
            }
        }

        trigger OnOpenPage()
        var
            User: Record User;
        begin
            if CompanyInfo.Get() then;
            if CertifierName = '' then begin
                User.SetRange("User Name", UserId());
                if User.FindFirst() then
                    CertifierName := CopyStr(UpperCase(User."Full Name"), 1, MaxStrLen(CertifierName));
            end;
            if CertifierPhone = '' then
                CertifierPhone := CompanyInfo."Phone No.";
            if CertifierEmail = '' then
                CertifierEmail := CompanyInfo."E-Mail";
        end;
    }

    rendering
    {
        layout(TSCA_RDLC)
        {
            Type = RDLC;
            LayoutFile = './src/Report/Layouts/TlyTSCASH.rdlc';
            Caption = 'TSCA Certification (RDLC)';
        }
    }

    trigger OnPreReport()
    begin
        CompanyInfo.Get();
        CompanyNameTxt := UpperCase(CompanyInfo.Name);
        CompanyAddressTxt := UpperCase(BuildCompanyAddress());
    end;

    var
        CompanyInfo: Record "Company Information";
        ProductList: List of [Text];
        TSCAProductList: List of [Text];
        OnlyTSCAItemsOnPositive: Boolean;
        ShowTSCACheck: Boolean;
        AnyTSCAItem: Boolean;
        CertMode: Option Positive,Negative,"Automatic (Item Attribute)";
        RefSource: Option "Order No.","Shipment No.","External Document No.";
        CertDate: Date;
        IncludeDesc2: Boolean;
        CertDateText: Text[50];
        ReferenceNo: Code[35];
        PositiveMark: Text[1];
        NegativeMark: Text[1];
        CompanyNameTxt: Text[100];
        CompanyAddressTxt: Text[250];
        CertifierName: Text[100];
        CertifierTitle: Text[100];
        CertifierPhone: Text[30];
        CertifierEmail: Text[80];
        ProductDesc: Text[250];
        TSCAAttributeNameTxt: Label 'TSCA', Locked = true;

    local procedure MinProductRows(): Integer
    begin
        exit(10);
    end;

    local procedure BuildProductList()
    var
        SalesShptLine: Record "Sales Shipment Line";
        Desc: Text;
        IsTSCA: Boolean;
    begin
        Clear(ProductList);
        Clear(TSCAProductList);
        AnyTSCAItem := false;

        SalesShptLine.SetRange("Document No.", SalesShipmentHeader."No.");
        SalesShptLine.SetRange(Type, SalesShptLine.Type::Item);
        SalesShptLine.SetFilter(Quantity, '<>0');
        if SalesShptLine.FindSet() then
            repeat
                IsTSCA := ItemIsTSCA(SalesShptLine."No.");
                if IsTSCA then
                    AnyTSCAItem := true;

                Desc := SalesShptLine.Description;
                if IncludeDesc2 and (SalesShptLine."Description 2" <> '') then
                    Desc := Desc + ' ' + SalesShptLine."Description 2";
                Desc := DelChr(Desc, '<>', ' ');
                if ShowTSCACheck then
                    Desc := Desc + StrSubstNo('   [Item %1 | TSCA attribute: %2]', SalesShptLine."No.", GetTSCAValueText(SalesShptLine."No."));

                if (Desc <> '') and not ProductList.Contains(Desc) then
                    ProductList.Add(Desc);
                if IsTSCA and (Desc <> '') and not TSCAProductList.Contains(Desc) then
                    TSCAProductList.Add(Desc);
            until SalesShptLine.Next() = 0;
    end;

    local procedure ItemIsTSCA(ItemNo: Code[20]): Boolean
    begin
        exit(UpperCase(DelChr(GetTSCAValueText(ItemNo), '<>', ' ')) in ['YES', 'Y', 'TRUE', '1', 'POSITIVE']);
    end;

    local procedure GetTSCAValueText(ItemNo: Code[20]): Text
    var
        ItemAttribute: Record "Item Attribute";
        ItemAttrValueMapping: Record "Item Attribute Value Mapping";
        ItemAttrValue: Record "Item Attribute Value";
    begin
        ItemAttribute.SetRange(Name, TSCAAttributeNameTxt);
        if not ItemAttribute.FindFirst() then
            exit('<attribute ' + TSCAAttributeNameTxt + ' not found>');

        ItemAttrValueMapping.SetRange("Table ID", Database::Item);
        ItemAttrValueMapping.SetRange("No.", ItemNo);
        ItemAttrValueMapping.SetRange("Item Attribute ID", ItemAttribute.ID);
        if not ItemAttrValueMapping.FindFirst() then
            exit('<not set on item>');

        if not ItemAttrValue.Get(ItemAttribute.ID, ItemAttrValueMapping."Item Attribute Value ID") then
            exit('<value not found>');

        exit(ItemAttrValue.Value);
    end;

    local procedure BuildCompanyAddress(): Text
    var
        Addr: Text;
    begin
        Addr := CompanyInfo.Address;
        if CompanyInfo."Address 2" <> '' then
            Addr += ', ' + CompanyInfo."Address 2";
        if CompanyInfo.City <> '' then
            Addr += ', ' + CompanyInfo.City;
        if CompanyInfo.County <> '' then
            Addr += ', ' + CompanyInfo.County;
        if CompanyInfo."Post Code" <> '' then
            Addr += ' ' + CompanyInfo."Post Code";
        exit(Addr);
    end;
}
