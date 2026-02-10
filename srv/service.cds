using order  from '../db/schema';
service OrdermangementService {

    entity Orders as projection on order.Orders;
    entity OrderItems as projection on order.OrderItems;


}