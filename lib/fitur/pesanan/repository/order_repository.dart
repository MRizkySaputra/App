import 'package:app_abs/fitur/pesanan/models/order.dart';

class OrderRepository {
  List<Order> getOrders(){
    return[
      Order(
        OrderNumber: '12345',
        itemCount: 2,
        totalAmount: 45500,
        status: OrderStatus.active,
        imageUrl: 'assets/images/ayam_bakar.png',
        orderDate: DateTime.now().subtract(const Duration(hours: 2)),
      ),
      Order(
        OrderNumber: '32345',
        itemCount: 2,
        totalAmount: 50000,
        status: OrderStatus.completed,
        imageUrl: 'assets/images/bakakak.png',
        orderDate: DateTime.now().subtract(const Duration(hours: 4)),
      ),
      Order(
        OrderNumber: '12345',
        itemCount: 2,
        totalAmount: 5000,
        status: OrderStatus.cancelled,
        imageUrl: 'assets/images/es_jeruk.png',
        orderDate: DateTime.now().subtract(const Duration(hours: 5)),
      ),
    ];
  }
  List<Order> getOrdersByStatus(OrderStatus status){
    return getOrders().where((order)=> order.status == status).toList();
  }
}