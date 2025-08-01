namespace db.schema;

entity Order {
    @readonly
    @mandatory
    key OrderNumber : String(10);
    
    @mandatory
    DocumentType : String(4) default 'NB';
    @mandatory
    CompanyCode : Integer;
    @mandatory
    Supplier : String(10);
    @mandatory
    PurchasingOrganization : String(4);
    @mandatory
    PurchasingGroup : String(3);
    @mandatory
    @readonly
    CreatedDate : Date;
    @mandatory
    @readonly
    CreatedBy : String default '45591';

    OrderItem : Composition of many OrderItem on OrderItem.OrderNumber = $self;
    @mandatory
    Sent : Boolean;

}

entity OrderItem {
    key OrderNumber : Association to one Order;
    key OrderItemNumber : Integer;
    MaterialNumber : String(40);
    MaterialDescription : String;
    Quantity : Double;
    Unit : String(2);
    NetPrice : Double;
    Plant : String(4);
}

entity Material {
    key MaterialNumber : String(40);
    key Language : String(2) default 'EN';
    MaterialDescription : String;
}

entity Vendor {
    @readonly
    key Supplier : String(10);
    SupplierDescription : String;
    @readonly
    CountryRegion : String(3) default 'ID';
}