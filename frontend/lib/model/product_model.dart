import 'category_model.dart';

class ProductModel {
  final int id;
  final int categoryId;
  final String name;
  final int price;
  final String unit;
  final String minLimit;
  final CategoryModel? category;

  const ProductModel({
    this.id = 0,
    this.categoryId = 0,
    this.name = '',
    this.price = 0,
    this.unit = '',
    this.minLimit = '',
    this.category,
  });

  const ProductModel.empty()
    : id = 0,
      categoryId = 0,
      name = '',
      price = 0,
      unit = '',
      minLimit = '',
      category = null;

  bool get isEmpty => id == 0;
  bool get isNotEmpty => !isEmpty;

  factory ProductModel.fromJson(Map<String, dynamic> json) {
    return ProductModel(
      id: json['id'] is int
          ? json['id']
          : (int.tryParse(json['id'].toString()) ?? 0),

      categoryId: json['category_id'] == null
          ? 0
          : (int.tryParse(json['category_id'].toString()) ?? 0),

      name: (json['name'] ?? '').toString(),

      price: json['price'] == null
          ? 0
          : (int.tryParse(json['price'].toString()) ?? 0),

      unit: json['unit']?.toString() ?? '',

      minLimit: json['min_limit']?.toString() ?? '',

      category: json['category'] != null
          ? CategoryModel.fromJson(json['category'] as Map<String, dynamic>)
          : null,
    );
  }

  // Map<String, dynamic> toJson() {
  //   return {
  //     'id': id,
  //     'category_id': categoryId,
  //     'name': name,
  //     'price': price,
  //     'unit': unit,
  //     'min_limit': minLimit,
  //     'category': category
  //         ?.toJson(),
  //   };
  // }

  ProductModel copyWith({
    int? id,
    int? categoryId,
    String? name,
    int? price,
    String? unit,
    String? minLimit,
    CategoryModel? category,
  }) {
    return ProductModel(
      id: id ?? this.id,
      categoryId: categoryId ?? this.categoryId,
      name: name ?? this.name,
      price: price ?? this.price,
      unit: unit ?? this.unit,
      minLimit: minLimit ?? this.minLimit,
      category: category ?? this.category,
    );
  }
}
