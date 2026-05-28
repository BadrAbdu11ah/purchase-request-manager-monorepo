class DashboardModel {
  final int totalOrders;
  final int totalProducts;
  final int totalCategories;

  const DashboardModel({
    this.totalOrders = 0,
    this.totalProducts = 0,
    this.totalCategories = 0,
  });

  // تحويل البيانات من JSON مع حماية ضد الـ null القادم من السيرفر
  factory DashboardModel.fromJson(Map<String, dynamic> json) {
    return DashboardModel(
      totalOrders: json['total_orders'] ?? 0,
      totalProducts: json['total_products'] ?? 0,
      totalCategories: json['total_categories'] ?? 0,
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'total_orders': totalOrders,
      'total_products': totalProducts,
      'total_categories': totalCategories,
    };
  }

  DashboardModel copyWith({
    int? totalOrders,
    int? totalProducts,
    int? totalCategories,
  }) {
    return DashboardModel(
      totalOrders: totalOrders ?? this.totalOrders,
      totalProducts: totalProducts ?? this.totalProducts,
      totalCategories: totalCategories ?? this.totalCategories,
    );
  }
}
