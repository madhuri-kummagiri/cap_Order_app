namespace order;
using {cuid, localized, managed} from '@sap/cds/common';

entity Orders: managed{
    key ID : UUID;
    customerID:String;
    orderDate:DateTime;
    TotalAmount: Decimal(10,2);
    items:Composition of many OrderItems on items.orderID = $self;
}

entity OrderItems{
    key ID:UUID;
    orderID:Association to Orders;
    productName: localized String;
    quantity:Integer;
    unitPrice:Decimal(10,2);
    totalPrice:Decimal(10,2);
}