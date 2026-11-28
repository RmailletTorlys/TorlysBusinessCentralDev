page 50562 TlyItemStatsSubform
{
    Caption = 'Sales Stats';
    PageType = ListPart;
    SourceTable = Location;
    SourceTableView = sorting("Sort Order") where("Code" = filter('TOR|CAL|TMT'));
    ApplicationArea = Basic, Suite;
    UsageCategory = Administration;
    Editable = false;
    DeleteAllowed = false;
    ModifyAllowed = false;
    InsertAllowed = false;

    layout
    {
        area(Content)
        {
            repeater(GroupName)
            {
                field("Code"; Rec."Code")
                {
                    ApplicationArea = All;
                    Caption = 'Code';
                    ToolTip = 'Code';
                    Editable = false;
                }

                field("Qty. on Hand"; Item."Inventory")
                {
                    ApplicationArea = All;
                    Caption = 'Qty. on Hand';
                    ToolTip = 'Qty. on Hand';
                    Editable = false;
                    trigger OnDrillDown()
                    var
                        ItemLedgerEntry: Record "Item Ledger Entry";
                    begin
                        ItemLedgerEntry.Reset;
                        ItemLedgerEntry.SetRange("Item No.", Item."No.");
                        ItemLedgerEntry.SetFilter("Location Code", Item.GetFilter("Location Filter"));
                        ItemLedgerEntry.SetFilter(Open, 'Yes');
                        Page.Run(0, ItemLedgerEntry);
                    end;
                }

                field("Sales (Previous 13W)"; GetSalesPrev13W())
                {
                    ApplicationArea = All;
                    Caption = 'Sales (Previous 13W)';
                    ToolTip = 'Sales (Previous 13W)';
                    Editable = false;
                    trigger OnDrillDown()
                    var
                        ItemLedgerEntry: Record "Item Ledger Entry";
                    begin
                        ItemLedgerEntry.Reset;
                        ItemLedgerEntry.SetFilter("Entry Type", 'Sale');
                        ItemLedgerEntry.SetRange("Item No.", Item."No.");
                        ItemLedgerEntry.SetFilter("Location Code", Rec.Code);
                        ItemLedgerEntry.SetRange("Posting Date", Prev13WStart, Prev13WEnd);
                        Page.Run(0, ItemLedgerEntry);
                    end;
                }

                field("Sales (Previous Month)"; GetSalesPrevMonth())
                {
                    ApplicationArea = All;
                    Caption = 'Sales (Previous Month)';
                    ToolTip = 'Sales (Previous Month)';
                    Editable = false;
                    trigger OnDrillDown()
                    var
                        ItemLedgerEntry: Record "Item Ledger Entry";
                    begin
                        ItemLedgerEntry.Reset;
                        ItemLedgerEntry.SetFilter("Entry Type", 'Sale');
                        ItemLedgerEntry.SetRange("Item No.", Item."No.");
                        ItemLedgerEntry.SetFilter("Location Code", Rec.Code);
                        ItemLedgerEntry.SetRange("Posting Date", PrevMonthStart, PrevMonthEnd);
                        Page.Run(0, ItemLedgerEntry);
                    end;
                }

                field("Sales (Current Month)"; GetSalesCurrMonth())
                {
                    ApplicationArea = All;
                    Caption = 'Sales (Current Month)';
                    ToolTip = 'Sales (Current Month)';
                    Editable = false;
                    trigger OnDrillDown()
                    var
                        ItemLedgerEntry: Record "Item Ledger Entry";
                    begin
                        ItemLedgerEntry.Reset;
                        ItemLedgerEntry.SetFilter("Entry Type", 'Sale');
                        ItemLedgerEntry.SetRange("Item No.", Item."No.");
                        ItemLedgerEntry.SetFilter("Location Code", Rec.Code);
                        ItemLedgerEntry.SetRange("Posting Date", CurrMonthStart, CurrMonthEnd);
                        Page.Run(0, ItemLedgerEntry);
                    end;
                }

                field("Sales (Previous Quarter)"; GetSalesPrevQtr())
                {
                    ApplicationArea = All;
                    Caption = 'Sales (Previous Quarter)';
                    ToolTip = 'Sales (Previous Quarter)';
                    Editable = false;
                    trigger OnDrillDown()
                    var
                        ItemLedgerEntry: Record "Item Ledger Entry";
                    begin
                        ItemLedgerEntry.Reset;
                        ItemLedgerEntry.SetFilter("Entry Type", 'Sale');
                        ItemLedgerEntry.SetRange("Item No.", Item."No.");
                        ItemLedgerEntry.SetFilter("Location Code", Rec.Code);
                        ItemLedgerEntry.SetRange("Posting Date", PrevQuarterStart, PrevQuarterEnd);
                        Page.Run(0, ItemLedgerEntry);
                    end;
                }

                field("Sales (Current Quarter)"; GetSalesCurrQtr())
                {
                    ApplicationArea = All;
                    Caption = 'Sales (Current Quarter)';
                    ToolTip = 'Sales (Current Quarter)';
                    Editable = false;
                    trigger OnDrillDown()
                    var
                        ItemLedgerEntry: Record "Item Ledger Entry";
                    begin
                        ItemLedgerEntry.Reset;
                        ItemLedgerEntry.SetFilter("Entry Type", 'Sale');
                        ItemLedgerEntry.SetRange("Item No.", Item."No.");
                        ItemLedgerEntry.SetFilter("Location Code", Rec.Code);
                        ItemLedgerEntry.SetRange("Posting Date", CurrQuarterStart, CurrQuarterEnd);
                        Page.Run(0, ItemLedgerEntry);
                    end;
                }

                field("Purchases (Previous 13W)"; GetPurchasesPrev13W())
                {
                    ApplicationArea = All;
                    Caption = 'Purchases (Previous 13W)';
                    ToolTip = 'Purchases (Previous 13W)';
                    Editable = false;
                    trigger OnDrillDown()
                    var
                        ItemLedgerEntry: Record "Item Ledger Entry";
                    begin
                        ItemLedgerEntry.Reset;
                        ItemLedgerEntry.SetFilter("Entry Type", 'Purchase');
                        ItemLedgerEntry.SetRange("Item No.", Item."No.");
                        ItemLedgerEntry.SetFilter("Location Code", Rec.Code);
                        ItemLedgerEntry.SetRange("Posting Date", Prev13WStart, Prev13WEnd);
                        Page.Run(0, ItemLedgerEntry);
                    end;
                }

                field("Purchases (Previous Month)"; GetPurchasesPrevMonth())
                {
                    ApplicationArea = All;
                    Caption = 'Purchases (Previous Month)';
                    ToolTip = 'Purchases (Previous Month)';
                    Editable = false;
                    trigger OnDrillDown()
                    var
                        ItemLedgerEntry: Record "Item Ledger Entry";
                    begin
                        ItemLedgerEntry.Reset;
                        ItemLedgerEntry.SetFilter("Entry Type", 'Purchase');
                        ItemLedgerEntry.SetRange("Item No.", Item."No.");
                        ItemLedgerEntry.SetFilter("Location Code", Rec.Code);
                        ItemLedgerEntry.SetRange("Posting Date", PrevMonthStart, PrevMonthEnd);
                        Page.Run(0, ItemLedgerEntry);
                    end;
                }

                field("Purchases (Current Month)"; GetPurchasesCurrMonth())
                {
                    ApplicationArea = All;
                    Caption = 'Purchases (Current Month)';
                    ToolTip = 'Purchases (Current Month)';
                    Editable = false;
                    trigger OnDrillDown()
                    var
                        ItemLedgerEntry: Record "Item Ledger Entry";
                    begin
                        ItemLedgerEntry.Reset;
                        ItemLedgerEntry.SetFilter("Entry Type", 'Purchase');
                        ItemLedgerEntry.SetRange("Item No.", Item."No.");
                        ItemLedgerEntry.SetFilter("Location Code", Rec.Code);
                        ItemLedgerEntry.SetRange("Posting Date", CurrMonthStart, CurrMonthEnd);
                        Page.Run(0, ItemLedgerEntry);
                    end;
                }

                field("Purchases (Previous Quarter)"; GetPurchasesPrevQtr())
                {
                    ApplicationArea = All;
                    Caption = 'Purchases (Previous Quarter)';
                    ToolTip = 'Purchases (Previous Quarter)';
                    Editable = false;
                    trigger OnDrillDown()
                    var
                        ItemLedgerEntry: Record "Item Ledger Entry";
                    begin
                        ItemLedgerEntry.Reset;
                        ItemLedgerEntry.SetFilter("Entry Type", 'Purchase');
                        ItemLedgerEntry.SetRange("Item No.", Item."No.");
                        ItemLedgerEntry.SetFilter("Location Code", Rec.Code);
                        ItemLedgerEntry.SetRange("Posting Date", PrevQuarterStart, PrevQuarterEnd);
                        Page.Run(0, ItemLedgerEntry);
                    end;
                }

                field("Purchases (Current Quarter)"; GetPurchasesCurrQtr())
                {
                    ApplicationArea = All;
                    Caption = 'Purchases (Current Quarter)';
                    ToolTip = 'Purchases (Current Quarter)';
                    Editable = false;
                    trigger OnDrillDown()
                    var
                        ItemLedgerEntry: Record "Item Ledger Entry";
                    begin
                        ItemLedgerEntry.Reset;
                        ItemLedgerEntry.SetFilter("Entry Type", 'Purchase');
                        ItemLedgerEntry.SetRange("Item No.", Item."No.");
                        ItemLedgerEntry.SetFilter("Location Code", Rec.Code);
                        ItemLedgerEntry.SetRange("Posting Date", CurrQuarterStart, CurrQuarterEnd);
                        Page.Run(0, ItemLedgerEntry);
                    end;
                }
            }
        }
    }

    var
        Prev13WStart: Date;
        Prev13WEnd: Date;
        PrevMonthStart: Date;
        PrevMonthEnd: Date;
        CurrMonthStart: Date;
        CurrMonthEnd: Date;
        PrevQuarterStart: Date;
        PrevQuarterEnd: Date;
        CurrQuarterStart: Date;
        CurrQuarterEnd: Date;
        Item: Record Item;

    trigger OnOpenPage()
    begin
        Prev13WStart := WorkDate() - 91;
        Prev13WEnd := WorkDate();
        PrevMonthStart := CalcDate('<-CM-1M>', WorkDate());
        PrevMonthEnd := CalcDate('<CM-1M>', WorkDate());
        CurrMonthStart := CalcDate('<-CM>', WorkDate());
        CurrMonthEnd := CalcDate('<CM>', WorkDate());
        PrevQuarterStart := CalcDate('<-CQ-1Q>', WorkDate());
        PrevQuarterEnd := CalcDate('<CQ-1Q>', WorkDate());
        CurrQuarterStart := CalcDate('<-CQ>', WorkDate());
        CurrQuarterEnd := CalcDate('<CQ>', WorkDate());
    end;

    trigger OnAfterGetRecord()
    begin
        if Item."No." <> '' then begin
            CalculateQtyByLocation;
        end;
    end;

    procedure SetItemNo(NewItem: Record Item)
    begin
        Item.Copy(NewItem);
        CurrPage.Update(false);
    end;

    procedure SetItemFilter()
    begin
        if Item."No." <> '' then begin
            Item.SetRange("Location Filter", Rec.Code);
            Item.SetRange("90D Filter", WorkDate() - 90, WorkDate());
        end;
    end;

    procedure CalculateQtyByLocation()
    begin
        if Item."No." <> '' then begin
            SetItemFilter;
            Item.CalcFields(Inventory);//, "Qty. on Sales Order", "Qty. to Ship", "Qty. to Ship (Transfer)", "Qty. in Transit", "Qty. on Purch. Order", Item."Sales (Qty.) - 90D");
        end;
    end;

    procedure GetSalesPrev13W(): Decimal
    var
        ValueEntry: Record "Value Entry";
    begin
        ValueEntry.Reset();
        ValueEntry.SetFilter("Item Ledger Entry Type", 'Sale');
        ValueEntry.SetRange("Item No.", Item."No.");
        ValueEntry.SetRange("Location Code", Rec.Code);
        ValueEntry.SetRange("Posting Date", Prev13WStart, Prev13WEnd);
        ValueEntry.CalcSums("Invoiced Quantity");
        exit(ValueEntry."Invoiced Quantity" * -1);
    end;

    procedure GetSalesPrevMonth(): Decimal
    var
        ValueEntry: Record "Value Entry";
    begin
        ValueEntry.Reset();
        ValueEntry.SetFilter("Item Ledger Entry Type", 'Sale');
        ValueEntry.SetRange("Item No.", Item."No.");
        ValueEntry.SetRange("Location Code", Rec.Code);
        ValueEntry.SetRange("Posting Date", PrevMonthStart, PrevMonthEnd);
        ValueEntry.CalcSums("Invoiced Quantity");
        exit(ValueEntry."Invoiced Quantity" * -1);
    end;

    procedure GetSalesCurrMonth(): Decimal
    var
        ValueEntry: Record "Value Entry";
    begin
        ValueEntry.Reset();
        ValueEntry.SetFilter("Item Ledger Entry Type", 'Sale');
        ValueEntry.SetRange("Item No.", Item."No.");
        ValueEntry.SetRange("Location Code", Rec.Code);
        ValueEntry.SetRange("Posting Date", CurrMonthStart, CurrMonthEnd);
        ValueEntry.CalcSums("Invoiced Quantity");
        exit(ValueEntry."Invoiced Quantity" * -1);
    end;

    procedure GetSalesPrevQtr(): Decimal
    var
        ValueEntry: Record "Value Entry";
    begin
        ValueEntry.Reset();
        ValueEntry.SetFilter("Item Ledger Entry Type", 'Sale');
        ValueEntry.SetRange("Item No.", Item."No.");
        ValueEntry.SetRange("Location Code", Rec.Code);
        ValueEntry.SetRange("Posting Date", PrevQuarterStart, PrevQuarterEnd);
        ValueEntry.CalcSums("Invoiced Quantity");
        exit(ValueEntry."Invoiced Quantity" * -1);
    end;

    procedure GetSalesCurrQtr(): Decimal
    var
        ValueEntry: Record "Value Entry";
    begin
        ValueEntry.Reset();
        ValueEntry.SetFilter("Item Ledger Entry Type", 'Sale');
        ValueEntry.SetRange("Item No.", Item."No.");
        ValueEntry.SetRange("Location Code", Rec.Code);
        ValueEntry.SetRange("Posting Date", CurrQuarterStart, CurrQuarterEnd);
        ValueEntry.CalcSums("Invoiced Quantity");
        exit(ValueEntry."Invoiced Quantity" * -1);
    end;

    procedure GetPurchasesPrev13W(): Decimal
    var
        ValueEntry: Record "Value Entry";
    begin
        ValueEntry.Reset();
        ValueEntry.SetFilter("Item Ledger Entry Type", 'Purchase');
        ValueEntry.SetRange("Item No.", Item."No.");
        ValueEntry.SetRange("Location Code", Rec.Code);
        ValueEntry.SetRange("Posting Date", Prev13WStart, Prev13WEnd);
        ValueEntry.CalcSums("Invoiced Quantity");
        exit(ValueEntry."Invoiced Quantity");
    end;

    procedure GetPurchasesPrevMonth(): Decimal
    var
        ValueEntry: Record "Value Entry";
    begin
        ValueEntry.Reset();
        ValueEntry.SetFilter("Item Ledger Entry Type", 'Purchase');
        ValueEntry.SetRange("Item No.", Item."No.");
        ValueEntry.SetRange("Location Code", Rec.Code);
        ValueEntry.SetRange("Posting Date", PrevMonthStart, PrevMonthEnd);
        ValueEntry.CalcSums("Invoiced Quantity");
        exit(ValueEntry."Invoiced Quantity");
    end;

    procedure GetPurchasesCurrMonth(): Decimal
    var
        ValueEntry: Record "Value Entry";
    begin
        ValueEntry.Reset();
        ValueEntry.SetFilter("Item Ledger Entry Type", 'Purchase');
        ValueEntry.SetRange("Item No.", Item."No.");
        ValueEntry.SetRange("Location Code", Rec.Code);
        ValueEntry.SetRange("Posting Date", CurrMonthStart, CurrMonthEnd);
        ValueEntry.CalcSums("Invoiced Quantity");
        exit(ValueEntry."Invoiced Quantity");
    end;

    procedure GetPurchasesPrevQtr(): Decimal
    var
        ValueEntry: Record "Value Entry";
    begin
        ValueEntry.Reset();
        ValueEntry.SetFilter("Item Ledger Entry Type", 'Purchase');
        ValueEntry.SetRange("Item No.", Item."No.");
        ValueEntry.SetRange("Location Code", Rec.Code);
        ValueEntry.SetRange("Posting Date", PrevQuarterStart, PrevQuarterEnd);
        ValueEntry.CalcSums("Invoiced Quantity");
        exit(ValueEntry."Invoiced Quantity");
    end;

    procedure GetPurchasesCurrQtr(): Decimal
    var
        ValueEntry: Record "Value Entry";
    begin
        ValueEntry.Reset();
        ValueEntry.SetFilter("Item Ledger Entry Type", 'Purchase');
        ValueEntry.SetRange("Item No.", Item."No.");
        ValueEntry.SetRange("Location Code", Rec.Code);
        ValueEntry.SetRange("Posting Date", CurrQuarterStart, CurrQuarterEnd);
        ValueEntry.CalcSums("Invoiced Quantity");
        exit(ValueEntry."Invoiced Quantity");
    end;
}