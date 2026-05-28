class CategoryModel {
  final int id;
  final String name;
  final int productsCount;

  const CategoryModel({this.id = 0, this.name = '', this.productsCount = 0});

  const CategoryModel.empty() : id = 0, name = '', productsCount = 0;

  // الجيتير الذكي: يعود بـ true إذا كان الموديل هو الكائن الفارغ
  bool get isEmpty => id == 0 && name.isEmpty;
  bool get isNotEmpty => !isEmpty;

  factory CategoryModel.fromJson(Map<String, dynamic> json) {
    return CategoryModel(
      id: json['id'] is int
          ? json['id']
          : (int.tryParse(json['id'].toString()) ?? 0),
      name: (json['name'] ?? '').toString(),
      productsCount: json['products_count'] == null
          ? 0
          : (int.tryParse(json['products_count'].toString()) ?? 0),
    );
  }

  Map<String, dynamic> toJson() {
    return {'id': id, 'name': name, 'products_count': productsCount};
  }

  CategoryModel copyWith({int? id, String? name, int? productsCount}) {
    return CategoryModel(
      id: id ?? this.id,
      name: name ?? this.name,
      productsCount: productsCount ?? this.productsCount,
    );
  }
}
