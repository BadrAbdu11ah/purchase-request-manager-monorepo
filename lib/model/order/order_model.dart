// المودل الرئيسي للطلب وحالته
import 'package:purchase_request_manager/model/order/order_detail_model.dart';
import 'package:purchase_request_manager/model/user_model.dart';

class OrderModel {
  final int id;
  final int userId;
  final String status;
  final double totalEstimatedPrice;
  final String notes;
  final String createdAt;
  final UserModel? user; // الموظف صاحب الطلب (يترك اختياري للـ null)
  final List<OrderDetailModel>
  details; // قائمة المنتجات داخل الطلب (غير قابلة للـ null)

  const OrderModel({
    this.id = 0,
    this.userId = 0,
    this.status = '',
    this.totalEstimatedPrice = 0.0,
    this.notes = '',
    this.createdAt = '',
    this.user,
    this.details = const [],
  });

  const OrderModel.empty()
    : id = 0,
      userId = 0,
      status = '',
      totalEstimatedPrice = 0.0,
      notes = '',
      createdAt = '',
      user = null,
      details = const [];

  // الجيتير الذكي: يعود بـ true إذا كان الموديل هو الكائن الفارغ
  bool get isEmpty => id == 0;
  bool get isNotEmpty => !isEmpty;

  factory OrderModel.fromJson(Map<String, dynamic> json) {
    return OrderModel(
      id: json['id'] is int
          ? json['id']
          : (int.tryParse(json['id'].toString()) ?? 0),

      userId: json['user_id'] is int
          ? json['user_id']
          : (int.tryParse(json['user_id'].toString()) ?? 0),

      status: (json['status'] ?? '').toString(),

      totalEstimatedPrice: json['total_estimated_price'] != null
          ? (double.tryParse(json['total_estimated_price'].toString()) ?? 0.0)
          : 0.0,

      notes: (json['notes'] ?? '').toString(),

      createdAt: (json['created_at'] ?? '').toString(),

      // جلب بيانات الموظف إذا كانت موجودة
      user: json['user'] != null
          ? UserModel.fromJson(json['user'] as Map<String, dynamic>)
          : null,

      // تحويل قائمة التفاصيل من JSON إلى List of Models مع تأمينها ضد الـ null
      details: json['details'] != null
          ? (json['details'] as List)
                .map(
                  (i) => OrderDetailModel.fromJson(i as Map<String, dynamic>),
                )
                .toList()
          : const [],
    );
  }

  // Map<String, dynamic> toJson() {
  //   return {
  //     'id': id,
  //     'user_id': userId,
  //     'status': status,
  //     'total_estimated_price': totalEstimatedPrice,
  //     'notes': notes,
  //     'created_at': createdAt,
  //     'user': user?.toJson(), // تأكد من وجود دالة toJson داخل UserModel
  //     'details': details
  //         .map((i) => i.toJson())
  //         .toList(), // تأكد من وجود دالة toJson داخل OrderDetailModel
  //   };
  // }

  OrderModel copyWith({
    int? id,
    int? userId,
    String? status,
    double? totalEstimatedPrice,
    String? notes,
    String? createdAt,
    UserModel? user,
    List<OrderDetailModel>? details,
  }) {
    return OrderModel(
      id: id ?? this.id,
      userId: userId ?? this.userId,
      status: status ?? this.status,
      totalEstimatedPrice: totalEstimatedPrice ?? this.totalEstimatedPrice,
      notes: notes ?? this.notes,
      createdAt: createdAt ?? this.createdAt,
      user: user ?? this.user,
      details: details ?? this.details,
    );
  }
}
