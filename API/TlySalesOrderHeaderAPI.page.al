page 56014 TlySalesOrderHeaderAPI
{
    PageType = API;
    APIPublisher = 'torlys';
    APIGroup = 'sales';
    APIVersion = 'v1.0';
    EntityName = 'salesOrderHeader';
    EntitySetName = 'salesOrderHeaders';
    SourceTable = "Sales Header";
    SourceTableView = where("Document Type" = const(Order));
    ODataKeyFields = SystemId;
    DelayedInsert = true;
    InsertAllowed = false;
    DeleteAllowed = false;

    layout
    {
        area(Content)
        {
            repeater(Records)
            {
                field(id; Rec.SystemId) { Editable = false; }
                field(number; Rec."No.") { Editable = false; }
                field(externalDocumentNumber; Rec."External Document No.") { Editable = false; }
                field(customerName; Rec."Sell-to Customer Name") { }
                field(billToName; Rec."Bill-to Name") { }

                field(billToAddressLine1; Rec."Bill-to Address") { }
                field(billToAddressLine2; Rec."Bill-to Address 2") { }
                field(billToCity; Rec."Bill-to City") { }
                field(billToState; Rec."Bill-to County") { }
                field(billToPostCode; Rec."Bill-to Post Code") { }
                field(billToCountry; Rec."Bill-to Country/Region Code") { }

                field(shipToPhoneNo; Rec."Ship-to Phone No.") { }
                field(shipmentDate; Rec."Shipment Date") { }
                field(tagName; Rec."Tag Name") { }
            }
        }
    }
}