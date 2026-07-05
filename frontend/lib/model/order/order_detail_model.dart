// مودل تفاصيل الطلب المنتج والكمية
import 'package:purchase_request_manager/model/product_model.dart';

class OrderDetailModel {
  final int id;
  final int orderId;
  final int productId;
  final double quantity;
  final double actualPrice;
  final ProductModel? product; // علاقة المنتج

  const OrderDetailModel({
    this.id = 0,
    this.orderId = 0,
    this.productId = 0,
    this.quantity = 0.0,
    this.actualPrice = 0.0,
    this.product,
  });

  const OrderDetailModel.empty()
    : id = 0,
      orderId = 0,
      productId = 0,
      quantity = 0.0,
      actualPrice = 0.0,
      product = null;

  factory OrderDetailModel.fromJson(Map<String, dynamic> json) {
    return OrderDetailModel(
      id: json['id'] is int
          ? json['id']
          : (int.tryParse(json['id'].toString()) ?? 0),

      orderId: json['order_id'] is int
          ? json['order_id']
          : (int.tryParse(json['order_id'].toString()) ?? 0),

      productId: json['product_id'] is int
          ? json['product_id']
          : (int.tryParse(json['product_id'].toString()) ?? 0),

      quantity: json['quantity'] != null
          ? (double.tryParse(json['quantity'].toString()) ?? 0.0)
          : 0.0,

      actualPrice: json['actual_price'] != null
          ? (double.tryParse(json['actual_price'].toString()) ?? 0.0)
          : 0.0,

      product: json['product'] != null
          ? ProductModel.fromJson(json['product'] as Map<String, dynamic>)
          : null,
    );
  }
}
