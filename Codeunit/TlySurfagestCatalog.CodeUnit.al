codeunit 55101 "Tly Surfagest Catalog"
{
    // Returns every item a merchant can see in Surfagest, with their price.
    //
    // Publish on the Web Services page: Object Type = Codeunit, Object ID = 55101,
    // Service Name = SurfagestCatalog. n8n then calls:
    //   POST https://api.businesscentral.dynamics.com/v2.0/<tenant>/<env>/ODataV4/SurfagestCatalog_GetCustomerCatalog?company='TORLYS%20Inc.'
    //   Body: { "customerNo": "A101" }
    //
    // Rules (decided Dec 11, 2026):
    //   - Visible = the item, or its Sales Price Code, is on the DEFAULT PRICE LIST set on the
    //     Customer Card, on a line that is Active and valid today. No TM6 fallback:
    //     a customer with no default price list sees nothing.
    //   - Discontinued and clearance items are included (no filter on those flags).
    //   - Excluded: Z'd items (No. starts with Z-) and items whose Gen. Prod. Posting Group
    //     is not a Reportable Group (marketing, fees, pricing).
    //   - Price list lines count when: Active, Starting Date on or before today (blank = started),
    //     Ending Date blank or today or later.
    //   - Duplicates: the lower price wins, including when an item has both its own line and a
    //     Sales Price Code line (rule from Dec 15, 2026).
    //   - Promotions (National Promo price lists for the customer's price group) can LOWER a price,
    //     but never make an item visible. Tier and buying-group lists are ignored (Dec 15, 2026).
    //
    // Troubleshooting: DebugPriceLines(customerNo, itemNo) shows every line considered for one item
    // and whether it counted. Publish the codeunit and call SurfagestCatalog_DebugPriceLines.

    procedure GetCustomerCatalog(customerNo: Code[20]): Text
    var
        Customer: Record Customer;
        Item: Record Item;
        ReportableGroups: List of [Code[20]];
        OwnUnit: Dictionary of [Text, Decimal];
        OwnPallet: Dictionary of [Text, Decimal];
        PromoUnit: Dictionary of [Text, Decimal];
        PromoPallet: Dictionary of [Text, Decimal];
        Result: JsonArray;
        Entry: JsonObject;
        ItemKey: Text;
        CodeKey: Text;
        UnitPrice: Decimal;
        PalletPrice: Decimal;
        PromoPrice: Decimal;
        OnPromo: Boolean;
        Output: Text;
    begin
        Customer.Get(customerNo);

        // No default price list on the Customer Card = nothing to show (no TM6 fallback).

        if Customer."Default Price List Code" = '' then begin
            Result.WriteTo(Output);
            exit(Output);                                 // returns []
        end;

        LoadReportableGroups(ReportableGroups);

        // 1. What the customer has access to: the default price list on their Customer Card.
        LoadPriceList(Customer."Default Price List Code", OwnUnit, OwnPallet);

        // 2. Promotions: only National Promo lists for their customer price group (CA, QC, ...).
        if Customer."Customer Price Group" <> '' then
            LoadPromos(Customer."Customer Price Group", PromoUnit, PromoPallet);

        // 3. Walk the items and keep the ones the customer has a price for.
        Item.SetFilter("No.", '<>Z-*');          // skip Z'd (archived) items
        Item.SetRange(Blocked, false);
        Item.SetLoadFields("No.", "Gen. Prod. Posting Group", "Sales Price Code");
        if Item.FindSet() then
            repeat
                if ReportableGroups.Contains(Item."Gen. Prod. Posting Group") then begin
                    // An item can be priced two ways: its own line ('I|') and its Sales Price Code line ('C|').
                    // Visible if either exists; the LOWER price wins (rule 3).
                    ItemKey := 'I|' + Item."No.";
                    CodeKey := 'C|' + Item."Sales Price Code";

                    UnitPrice := 0;
                    if LowestOf(OwnUnit, ItemKey, CodeKey, UnitPrice) then begin
                        PalletPrice := 0;
                        LowestOf(OwnPallet, ItemKey, CodeKey, PalletPrice);

                        // A promo can only lower the price, never make an item visible.
                        OnPromo := false;
                        PromoPrice := 0;
                        if LowestOf(PromoUnit, ItemKey, CodeKey, PromoPrice) then
                            if PromoPrice < UnitPrice then begin
                                UnitPrice := PromoPrice;
                                OnPromo := true;
                            end;

                        Clear(Entry);
                        Entry.Add('sku', Item."No.");
                        Entry.Add('unitPrice', UnitPrice);
                        Entry.Add('palletPrice', PalletPrice);
                        Entry.Add('onPromo', OnPromo);
                        Result.Add(Entry);
                    end;
                end;
            until Item.Next() = 0;

        Result.WriteTo(Output);
        exit(Output);
    end;

    local procedure LoadReportableGroups(var Groups: List of [Code[20]])
    var
        GenProdPostingGroup: Record "Gen. Product Posting Group";
    begin
        GenProdPostingGroup.SetRange("Reportable Group", true);
        if GenProdPostingGroup.FindSet() then
            repeat
                Groups.Add(GenProdPostingGroup.Code);
            until GenProdPostingGroup.Next() = 0;
    end;

    // Reads the active, currently valid sales lines of one price list (by its code).
    local procedure LoadPriceList(PriceListCode: Code[20]; var UnitByKey: Dictionary of [Text, Decimal]; var PalletByKey: Dictionary of [Text, Decimal])
    var
        PriceListLine: Record "Price List Line";
    begin
        PriceListLine.SetRange("Price List Code", PriceListCode);
        ReadLines(PriceListLine, UnitByKey, PalletByKey);
    end;

    // Promotions: only price lists of type National Promo for the customer's price group.
    // Other lists on the same group (tier lists such as TIER-MGR1-QC, buying-group lists)
    // are NOT promotions and must never lower a dealer's price.
    // Lists are picked by their HEADER, then their lines are read by Price List Code.
    local procedure LoadPromos(PriceGroup: Code[20]; var UnitByKey: Dictionary of [Text, Decimal]; var PalletByKey: Dictionary of [Text, Decimal])
    var
        PriceListHeader: Record "Price List Header";
    begin
        PriceListHeader.SetRange("Price Type", PriceListHeader."Price Type"::Sale);
        PriceListHeader.SetRange("Source Type", PriceListHeader."Source Type"::"Customer Price Group");
        PriceListHeader.SetRange("Source No.", PriceGroup);
        PriceListHeader.SetRange(Status, PriceListHeader.Status::Active);
        // TODO: Torlys field behind the API's "priceListType". If it is an enum, use
        //       PriceListHeader."Price List Type"::"National Promo"; if it is Text/Code, use 'National Promo'.
        PriceListHeader.SetRange("Price List Type", PriceListHeader."Price List Type"::"National Promo");
        if PriceListHeader.FindSet() then
            repeat
                LoadPriceList(PriceListHeader.Code, UnitByKey, PalletByKey);
            until PriceListHeader.Next() = 0;
    end;

    // Shared: keeps only sale lines that are Active and valid today, then collects their prices.
    local procedure ReadLines(var PriceListLine: Record "Price List Line"; var UnitByKey: Dictionary of [Text, Decimal]; var PalletByKey: Dictionary of [Text, Decimal])
    var
        PriceKey: Text;
    begin
        PriceListLine.SetRange("Price Type", PriceListLine."Price Type"::Sale);
        PriceListLine.SetRange(Status, PriceListLine.Status::Active);
        if PriceListLine.FindSet() then
            repeat
                if IsValidToday(PriceListLine) then begin
                    PriceKey := PriceKeyOf(PriceListLine);
                    if PriceKey <> '' then begin
                        KeepLowest(UnitByKey, PriceKey, PriceListLine."Unit Price");
                        KeepLowest(PalletByKey, PriceKey, PriceListLine."Stocking Pallet Price");
                    end;
                end;
            until PriceListLine.Next() = 0;
    end;

    // The two date rules, checked in plain code so there is no filter-string guesswork.
    local procedure IsValidToday(PriceListLine: Record "Price List Line"): Boolean
    begin
        // Rule 1: started on or before today. A blank Starting Date counts as started.
        if PriceListLine."Starting Date" > Today() then
            exit(false);
        // Rule 2: no Ending Date, or it ends today or later.
        if (PriceListLine."Ending Date" <> 0D) and (PriceListLine."Ending Date" < Today()) then
            exit(false);
        exit(true);
    end;

    local procedure PriceKeyOf(PriceListLine: Record "Price List Line"): Text
    begin
        case PriceListLine."Asset Type" of
            PriceListLine."Asset Type"::Item:
                exit('I|' + PriceListLine."Asset No.");
            PriceListLine."Asset Type"::"Sales Price Code":
                exit('C|' + PriceListLine."Asset No.");
        end;
        exit('');
    end;

    // Troubleshooting: every line on the customer's default price list for one item (by item no.
    // or by its Sales Price Code), with its dates, status, price and whether the rules counted it.
    procedure DebugPriceLines(customerNo: Code[20]; itemNo: Code[20]): Text
    var
        Customer: Record Customer;
        Item: Record Item;
        PriceListLine: Record "Price List Line";
        Result: JsonArray;
        Line: JsonObject;
        Output: Text;
    begin
        Customer.Get(customerNo);
        Item.Get(itemNo);
        PriceListLine.SetRange("Price List Code", Customer."Default Price List Code");
        PriceListLine.SetRange("Price Type", PriceListLine."Price Type"::Sale);
        PriceListLine.SetFilter("Asset No.", '%1|%2', Item."No.", Item."Sales Price Code");
        if PriceListLine.FindSet() then
            repeat
                Clear(Line);
                Line.Add('priceList', PriceListLine."Price List Code");
                Line.Add('lineNo', PriceListLine."Line No.");
                Line.Add('assetType', Format(PriceListLine."Asset Type"));
                Line.Add('assetNo', PriceListLine."Asset No.");
                Line.Add('status', Format(PriceListLine.Status));
                Line.Add('startingDate', Format(PriceListLine."Starting Date", 0, 9));
                Line.Add('endingDate', Format(PriceListLine."Ending Date", 0, 9));
                Line.Add('unitPrice', PriceListLine."Unit Price");
                Line.Add('today', Format(Today(), 0, 9));
                Line.Add('counted', (PriceListLine.Status = PriceListLine.Status::Active) and IsValidToday(PriceListLine) and (PriceListLine."Unit Price" > 0));
                Result.Add(Line);
            until PriceListLine.Next() = 0;
        Result.WriteTo(Output);
        exit(Output);
    end;

    // Looks up both keys and returns the lower price found. False if neither key has a price.
    local procedure LowestOf(var Prices: Dictionary of [Text, Decimal]; KeyA: Text; KeyB: Text; var Lowest: Decimal): Boolean
    var
        Found: Boolean;
        Price: Decimal;
    begin
        if Prices.Get(KeyA, Price) then begin
            Lowest := Price;
            Found := true;
        end;
        if Prices.Get(KeyB, Price) then
            if (not Found) or (Price < Lowest) then begin
                Lowest := Price;
                Found := true;
            end;
        exit(Found);
    end;

    local procedure KeepLowest(var Prices: Dictionary of [Text, Decimal]; PriceKey: Text; NewPrice: Decimal)
    begin
        if NewPrice <= 0 then
            exit;
        if not Prices.ContainsKey(PriceKey) then
            Prices.Add(PriceKey, NewPrice)
        else
            if NewPrice < Prices.Get(PriceKey) then
                Prices.Set(PriceKey, NewPrice);
    end;
}
