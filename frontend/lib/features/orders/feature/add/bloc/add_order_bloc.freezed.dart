// coverage:ignore-file
// GENERATED CODE - DO NOT MODIFY BY HAND
// ignore_for_file: type=lint
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'add_order_bloc.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

T _$identity<T>(T value) => value;

final _privateConstructorUsedError = UnsupportedError(
  'It seems like you constructed your class using `MyClass._()`. This constructor is only meant to be used by freezed and you are not supposed to need it nor use it.\nPlease check the documentation here for more information: https://github.com/rrousselGit/freezed#adding-getters-and-methods-to-our-models',
);

/// @nodoc
mixin _$AddOrderEvent {
  @optionalTypeArgs
  TResult when<TResult extends Object?>({
    required TResult Function() loadData,
    required TResult Function(CategoryModel category) selectCategory,
    required TResult Function(ProductModel product) addOrUpdateProduct,
    required TResult Function(int productId) removeProduct,
    required TResult Function(String? notes) sendOrder,
  }) => throw _privateConstructorUsedError;
  @optionalTypeArgs
  TResult? whenOrNull<TResult extends Object?>({
    TResult? Function()? loadData,
    TResult? Function(CategoryModel category)? selectCategory,
    TResult? Function(ProductModel product)? addOrUpdateProduct,
    TResult? Function(int productId)? removeProduct,
    TResult? Function(String? notes)? sendOrder,
  }) => throw _privateConstructorUsedError;
  @optionalTypeArgs
  TResult maybeWhen<TResult extends Object?>({
    TResult Function()? loadData,
    TResult Function(CategoryModel category)? selectCategory,
    TResult Function(ProductModel product)? addOrUpdateProduct,
    TResult Function(int productId)? removeProduct,
    TResult Function(String? notes)? sendOrder,
    required TResult orElse(),
  }) => throw _privateConstructorUsedError;
  @optionalTypeArgs
  TResult map<TResult extends Object?>({
    required TResult Function(_LoadData value) loadData,
    required TResult Function(_SelectCategory value) selectCategory,
    required TResult Function(_AddOrUpdateProduct value) addOrUpdateProduct,
    required TResult Function(_RemoveProduct value) removeProduct,
    required TResult Function(_SendOrder value) sendOrder,
  }) => throw _privateConstructorUsedError;
  @optionalTypeArgs
  TResult? mapOrNull<TResult extends Object?>({
    TResult? Function(_LoadData value)? loadData,
    TResult? Function(_SelectCategory value)? selectCategory,
    TResult? Function(_AddOrUpdateProduct value)? addOrUpdateProduct,
    TResult? Function(_RemoveProduct value)? removeProduct,
    TResult? Function(_SendOrder value)? sendOrder,
  }) => throw _privateConstructorUsedError;
  @optionalTypeArgs
  TResult maybeMap<TResult extends Object?>({
    TResult Function(_LoadData value)? loadData,
    TResult Function(_SelectCategory value)? selectCategory,
    TResult Function(_AddOrUpdateProduct value)? addOrUpdateProduct,
    TResult Function(_RemoveProduct value)? removeProduct,
    TResult Function(_SendOrder value)? sendOrder,
    required TResult orElse(),
  }) => throw _privateConstructorUsedError;
}

/// @nodoc
abstract class $AddOrderEventCopyWith<$Res> {
  factory $AddOrderEventCopyWith(
    AddOrderEvent value,
    $Res Function(AddOrderEvent) then,
  ) = _$AddOrderEventCopyWithImpl<$Res, AddOrderEvent>;
}

/// @nodoc
class _$AddOrderEventCopyWithImpl<$Res, $Val extends AddOrderEvent>
    implements $AddOrderEventCopyWith<$Res> {
  _$AddOrderEventCopyWithImpl(this._value, this._then);

  // ignore: unused_field
  final $Val _value;
  // ignore: unused_field
  final $Res Function($Val) _then;

  /// Create a copy of AddOrderEvent
  /// with the given fields replaced by the non-null parameter values.
}

/// @nodoc
abstract class _$$LoadDataImplCopyWith<$Res> {
  factory _$$LoadDataImplCopyWith(
    _$LoadDataImpl value,
    $Res Function(_$LoadDataImpl) then,
  ) = __$$LoadDataImplCopyWithImpl<$Res>;
}

/// @nodoc
class __$$LoadDataImplCopyWithImpl<$Res>
    extends _$AddOrderEventCopyWithImpl<$Res, _$LoadDataImpl>
    implements _$$LoadDataImplCopyWith<$Res> {
  __$$LoadDataImplCopyWithImpl(
    _$LoadDataImpl _value,
    $Res Function(_$LoadDataImpl) _then,
  ) : super(_value, _then);

  /// Create a copy of AddOrderEvent
  /// with the given fields replaced by the non-null parameter values.
}

/// @nodoc

class _$LoadDataImpl implements _LoadData {
  const _$LoadDataImpl();

  @override
  String toString() {
    return 'AddOrderEvent.loadData()';
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType && other is _$LoadDataImpl);
  }

  @override
  int get hashCode => runtimeType.hashCode;

  @override
  @optionalTypeArgs
  TResult when<TResult extends Object?>({
    required TResult Function() loadData,
    required TResult Function(CategoryModel category) selectCategory,
    required TResult Function(ProductModel product) addOrUpdateProduct,
    required TResult Function(int productId) removeProduct,
    required TResult Function(String? notes) sendOrder,
  }) {
    return loadData();
  }

  @override
  @optionalTypeArgs
  TResult? whenOrNull<TResult extends Object?>({
    TResult? Function()? loadData,
    TResult? Function(CategoryModel category)? selectCategory,
    TResult? Function(ProductModel product)? addOrUpdateProduct,
    TResult? Function(int productId)? removeProduct,
    TResult? Function(String? notes)? sendOrder,
  }) {
    return loadData?.call();
  }

  @override
  @optionalTypeArgs
  TResult maybeWhen<TResult extends Object?>({
    TResult Function()? loadData,
    TResult Function(CategoryModel category)? selectCategory,
    TResult Function(ProductModel product)? addOrUpdateProduct,
    TResult Function(int productId)? removeProduct,
    TResult Function(String? notes)? sendOrder,
    required TResult orElse(),
  }) {
    if (loadData != null) {
      return loadData();
    }
    return orElse();
  }

  @override
  @optionalTypeArgs
  TResult map<TResult extends Object?>({
    required TResult Function(_LoadData value) loadData,
    required TResult Function(_SelectCategory value) selectCategory,
    required TResult Function(_AddOrUpdateProduct value) addOrUpdateProduct,
    required TResult Function(_RemoveProduct value) removeProduct,
    required TResult Function(_SendOrder value) sendOrder,
  }) {
    return loadData(this);
  }

  @override
  @optionalTypeArgs
  TResult? mapOrNull<TResult extends Object?>({
    TResult? Function(_LoadData value)? loadData,
    TResult? Function(_SelectCategory value)? selectCategory,
    TResult? Function(_AddOrUpdateProduct value)? addOrUpdateProduct,
    TResult? Function(_RemoveProduct value)? removeProduct,
    TResult? Function(_SendOrder value)? sendOrder,
  }) {
    return loadData?.call(this);
  }

  @override
  @optionalTypeArgs
  TResult maybeMap<TResult extends Object?>({
    TResult Function(_LoadData value)? loadData,
    TResult Function(_SelectCategory value)? selectCategory,
    TResult Function(_AddOrUpdateProduct value)? addOrUpdateProduct,
    TResult Function(_RemoveProduct value)? removeProduct,
    TResult Function(_SendOrder value)? sendOrder,
    required TResult orElse(),
  }) {
    if (loadData != null) {
      return loadData(this);
    }
    return orElse();
  }
}

abstract class _LoadData implements AddOrderEvent {
  const factory _LoadData() = _$LoadDataImpl;
}

/// @nodoc
abstract class _$$SelectCategoryImplCopyWith<$Res> {
  factory _$$SelectCategoryImplCopyWith(
    _$SelectCategoryImpl value,
    $Res Function(_$SelectCategoryImpl) then,
  ) = __$$SelectCategoryImplCopyWithImpl<$Res>;
  @useResult
  $Res call({CategoryModel category});
}

/// @nodoc
class __$$SelectCategoryImplCopyWithImpl<$Res>
    extends _$AddOrderEventCopyWithImpl<$Res, _$SelectCategoryImpl>
    implements _$$SelectCategoryImplCopyWith<$Res> {
  __$$SelectCategoryImplCopyWithImpl(
    _$SelectCategoryImpl _value,
    $Res Function(_$SelectCategoryImpl) _then,
  ) : super(_value, _then);

  /// Create a copy of AddOrderEvent
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({Object? category = null}) {
    return _then(
      _$SelectCategoryImpl(
        null == category
            ? _value.category
            : category // ignore: cast_nullable_to_non_nullable
                  as CategoryModel,
      ),
    );
  }
}

/// @nodoc

class _$SelectCategoryImpl implements _SelectCategory {
  const _$SelectCategoryImpl(this.category);

  @override
  final CategoryModel category;

  @override
  String toString() {
    return 'AddOrderEvent.selectCategory(category: $category)';
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _$SelectCategoryImpl &&
            (identical(other.category, category) ||
                other.category == category));
  }

  @override
  int get hashCode => Object.hash(runtimeType, category);

  /// Create a copy of AddOrderEvent
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  @pragma('vm:prefer-inline')
  _$$SelectCategoryImplCopyWith<_$SelectCategoryImpl> get copyWith =>
      __$$SelectCategoryImplCopyWithImpl<_$SelectCategoryImpl>(
        this,
        _$identity,
      );

  @override
  @optionalTypeArgs
  TResult when<TResult extends Object?>({
    required TResult Function() loadData,
    required TResult Function(CategoryModel category) selectCategory,
    required TResult Function(ProductModel product) addOrUpdateProduct,
    required TResult Function(int productId) removeProduct,
    required TResult Function(String? notes) sendOrder,
  }) {
    return selectCategory(category);
  }

  @override
  @optionalTypeArgs
  TResult? whenOrNull<TResult extends Object?>({
    TResult? Function()? loadData,
    TResult? Function(CategoryModel category)? selectCategory,
    TResult? Function(ProductModel product)? addOrUpdateProduct,
    TResult? Function(int productId)? removeProduct,
    TResult? Function(String? notes)? sendOrder,
  }) {
    return selectCategory?.call(category);
  }

  @override
  @optionalTypeArgs
  TResult maybeWhen<TResult extends Object?>({
    TResult Function()? loadData,
    TResult Function(CategoryModel category)? selectCategory,
    TResult Function(ProductModel product)? addOrUpdateProduct,
    TResult Function(int productId)? removeProduct,
    TResult Function(String? notes)? sendOrder,
    required TResult orElse(),
  }) {
    if (selectCategory != null) {
      return selectCategory(category);
    }
    return orElse();
  }

  @override
  @optionalTypeArgs
  TResult map<TResult extends Object?>({
    required TResult Function(_LoadData value) loadData,
    required TResult Function(_SelectCategory value) selectCategory,
    required TResult Function(_AddOrUpdateProduct value) addOrUpdateProduct,
    required TResult Function(_RemoveProduct value) removeProduct,
    required TResult Function(_SendOrder value) sendOrder,
  }) {
    return selectCategory(this);
  }

  @override
  @optionalTypeArgs
  TResult? mapOrNull<TResult extends Object?>({
    TResult? Function(_LoadData value)? loadData,
    TResult? Function(_SelectCategory value)? selectCategory,
    TResult? Function(_AddOrUpdateProduct value)? addOrUpdateProduct,
    TResult? Function(_RemoveProduct value)? removeProduct,
    TResult? Function(_SendOrder value)? sendOrder,
  }) {
    return selectCategory?.call(this);
  }

  @override
  @optionalTypeArgs
  TResult maybeMap<TResult extends Object?>({
    TResult Function(_LoadData value)? loadData,
    TResult Function(_SelectCategory value)? selectCategory,
    TResult Function(_AddOrUpdateProduct value)? addOrUpdateProduct,
    TResult Function(_RemoveProduct value)? removeProduct,
    TResult Function(_SendOrder value)? sendOrder,
    required TResult orElse(),
  }) {
    if (selectCategory != null) {
      return selectCategory(this);
    }
    return orElse();
  }
}

abstract class _SelectCategory implements AddOrderEvent {
  const factory _SelectCategory(final CategoryModel category) =
      _$SelectCategoryImpl;

  CategoryModel get category;

  /// Create a copy of AddOrderEvent
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  _$$SelectCategoryImplCopyWith<_$SelectCategoryImpl> get copyWith =>
      throw _privateConstructorUsedError;
}

/// @nodoc
abstract class _$$AddOrUpdateProductImplCopyWith<$Res> {
  factory _$$AddOrUpdateProductImplCopyWith(
    _$AddOrUpdateProductImpl value,
    $Res Function(_$AddOrUpdateProductImpl) then,
  ) = __$$AddOrUpdateProductImplCopyWithImpl<$Res>;
  @useResult
  $Res call({ProductModel product});
}

/// @nodoc
class __$$AddOrUpdateProductImplCopyWithImpl<$Res>
    extends _$AddOrderEventCopyWithImpl<$Res, _$AddOrUpdateProductImpl>
    implements _$$AddOrUpdateProductImplCopyWith<$Res> {
  __$$AddOrUpdateProductImplCopyWithImpl(
    _$AddOrUpdateProductImpl _value,
    $Res Function(_$AddOrUpdateProductImpl) _then,
  ) : super(_value, _then);

  /// Create a copy of AddOrderEvent
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({Object? product = null}) {
    return _then(
      _$AddOrUpdateProductImpl(
        null == product
            ? _value.product
            : product // ignore: cast_nullable_to_non_nullable
                  as ProductModel,
      ),
    );
  }
}

/// @nodoc

class _$AddOrUpdateProductImpl implements _AddOrUpdateProduct {
  const _$AddOrUpdateProductImpl(this.product);

  @override
  final ProductModel product;

  @override
  String toString() {
    return 'AddOrderEvent.addOrUpdateProduct(product: $product)';
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _$AddOrUpdateProductImpl &&
            (identical(other.product, product) || other.product == product));
  }

  @override
  int get hashCode => Object.hash(runtimeType, product);

  /// Create a copy of AddOrderEvent
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  @pragma('vm:prefer-inline')
  _$$AddOrUpdateProductImplCopyWith<_$AddOrUpdateProductImpl> get copyWith =>
      __$$AddOrUpdateProductImplCopyWithImpl<_$AddOrUpdateProductImpl>(
        this,
        _$identity,
      );

  @override
  @optionalTypeArgs
  TResult when<TResult extends Object?>({
    required TResult Function() loadData,
    required TResult Function(CategoryModel category) selectCategory,
    required TResult Function(ProductModel product) addOrUpdateProduct,
    required TResult Function(int productId) removeProduct,
    required TResult Function(String? notes) sendOrder,
  }) {
    return addOrUpdateProduct(product);
  }

  @override
  @optionalTypeArgs
  TResult? whenOrNull<TResult extends Object?>({
    TResult? Function()? loadData,
    TResult? Function(CategoryModel category)? selectCategory,
    TResult? Function(ProductModel product)? addOrUpdateProduct,
    TResult? Function(int productId)? removeProduct,
    TResult? Function(String? notes)? sendOrder,
  }) {
    return addOrUpdateProduct?.call(product);
  }

  @override
  @optionalTypeArgs
  TResult maybeWhen<TResult extends Object?>({
    TResult Function()? loadData,
    TResult Function(CategoryModel category)? selectCategory,
    TResult Function(ProductModel product)? addOrUpdateProduct,
    TResult Function(int productId)? removeProduct,
    TResult Function(String? notes)? sendOrder,
    required TResult orElse(),
  }) {
    if (addOrUpdateProduct != null) {
      return addOrUpdateProduct(product);
    }
    return orElse();
  }

  @override
  @optionalTypeArgs
  TResult map<TResult extends Object?>({
    required TResult Function(_LoadData value) loadData,
    required TResult Function(_SelectCategory value) selectCategory,
    required TResult Function(_AddOrUpdateProduct value) addOrUpdateProduct,
    required TResult Function(_RemoveProduct value) removeProduct,
    required TResult Function(_SendOrder value) sendOrder,
  }) {
    return addOrUpdateProduct(this);
  }

  @override
  @optionalTypeArgs
  TResult? mapOrNull<TResult extends Object?>({
    TResult? Function(_LoadData value)? loadData,
    TResult? Function(_SelectCategory value)? selectCategory,
    TResult? Function(_AddOrUpdateProduct value)? addOrUpdateProduct,
    TResult? Function(_RemoveProduct value)? removeProduct,
    TResult? Function(_SendOrder value)? sendOrder,
  }) {
    return addOrUpdateProduct?.call(this);
  }

  @override
  @optionalTypeArgs
  TResult maybeMap<TResult extends Object?>({
    TResult Function(_LoadData value)? loadData,
    TResult Function(_SelectCategory value)? selectCategory,
    TResult Function(_AddOrUpdateProduct value)? addOrUpdateProduct,
    TResult Function(_RemoveProduct value)? removeProduct,
    TResult Function(_SendOrder value)? sendOrder,
    required TResult orElse(),
  }) {
    if (addOrUpdateProduct != null) {
      return addOrUpdateProduct(this);
    }
    return orElse();
  }
}

abstract class _AddOrUpdateProduct implements AddOrderEvent {
  const factory _AddOrUpdateProduct(final ProductModel product) =
      _$AddOrUpdateProductImpl;

  ProductModel get product;

  /// Create a copy of AddOrderEvent
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  _$$AddOrUpdateProductImplCopyWith<_$AddOrUpdateProductImpl> get copyWith =>
      throw _privateConstructorUsedError;
}

/// @nodoc
abstract class _$$RemoveProductImplCopyWith<$Res> {
  factory _$$RemoveProductImplCopyWith(
    _$RemoveProductImpl value,
    $Res Function(_$RemoveProductImpl) then,
  ) = __$$RemoveProductImplCopyWithImpl<$Res>;
  @useResult
  $Res call({int productId});
}

/// @nodoc
class __$$RemoveProductImplCopyWithImpl<$Res>
    extends _$AddOrderEventCopyWithImpl<$Res, _$RemoveProductImpl>
    implements _$$RemoveProductImplCopyWith<$Res> {
  __$$RemoveProductImplCopyWithImpl(
    _$RemoveProductImpl _value,
    $Res Function(_$RemoveProductImpl) _then,
  ) : super(_value, _then);

  /// Create a copy of AddOrderEvent
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({Object? productId = null}) {
    return _then(
      _$RemoveProductImpl(
        null == productId
            ? _value.productId
            : productId // ignore: cast_nullable_to_non_nullable
                  as int,
      ),
    );
  }
}

/// @nodoc

class _$RemoveProductImpl implements _RemoveProduct {
  const _$RemoveProductImpl(this.productId);

  @override
  final int productId;

  @override
  String toString() {
    return 'AddOrderEvent.removeProduct(productId: $productId)';
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _$RemoveProductImpl &&
            (identical(other.productId, productId) ||
                other.productId == productId));
  }

  @override
  int get hashCode => Object.hash(runtimeType, productId);

  /// Create a copy of AddOrderEvent
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  @pragma('vm:prefer-inline')
  _$$RemoveProductImplCopyWith<_$RemoveProductImpl> get copyWith =>
      __$$RemoveProductImplCopyWithImpl<_$RemoveProductImpl>(this, _$identity);

  @override
  @optionalTypeArgs
  TResult when<TResult extends Object?>({
    required TResult Function() loadData,
    required TResult Function(CategoryModel category) selectCategory,
    required TResult Function(ProductModel product) addOrUpdateProduct,
    required TResult Function(int productId) removeProduct,
    required TResult Function(String? notes) sendOrder,
  }) {
    return removeProduct(productId);
  }

  @override
  @optionalTypeArgs
  TResult? whenOrNull<TResult extends Object?>({
    TResult? Function()? loadData,
    TResult? Function(CategoryModel category)? selectCategory,
    TResult? Function(ProductModel product)? addOrUpdateProduct,
    TResult? Function(int productId)? removeProduct,
    TResult? Function(String? notes)? sendOrder,
  }) {
    return removeProduct?.call(productId);
  }

  @override
  @optionalTypeArgs
  TResult maybeWhen<TResult extends Object?>({
    TResult Function()? loadData,
    TResult Function(CategoryModel category)? selectCategory,
    TResult Function(ProductModel product)? addOrUpdateProduct,
    TResult Function(int productId)? removeProduct,
    TResult Function(String? notes)? sendOrder,
    required TResult orElse(),
  }) {
    if (removeProduct != null) {
      return removeProduct(productId);
    }
    return orElse();
  }

  @override
  @optionalTypeArgs
  TResult map<TResult extends Object?>({
    required TResult Function(_LoadData value) loadData,
    required TResult Function(_SelectCategory value) selectCategory,
    required TResult Function(_AddOrUpdateProduct value) addOrUpdateProduct,
    required TResult Function(_RemoveProduct value) removeProduct,
    required TResult Function(_SendOrder value) sendOrder,
  }) {
    return removeProduct(this);
  }

  @override
  @optionalTypeArgs
  TResult? mapOrNull<TResult extends Object?>({
    TResult? Function(_LoadData value)? loadData,
    TResult? Function(_SelectCategory value)? selectCategory,
    TResult? Function(_AddOrUpdateProduct value)? addOrUpdateProduct,
    TResult? Function(_RemoveProduct value)? removeProduct,
    TResult? Function(_SendOrder value)? sendOrder,
  }) {
    return removeProduct?.call(this);
  }

  @override
  @optionalTypeArgs
  TResult maybeMap<TResult extends Object?>({
    TResult Function(_LoadData value)? loadData,
    TResult Function(_SelectCategory value)? selectCategory,
    TResult Function(_AddOrUpdateProduct value)? addOrUpdateProduct,
    TResult Function(_RemoveProduct value)? removeProduct,
    TResult Function(_SendOrder value)? sendOrder,
    required TResult orElse(),
  }) {
    if (removeProduct != null) {
      return removeProduct(this);
    }
    return orElse();
  }
}

abstract class _RemoveProduct implements AddOrderEvent {
  const factory _RemoveProduct(final int productId) = _$RemoveProductImpl;

  int get productId;

  /// Create a copy of AddOrderEvent
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  _$$RemoveProductImplCopyWith<_$RemoveProductImpl> get copyWith =>
      throw _privateConstructorUsedError;
}

/// @nodoc
abstract class _$$SendOrderImplCopyWith<$Res> {
  factory _$$SendOrderImplCopyWith(
    _$SendOrderImpl value,
    $Res Function(_$SendOrderImpl) then,
  ) = __$$SendOrderImplCopyWithImpl<$Res>;
  @useResult
  $Res call({String? notes});
}

/// @nodoc
class __$$SendOrderImplCopyWithImpl<$Res>
    extends _$AddOrderEventCopyWithImpl<$Res, _$SendOrderImpl>
    implements _$$SendOrderImplCopyWith<$Res> {
  __$$SendOrderImplCopyWithImpl(
    _$SendOrderImpl _value,
    $Res Function(_$SendOrderImpl) _then,
  ) : super(_value, _then);

  /// Create a copy of AddOrderEvent
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({Object? notes = freezed}) {
    return _then(
      _$SendOrderImpl(
        notes: freezed == notes
            ? _value.notes
            : notes // ignore: cast_nullable_to_non_nullable
                  as String?,
      ),
    );
  }
}

/// @nodoc

class _$SendOrderImpl implements _SendOrder {
  const _$SendOrderImpl({required this.notes});

  @override
  final String? notes;

  @override
  String toString() {
    return 'AddOrderEvent.sendOrder(notes: $notes)';
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _$SendOrderImpl &&
            (identical(other.notes, notes) || other.notes == notes));
  }

  @override
  int get hashCode => Object.hash(runtimeType, notes);

  /// Create a copy of AddOrderEvent
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  @pragma('vm:prefer-inline')
  _$$SendOrderImplCopyWith<_$SendOrderImpl> get copyWith =>
      __$$SendOrderImplCopyWithImpl<_$SendOrderImpl>(this, _$identity);

  @override
  @optionalTypeArgs
  TResult when<TResult extends Object?>({
    required TResult Function() loadData,
    required TResult Function(CategoryModel category) selectCategory,
    required TResult Function(ProductModel product) addOrUpdateProduct,
    required TResult Function(int productId) removeProduct,
    required TResult Function(String? notes) sendOrder,
  }) {
    return sendOrder(notes);
  }

  @override
  @optionalTypeArgs
  TResult? whenOrNull<TResult extends Object?>({
    TResult? Function()? loadData,
    TResult? Function(CategoryModel category)? selectCategory,
    TResult? Function(ProductModel product)? addOrUpdateProduct,
    TResult? Function(int productId)? removeProduct,
    TResult? Function(String? notes)? sendOrder,
  }) {
    return sendOrder?.call(notes);
  }

  @override
  @optionalTypeArgs
  TResult maybeWhen<TResult extends Object?>({
    TResult Function()? loadData,
    TResult Function(CategoryModel category)? selectCategory,
    TResult Function(ProductModel product)? addOrUpdateProduct,
    TResult Function(int productId)? removeProduct,
    TResult Function(String? notes)? sendOrder,
    required TResult orElse(),
  }) {
    if (sendOrder != null) {
      return sendOrder(notes);
    }
    return orElse();
  }

  @override
  @optionalTypeArgs
  TResult map<TResult extends Object?>({
    required TResult Function(_LoadData value) loadData,
    required TResult Function(_SelectCategory value) selectCategory,
    required TResult Function(_AddOrUpdateProduct value) addOrUpdateProduct,
    required TResult Function(_RemoveProduct value) removeProduct,
    required TResult Function(_SendOrder value) sendOrder,
  }) {
    return sendOrder(this);
  }

  @override
  @optionalTypeArgs
  TResult? mapOrNull<TResult extends Object?>({
    TResult? Function(_LoadData value)? loadData,
    TResult? Function(_SelectCategory value)? selectCategory,
    TResult? Function(_AddOrUpdateProduct value)? addOrUpdateProduct,
    TResult? Function(_RemoveProduct value)? removeProduct,
    TResult? Function(_SendOrder value)? sendOrder,
  }) {
    return sendOrder?.call(this);
  }

  @override
  @optionalTypeArgs
  TResult maybeMap<TResult extends Object?>({
    TResult Function(_LoadData value)? loadData,
    TResult Function(_SelectCategory value)? selectCategory,
    TResult Function(_AddOrUpdateProduct value)? addOrUpdateProduct,
    TResult Function(_RemoveProduct value)? removeProduct,
    TResult Function(_SendOrder value)? sendOrder,
    required TResult orElse(),
  }) {
    if (sendOrder != null) {
      return sendOrder(this);
    }
    return orElse();
  }
}

abstract class _SendOrder implements AddOrderEvent {
  const factory _SendOrder({required final String? notes}) = _$SendOrderImpl;

  String? get notes;

  /// Create a copy of AddOrderEvent
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  _$$SendOrderImplCopyWith<_$SendOrderImpl> get copyWith =>
      throw _privateConstructorUsedError;
}

/// @nodoc
mixin _$AddOrderStatus {
  @optionalTypeArgs
  TResult when<TResult extends Object?>({
    required TResult Function() initial,
    required TResult Function() loading,
    required TResult Function() success,
    required TResult Function() noData,
    required TResult Function(String errorMessage) serverFailure,
    required TResult Function(String errorMessage) failure,
  }) => throw _privateConstructorUsedError;
  @optionalTypeArgs
  TResult? whenOrNull<TResult extends Object?>({
    TResult? Function()? initial,
    TResult? Function()? loading,
    TResult? Function()? success,
    TResult? Function()? noData,
    TResult? Function(String errorMessage)? serverFailure,
    TResult? Function(String errorMessage)? failure,
  }) => throw _privateConstructorUsedError;
  @optionalTypeArgs
  TResult maybeWhen<TResult extends Object?>({
    TResult Function()? initial,
    TResult Function()? loading,
    TResult Function()? success,
    TResult Function()? noData,
    TResult Function(String errorMessage)? serverFailure,
    TResult Function(String errorMessage)? failure,
    required TResult orElse(),
  }) => throw _privateConstructorUsedError;
  @optionalTypeArgs
  TResult map<TResult extends Object?>({
    required TResult Function(_Initial value) initial,
    required TResult Function(_Loading value) loading,
    required TResult Function(_Success value) success,
    required TResult Function(_NoData value) noData,
    required TResult Function(_ServerFailure value) serverFailure,
    required TResult Function(_Failure value) failure,
  }) => throw _privateConstructorUsedError;
  @optionalTypeArgs
  TResult? mapOrNull<TResult extends Object?>({
    TResult? Function(_Initial value)? initial,
    TResult? Function(_Loading value)? loading,
    TResult? Function(_Success value)? success,
    TResult? Function(_NoData value)? noData,
    TResult? Function(_ServerFailure value)? serverFailure,
    TResult? Function(_Failure value)? failure,
  }) => throw _privateConstructorUsedError;
  @optionalTypeArgs
  TResult maybeMap<TResult extends Object?>({
    TResult Function(_Initial value)? initial,
    TResult Function(_Loading value)? loading,
    TResult Function(_Success value)? success,
    TResult Function(_NoData value)? noData,
    TResult Function(_ServerFailure value)? serverFailure,
    TResult Function(_Failure value)? failure,
    required TResult orElse(),
  }) => throw _privateConstructorUsedError;
}

/// @nodoc
abstract class $AddOrderStatusCopyWith<$Res> {
  factory $AddOrderStatusCopyWith(
    AddOrderStatus value,
    $Res Function(AddOrderStatus) then,
  ) = _$AddOrderStatusCopyWithImpl<$Res, AddOrderStatus>;
}

/// @nodoc
class _$AddOrderStatusCopyWithImpl<$Res, $Val extends AddOrderStatus>
    implements $AddOrderStatusCopyWith<$Res> {
  _$AddOrderStatusCopyWithImpl(this._value, this._then);

  // ignore: unused_field
  final $Val _value;
  // ignore: unused_field
  final $Res Function($Val) _then;

  /// Create a copy of AddOrderStatus
  /// with the given fields replaced by the non-null parameter values.
}

/// @nodoc
abstract class _$$InitialImplCopyWith<$Res> {
  factory _$$InitialImplCopyWith(
    _$InitialImpl value,
    $Res Function(_$InitialImpl) then,
  ) = __$$InitialImplCopyWithImpl<$Res>;
}

/// @nodoc
class __$$InitialImplCopyWithImpl<$Res>
    extends _$AddOrderStatusCopyWithImpl<$Res, _$InitialImpl>
    implements _$$InitialImplCopyWith<$Res> {
  __$$InitialImplCopyWithImpl(
    _$InitialImpl _value,
    $Res Function(_$InitialImpl) _then,
  ) : super(_value, _then);

  /// Create a copy of AddOrderStatus
  /// with the given fields replaced by the non-null parameter values.
}

/// @nodoc

class _$InitialImpl implements _Initial {
  const _$InitialImpl();

  @override
  String toString() {
    return 'AddOrderStatus.initial()';
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType && other is _$InitialImpl);
  }

  @override
  int get hashCode => runtimeType.hashCode;

  @override
  @optionalTypeArgs
  TResult when<TResult extends Object?>({
    required TResult Function() initial,
    required TResult Function() loading,
    required TResult Function() success,
    required TResult Function() noData,
    required TResult Function(String errorMessage) serverFailure,
    required TResult Function(String errorMessage) failure,
  }) {
    return initial();
  }

  @override
  @optionalTypeArgs
  TResult? whenOrNull<TResult extends Object?>({
    TResult? Function()? initial,
    TResult? Function()? loading,
    TResult? Function()? success,
    TResult? Function()? noData,
    TResult? Function(String errorMessage)? serverFailure,
    TResult? Function(String errorMessage)? failure,
  }) {
    return initial?.call();
  }

  @override
  @optionalTypeArgs
  TResult maybeWhen<TResult extends Object?>({
    TResult Function()? initial,
    TResult Function()? loading,
    TResult Function()? success,
    TResult Function()? noData,
    TResult Function(String errorMessage)? serverFailure,
    TResult Function(String errorMessage)? failure,
    required TResult orElse(),
  }) {
    if (initial != null) {
      return initial();
    }
    return orElse();
  }

  @override
  @optionalTypeArgs
  TResult map<TResult extends Object?>({
    required TResult Function(_Initial value) initial,
    required TResult Function(_Loading value) loading,
    required TResult Function(_Success value) success,
    required TResult Function(_NoData value) noData,
    required TResult Function(_ServerFailure value) serverFailure,
    required TResult Function(_Failure value) failure,
  }) {
    return initial(this);
  }

  @override
  @optionalTypeArgs
  TResult? mapOrNull<TResult extends Object?>({
    TResult? Function(_Initial value)? initial,
    TResult? Function(_Loading value)? loading,
    TResult? Function(_Success value)? success,
    TResult? Function(_NoData value)? noData,
    TResult? Function(_ServerFailure value)? serverFailure,
    TResult? Function(_Failure value)? failure,
  }) {
    return initial?.call(this);
  }

  @override
  @optionalTypeArgs
  TResult maybeMap<TResult extends Object?>({
    TResult Function(_Initial value)? initial,
    TResult Function(_Loading value)? loading,
    TResult Function(_Success value)? success,
    TResult Function(_NoData value)? noData,
    TResult Function(_ServerFailure value)? serverFailure,
    TResult Function(_Failure value)? failure,
    required TResult orElse(),
  }) {
    if (initial != null) {
      return initial(this);
    }
    return orElse();
  }
}

abstract class _Initial implements AddOrderStatus {
  const factory _Initial() = _$InitialImpl;
}

/// @nodoc
abstract class _$$LoadingImplCopyWith<$Res> {
  factory _$$LoadingImplCopyWith(
    _$LoadingImpl value,
    $Res Function(_$LoadingImpl) then,
  ) = __$$LoadingImplCopyWithImpl<$Res>;
}

/// @nodoc
class __$$LoadingImplCopyWithImpl<$Res>
    extends _$AddOrderStatusCopyWithImpl<$Res, _$LoadingImpl>
    implements _$$LoadingImplCopyWith<$Res> {
  __$$LoadingImplCopyWithImpl(
    _$LoadingImpl _value,
    $Res Function(_$LoadingImpl) _then,
  ) : super(_value, _then);

  /// Create a copy of AddOrderStatus
  /// with the given fields replaced by the non-null parameter values.
}

/// @nodoc

class _$LoadingImpl implements _Loading {
  const _$LoadingImpl();

  @override
  String toString() {
    return 'AddOrderStatus.loading()';
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType && other is _$LoadingImpl);
  }

  @override
  int get hashCode => runtimeType.hashCode;

  @override
  @optionalTypeArgs
  TResult when<TResult extends Object?>({
    required TResult Function() initial,
    required TResult Function() loading,
    required TResult Function() success,
    required TResult Function() noData,
    required TResult Function(String errorMessage) serverFailure,
    required TResult Function(String errorMessage) failure,
  }) {
    return loading();
  }

  @override
  @optionalTypeArgs
  TResult? whenOrNull<TResult extends Object?>({
    TResult? Function()? initial,
    TResult? Function()? loading,
    TResult? Function()? success,
    TResult? Function()? noData,
    TResult? Function(String errorMessage)? serverFailure,
    TResult? Function(String errorMessage)? failure,
  }) {
    return loading?.call();
  }

  @override
  @optionalTypeArgs
  TResult maybeWhen<TResult extends Object?>({
    TResult Function()? initial,
    TResult Function()? loading,
    TResult Function()? success,
    TResult Function()? noData,
    TResult Function(String errorMessage)? serverFailure,
    TResult Function(String errorMessage)? failure,
    required TResult orElse(),
  }) {
    if (loading != null) {
      return loading();
    }
    return orElse();
  }

  @override
  @optionalTypeArgs
  TResult map<TResult extends Object?>({
    required TResult Function(_Initial value) initial,
    required TResult Function(_Loading value) loading,
    required TResult Function(_Success value) success,
    required TResult Function(_NoData value) noData,
    required TResult Function(_ServerFailure value) serverFailure,
    required TResult Function(_Failure value) failure,
  }) {
    return loading(this);
  }

  @override
  @optionalTypeArgs
  TResult? mapOrNull<TResult extends Object?>({
    TResult? Function(_Initial value)? initial,
    TResult? Function(_Loading value)? loading,
    TResult? Function(_Success value)? success,
    TResult? Function(_NoData value)? noData,
    TResult? Function(_ServerFailure value)? serverFailure,
    TResult? Function(_Failure value)? failure,
  }) {
    return loading?.call(this);
  }

  @override
  @optionalTypeArgs
  TResult maybeMap<TResult extends Object?>({
    TResult Function(_Initial value)? initial,
    TResult Function(_Loading value)? loading,
    TResult Function(_Success value)? success,
    TResult Function(_NoData value)? noData,
    TResult Function(_ServerFailure value)? serverFailure,
    TResult Function(_Failure value)? failure,
    required TResult orElse(),
  }) {
    if (loading != null) {
      return loading(this);
    }
    return orElse();
  }
}

abstract class _Loading implements AddOrderStatus {
  const factory _Loading() = _$LoadingImpl;
}

/// @nodoc
abstract class _$$SuccessImplCopyWith<$Res> {
  factory _$$SuccessImplCopyWith(
    _$SuccessImpl value,
    $Res Function(_$SuccessImpl) then,
  ) = __$$SuccessImplCopyWithImpl<$Res>;
}

/// @nodoc
class __$$SuccessImplCopyWithImpl<$Res>
    extends _$AddOrderStatusCopyWithImpl<$Res, _$SuccessImpl>
    implements _$$SuccessImplCopyWith<$Res> {
  __$$SuccessImplCopyWithImpl(
    _$SuccessImpl _value,
    $Res Function(_$SuccessImpl) _then,
  ) : super(_value, _then);

  /// Create a copy of AddOrderStatus
  /// with the given fields replaced by the non-null parameter values.
}

/// @nodoc

class _$SuccessImpl implements _Success {
  const _$SuccessImpl();

  @override
  String toString() {
    return 'AddOrderStatus.success()';
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType && other is _$SuccessImpl);
  }

  @override
  int get hashCode => runtimeType.hashCode;

  @override
  @optionalTypeArgs
  TResult when<TResult extends Object?>({
    required TResult Function() initial,
    required TResult Function() loading,
    required TResult Function() success,
    required TResult Function() noData,
    required TResult Function(String errorMessage) serverFailure,
    required TResult Function(String errorMessage) failure,
  }) {
    return success();
  }

  @override
  @optionalTypeArgs
  TResult? whenOrNull<TResult extends Object?>({
    TResult? Function()? initial,
    TResult? Function()? loading,
    TResult? Function()? success,
    TResult? Function()? noData,
    TResult? Function(String errorMessage)? serverFailure,
    TResult? Function(String errorMessage)? failure,
  }) {
    return success?.call();
  }

  @override
  @optionalTypeArgs
  TResult maybeWhen<TResult extends Object?>({
    TResult Function()? initial,
    TResult Function()? loading,
    TResult Function()? success,
    TResult Function()? noData,
    TResult Function(String errorMessage)? serverFailure,
    TResult Function(String errorMessage)? failure,
    required TResult orElse(),
  }) {
    if (success != null) {
      return success();
    }
    return orElse();
  }

  @override
  @optionalTypeArgs
  TResult map<TResult extends Object?>({
    required TResult Function(_Initial value) initial,
    required TResult Function(_Loading value) loading,
    required TResult Function(_Success value) success,
    required TResult Function(_NoData value) noData,
    required TResult Function(_ServerFailure value) serverFailure,
    required TResult Function(_Failure value) failure,
  }) {
    return success(this);
  }

  @override
  @optionalTypeArgs
  TResult? mapOrNull<TResult extends Object?>({
    TResult? Function(_Initial value)? initial,
    TResult? Function(_Loading value)? loading,
    TResult? Function(_Success value)? success,
    TResult? Function(_NoData value)? noData,
    TResult? Function(_ServerFailure value)? serverFailure,
    TResult? Function(_Failure value)? failure,
  }) {
    return success?.call(this);
  }

  @override
  @optionalTypeArgs
  TResult maybeMap<TResult extends Object?>({
    TResult Function(_Initial value)? initial,
    TResult Function(_Loading value)? loading,
    TResult Function(_Success value)? success,
    TResult Function(_NoData value)? noData,
    TResult Function(_ServerFailure value)? serverFailure,
    TResult Function(_Failure value)? failure,
    required TResult orElse(),
  }) {
    if (success != null) {
      return success(this);
    }
    return orElse();
  }
}

abstract class _Success implements AddOrderStatus {
  const factory _Success() = _$SuccessImpl;
}

/// @nodoc
abstract class _$$NoDataImplCopyWith<$Res> {
  factory _$$NoDataImplCopyWith(
    _$NoDataImpl value,
    $Res Function(_$NoDataImpl) then,
  ) = __$$NoDataImplCopyWithImpl<$Res>;
}

/// @nodoc
class __$$NoDataImplCopyWithImpl<$Res>
    extends _$AddOrderStatusCopyWithImpl<$Res, _$NoDataImpl>
    implements _$$NoDataImplCopyWith<$Res> {
  __$$NoDataImplCopyWithImpl(
    _$NoDataImpl _value,
    $Res Function(_$NoDataImpl) _then,
  ) : super(_value, _then);

  /// Create a copy of AddOrderStatus
  /// with the given fields replaced by the non-null parameter values.
}

/// @nodoc

class _$NoDataImpl implements _NoData {
  const _$NoDataImpl();

  @override
  String toString() {
    return 'AddOrderStatus.noData()';
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType && other is _$NoDataImpl);
  }

  @override
  int get hashCode => runtimeType.hashCode;

  @override
  @optionalTypeArgs
  TResult when<TResult extends Object?>({
    required TResult Function() initial,
    required TResult Function() loading,
    required TResult Function() success,
    required TResult Function() noData,
    required TResult Function(String errorMessage) serverFailure,
    required TResult Function(String errorMessage) failure,
  }) {
    return noData();
  }

  @override
  @optionalTypeArgs
  TResult? whenOrNull<TResult extends Object?>({
    TResult? Function()? initial,
    TResult? Function()? loading,
    TResult? Function()? success,
    TResult? Function()? noData,
    TResult? Function(String errorMessage)? serverFailure,
    TResult? Function(String errorMessage)? failure,
  }) {
    return noData?.call();
  }

  @override
  @optionalTypeArgs
  TResult maybeWhen<TResult extends Object?>({
    TResult Function()? initial,
    TResult Function()? loading,
    TResult Function()? success,
    TResult Function()? noData,
    TResult Function(String errorMessage)? serverFailure,
    TResult Function(String errorMessage)? failure,
    required TResult orElse(),
  }) {
    if (noData != null) {
      return noData();
    }
    return orElse();
  }

  @override
  @optionalTypeArgs
  TResult map<TResult extends Object?>({
    required TResult Function(_Initial value) initial,
    required TResult Function(_Loading value) loading,
    required TResult Function(_Success value) success,
    required TResult Function(_NoData value) noData,
    required TResult Function(_ServerFailure value) serverFailure,
    required TResult Function(_Failure value) failure,
  }) {
    return noData(this);
  }

  @override
  @optionalTypeArgs
  TResult? mapOrNull<TResult extends Object?>({
    TResult? Function(_Initial value)? initial,
    TResult? Function(_Loading value)? loading,
    TResult? Function(_Success value)? success,
    TResult? Function(_NoData value)? noData,
    TResult? Function(_ServerFailure value)? serverFailure,
    TResult? Function(_Failure value)? failure,
  }) {
    return noData?.call(this);
  }

  @override
  @optionalTypeArgs
  TResult maybeMap<TResult extends Object?>({
    TResult Function(_Initial value)? initial,
    TResult Function(_Loading value)? loading,
    TResult Function(_Success value)? success,
    TResult Function(_NoData value)? noData,
    TResult Function(_ServerFailure value)? serverFailure,
    TResult Function(_Failure value)? failure,
    required TResult orElse(),
  }) {
    if (noData != null) {
      return noData(this);
    }
    return orElse();
  }
}

abstract class _NoData implements AddOrderStatus {
  const factory _NoData() = _$NoDataImpl;
}

/// @nodoc
abstract class _$$ServerFailureImplCopyWith<$Res> {
  factory _$$ServerFailureImplCopyWith(
    _$ServerFailureImpl value,
    $Res Function(_$ServerFailureImpl) then,
  ) = __$$ServerFailureImplCopyWithImpl<$Res>;
  @useResult
  $Res call({String errorMessage});
}

/// @nodoc
class __$$ServerFailureImplCopyWithImpl<$Res>
    extends _$AddOrderStatusCopyWithImpl<$Res, _$ServerFailureImpl>
    implements _$$ServerFailureImplCopyWith<$Res> {
  __$$ServerFailureImplCopyWithImpl(
    _$ServerFailureImpl _value,
    $Res Function(_$ServerFailureImpl) _then,
  ) : super(_value, _then);

  /// Create a copy of AddOrderStatus
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({Object? errorMessage = null}) {
    return _then(
      _$ServerFailureImpl(
        null == errorMessage
            ? _value.errorMessage
            : errorMessage // ignore: cast_nullable_to_non_nullable
                  as String,
      ),
    );
  }
}

/// @nodoc

class _$ServerFailureImpl implements _ServerFailure {
  const _$ServerFailureImpl(this.errorMessage);

  @override
  final String errorMessage;

  @override
  String toString() {
    return 'AddOrderStatus.serverFailure(errorMessage: $errorMessage)';
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _$ServerFailureImpl &&
            (identical(other.errorMessage, errorMessage) ||
                other.errorMessage == errorMessage));
  }

  @override
  int get hashCode => Object.hash(runtimeType, errorMessage);

  /// Create a copy of AddOrderStatus
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  @pragma('vm:prefer-inline')
  _$$ServerFailureImplCopyWith<_$ServerFailureImpl> get copyWith =>
      __$$ServerFailureImplCopyWithImpl<_$ServerFailureImpl>(this, _$identity);

  @override
  @optionalTypeArgs
  TResult when<TResult extends Object?>({
    required TResult Function() initial,
    required TResult Function() loading,
    required TResult Function() success,
    required TResult Function() noData,
    required TResult Function(String errorMessage) serverFailure,
    required TResult Function(String errorMessage) failure,
  }) {
    return serverFailure(errorMessage);
  }

  @override
  @optionalTypeArgs
  TResult? whenOrNull<TResult extends Object?>({
    TResult? Function()? initial,
    TResult? Function()? loading,
    TResult? Function()? success,
    TResult? Function()? noData,
    TResult? Function(String errorMessage)? serverFailure,
    TResult? Function(String errorMessage)? failure,
  }) {
    return serverFailure?.call(errorMessage);
  }

  @override
  @optionalTypeArgs
  TResult maybeWhen<TResult extends Object?>({
    TResult Function()? initial,
    TResult Function()? loading,
    TResult Function()? success,
    TResult Function()? noData,
    TResult Function(String errorMessage)? serverFailure,
    TResult Function(String errorMessage)? failure,
    required TResult orElse(),
  }) {
    if (serverFailure != null) {
      return serverFailure(errorMessage);
    }
    return orElse();
  }

  @override
  @optionalTypeArgs
  TResult map<TResult extends Object?>({
    required TResult Function(_Initial value) initial,
    required TResult Function(_Loading value) loading,
    required TResult Function(_Success value) success,
    required TResult Function(_NoData value) noData,
    required TResult Function(_ServerFailure value) serverFailure,
    required TResult Function(_Failure value) failure,
  }) {
    return serverFailure(this);
  }

  @override
  @optionalTypeArgs
  TResult? mapOrNull<TResult extends Object?>({
    TResult? Function(_Initial value)? initial,
    TResult? Function(_Loading value)? loading,
    TResult? Function(_Success value)? success,
    TResult? Function(_NoData value)? noData,
    TResult? Function(_ServerFailure value)? serverFailure,
    TResult? Function(_Failure value)? failure,
  }) {
    return serverFailure?.call(this);
  }

  @override
  @optionalTypeArgs
  TResult maybeMap<TResult extends Object?>({
    TResult Function(_Initial value)? initial,
    TResult Function(_Loading value)? loading,
    TResult Function(_Success value)? success,
    TResult Function(_NoData value)? noData,
    TResult Function(_ServerFailure value)? serverFailure,
    TResult Function(_Failure value)? failure,
    required TResult orElse(),
  }) {
    if (serverFailure != null) {
      return serverFailure(this);
    }
    return orElse();
  }
}

abstract class _ServerFailure implements AddOrderStatus {
  const factory _ServerFailure(final String errorMessage) = _$ServerFailureImpl;

  String get errorMessage;

  /// Create a copy of AddOrderStatus
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  _$$ServerFailureImplCopyWith<_$ServerFailureImpl> get copyWith =>
      throw _privateConstructorUsedError;
}

/// @nodoc
abstract class _$$FailureImplCopyWith<$Res> {
  factory _$$FailureImplCopyWith(
    _$FailureImpl value,
    $Res Function(_$FailureImpl) then,
  ) = __$$FailureImplCopyWithImpl<$Res>;
  @useResult
  $Res call({String errorMessage});
}

/// @nodoc
class __$$FailureImplCopyWithImpl<$Res>
    extends _$AddOrderStatusCopyWithImpl<$Res, _$FailureImpl>
    implements _$$FailureImplCopyWith<$Res> {
  __$$FailureImplCopyWithImpl(
    _$FailureImpl _value,
    $Res Function(_$FailureImpl) _then,
  ) : super(_value, _then);

  /// Create a copy of AddOrderStatus
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({Object? errorMessage = null}) {
    return _then(
      _$FailureImpl(
        null == errorMessage
            ? _value.errorMessage
            : errorMessage // ignore: cast_nullable_to_non_nullable
                  as String,
      ),
    );
  }
}

/// @nodoc

class _$FailureImpl implements _Failure {
  const _$FailureImpl(this.errorMessage);

  @override
  final String errorMessage;

  @override
  String toString() {
    return 'AddOrderStatus.failure(errorMessage: $errorMessage)';
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _$FailureImpl &&
            (identical(other.errorMessage, errorMessage) ||
                other.errorMessage == errorMessage));
  }

  @override
  int get hashCode => Object.hash(runtimeType, errorMessage);

  /// Create a copy of AddOrderStatus
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  @pragma('vm:prefer-inline')
  _$$FailureImplCopyWith<_$FailureImpl> get copyWith =>
      __$$FailureImplCopyWithImpl<_$FailureImpl>(this, _$identity);

  @override
  @optionalTypeArgs
  TResult when<TResult extends Object?>({
    required TResult Function() initial,
    required TResult Function() loading,
    required TResult Function() success,
    required TResult Function() noData,
    required TResult Function(String errorMessage) serverFailure,
    required TResult Function(String errorMessage) failure,
  }) {
    return failure(errorMessage);
  }

  @override
  @optionalTypeArgs
  TResult? whenOrNull<TResult extends Object?>({
    TResult? Function()? initial,
    TResult? Function()? loading,
    TResult? Function()? success,
    TResult? Function()? noData,
    TResult? Function(String errorMessage)? serverFailure,
    TResult? Function(String errorMessage)? failure,
  }) {
    return failure?.call(errorMessage);
  }

  @override
  @optionalTypeArgs
  TResult maybeWhen<TResult extends Object?>({
    TResult Function()? initial,
    TResult Function()? loading,
    TResult Function()? success,
    TResult Function()? noData,
    TResult Function(String errorMessage)? serverFailure,
    TResult Function(String errorMessage)? failure,
    required TResult orElse(),
  }) {
    if (failure != null) {
      return failure(errorMessage);
    }
    return orElse();
  }

  @override
  @optionalTypeArgs
  TResult map<TResult extends Object?>({
    required TResult Function(_Initial value) initial,
    required TResult Function(_Loading value) loading,
    required TResult Function(_Success value) success,
    required TResult Function(_NoData value) noData,
    required TResult Function(_ServerFailure value) serverFailure,
    required TResult Function(_Failure value) failure,
  }) {
    return failure(this);
  }

  @override
  @optionalTypeArgs
  TResult? mapOrNull<TResult extends Object?>({
    TResult? Function(_Initial value)? initial,
    TResult? Function(_Loading value)? loading,
    TResult? Function(_Success value)? success,
    TResult? Function(_NoData value)? noData,
    TResult? Function(_ServerFailure value)? serverFailure,
    TResult? Function(_Failure value)? failure,
  }) {
    return failure?.call(this);
  }

  @override
  @optionalTypeArgs
  TResult maybeMap<TResult extends Object?>({
    TResult Function(_Initial value)? initial,
    TResult Function(_Loading value)? loading,
    TResult Function(_Success value)? success,
    TResult Function(_NoData value)? noData,
    TResult Function(_ServerFailure value)? serverFailure,
    TResult Function(_Failure value)? failure,
    required TResult orElse(),
  }) {
    if (failure != null) {
      return failure(this);
    }
    return orElse();
  }
}

abstract class _Failure implements AddOrderStatus {
  const factory _Failure(final String errorMessage) = _$FailureImpl;

  String get errorMessage;

  /// Create a copy of AddOrderStatus
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  _$$FailureImplCopyWith<_$FailureImpl> get copyWith =>
      throw _privateConstructorUsedError;
}

/// @nodoc
mixin _$AddOrderState {
  AddOrderStatus get status => throw _privateConstructorUsedError;
  List<ProductModel> get products => throw _privateConstructorUsedError;
  List<CategoryModel> get categories => throw _privateConstructorUsedError;
  int get selectedCategoryId => throw _privateConstructorUsedError;
  List<ProductModel> get filteredProducts =>
      throw _privateConstructorUsedError; // قائمة لتخزين المنتجات المختارة للطلب
  List<Map<String, dynamic>> get selectedItems =>
      throw _privateConstructorUsedError; // إجمالي السعر التقديري بالريال السعودي
  double get totalEstimatedPrice => throw _privateConstructorUsedError;

  /// Create a copy of AddOrderState
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  $AddOrderStateCopyWith<AddOrderState> get copyWith =>
      throw _privateConstructorUsedError;
}

/// @nodoc
abstract class $AddOrderStateCopyWith<$Res> {
  factory $AddOrderStateCopyWith(
    AddOrderState value,
    $Res Function(AddOrderState) then,
  ) = _$AddOrderStateCopyWithImpl<$Res, AddOrderState>;
  @useResult
  $Res call({
    AddOrderStatus status,
    List<ProductModel> products,
    List<CategoryModel> categories,
    int selectedCategoryId,
    List<ProductModel> filteredProducts,
    List<Map<String, dynamic>> selectedItems,
    double totalEstimatedPrice,
  });

  $AddOrderStatusCopyWith<$Res> get status;
}

/// @nodoc
class _$AddOrderStateCopyWithImpl<$Res, $Val extends AddOrderState>
    implements $AddOrderStateCopyWith<$Res> {
  _$AddOrderStateCopyWithImpl(this._value, this._then);

  // ignore: unused_field
  final $Val _value;
  // ignore: unused_field
  final $Res Function($Val) _then;

  /// Create a copy of AddOrderState
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? status = null,
    Object? products = null,
    Object? categories = null,
    Object? selectedCategoryId = null,
    Object? filteredProducts = null,
    Object? selectedItems = null,
    Object? totalEstimatedPrice = null,
  }) {
    return _then(
      _value.copyWith(
            status: null == status
                ? _value.status
                : status // ignore: cast_nullable_to_non_nullable
                      as AddOrderStatus,
            products: null == products
                ? _value.products
                : products // ignore: cast_nullable_to_non_nullable
                      as List<ProductModel>,
            categories: null == categories
                ? _value.categories
                : categories // ignore: cast_nullable_to_non_nullable
                      as List<CategoryModel>,
            selectedCategoryId: null == selectedCategoryId
                ? _value.selectedCategoryId
                : selectedCategoryId // ignore: cast_nullable_to_non_nullable
                      as int,
            filteredProducts: null == filteredProducts
                ? _value.filteredProducts
                : filteredProducts // ignore: cast_nullable_to_non_nullable
                      as List<ProductModel>,
            selectedItems: null == selectedItems
                ? _value.selectedItems
                : selectedItems // ignore: cast_nullable_to_non_nullable
                      as List<Map<String, dynamic>>,
            totalEstimatedPrice: null == totalEstimatedPrice
                ? _value.totalEstimatedPrice
                : totalEstimatedPrice // ignore: cast_nullable_to_non_nullable
                      as double,
          )
          as $Val,
    );
  }

  /// Create a copy of AddOrderState
  /// with the given fields replaced by the non-null parameter values.
  @override
  @pragma('vm:prefer-inline')
  $AddOrderStatusCopyWith<$Res> get status {
    return $AddOrderStatusCopyWith<$Res>(_value.status, (value) {
      return _then(_value.copyWith(status: value) as $Val);
    });
  }
}

/// @nodoc
abstract class _$$AddOrderStateImplCopyWith<$Res>
    implements $AddOrderStateCopyWith<$Res> {
  factory _$$AddOrderStateImplCopyWith(
    _$AddOrderStateImpl value,
    $Res Function(_$AddOrderStateImpl) then,
  ) = __$$AddOrderStateImplCopyWithImpl<$Res>;
  @override
  @useResult
  $Res call({
    AddOrderStatus status,
    List<ProductModel> products,
    List<CategoryModel> categories,
    int selectedCategoryId,
    List<ProductModel> filteredProducts,
    List<Map<String, dynamic>> selectedItems,
    double totalEstimatedPrice,
  });

  @override
  $AddOrderStatusCopyWith<$Res> get status;
}

/// @nodoc
class __$$AddOrderStateImplCopyWithImpl<$Res>
    extends _$AddOrderStateCopyWithImpl<$Res, _$AddOrderStateImpl>
    implements _$$AddOrderStateImplCopyWith<$Res> {
  __$$AddOrderStateImplCopyWithImpl(
    _$AddOrderStateImpl _value,
    $Res Function(_$AddOrderStateImpl) _then,
  ) : super(_value, _then);

  /// Create a copy of AddOrderState
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? status = null,
    Object? products = null,
    Object? categories = null,
    Object? selectedCategoryId = null,
    Object? filteredProducts = null,
    Object? selectedItems = null,
    Object? totalEstimatedPrice = null,
  }) {
    return _then(
      _$AddOrderStateImpl(
        status: null == status
            ? _value.status
            : status // ignore: cast_nullable_to_non_nullable
                  as AddOrderStatus,
        products: null == products
            ? _value._products
            : products // ignore: cast_nullable_to_non_nullable
                  as List<ProductModel>,
        categories: null == categories
            ? _value._categories
            : categories // ignore: cast_nullable_to_non_nullable
                  as List<CategoryModel>,
        selectedCategoryId: null == selectedCategoryId
            ? _value.selectedCategoryId
            : selectedCategoryId // ignore: cast_nullable_to_non_nullable
                  as int,
        filteredProducts: null == filteredProducts
            ? _value._filteredProducts
            : filteredProducts // ignore: cast_nullable_to_non_nullable
                  as List<ProductModel>,
        selectedItems: null == selectedItems
            ? _value._selectedItems
            : selectedItems // ignore: cast_nullable_to_non_nullable
                  as List<Map<String, dynamic>>,
        totalEstimatedPrice: null == totalEstimatedPrice
            ? _value.totalEstimatedPrice
            : totalEstimatedPrice // ignore: cast_nullable_to_non_nullable
                  as double,
      ),
    );
  }
}

/// @nodoc

class _$AddOrderStateImpl implements _AddOrderState {
  const _$AddOrderStateImpl({
    this.status = const AddOrderStatus.initial(),
    final List<ProductModel> products = const [],
    final List<CategoryModel> categories = const [],
    this.selectedCategoryId = 0,
    final List<ProductModel> filteredProducts = const [],
    final List<Map<String, dynamic>> selectedItems = const [],
    this.totalEstimatedPrice = 0.0,
  }) : _products = products,
       _categories = categories,
       _filteredProducts = filteredProducts,
       _selectedItems = selectedItems;

  @override
  @JsonKey()
  final AddOrderStatus status;
  final List<ProductModel> _products;
  @override
  @JsonKey()
  List<ProductModel> get products {
    if (_products is EqualUnmodifiableListView) return _products;
    // ignore: implicit_dynamic_type
    return EqualUnmodifiableListView(_products);
  }

  final List<CategoryModel> _categories;
  @override
  @JsonKey()
  List<CategoryModel> get categories {
    if (_categories is EqualUnmodifiableListView) return _categories;
    // ignore: implicit_dynamic_type
    return EqualUnmodifiableListView(_categories);
  }

  @override
  @JsonKey()
  final int selectedCategoryId;
  final List<ProductModel> _filteredProducts;
  @override
  @JsonKey()
  List<ProductModel> get filteredProducts {
    if (_filteredProducts is EqualUnmodifiableListView)
      return _filteredProducts;
    // ignore: implicit_dynamic_type
    return EqualUnmodifiableListView(_filteredProducts);
  }

  // قائمة لتخزين المنتجات المختارة للطلب
  final List<Map<String, dynamic>> _selectedItems;
  // قائمة لتخزين المنتجات المختارة للطلب
  @override
  @JsonKey()
  List<Map<String, dynamic>> get selectedItems {
    if (_selectedItems is EqualUnmodifiableListView) return _selectedItems;
    // ignore: implicit_dynamic_type
    return EqualUnmodifiableListView(_selectedItems);
  }

  // إجمالي السعر التقديري بالريال السعودي
  @override
  @JsonKey()
  final double totalEstimatedPrice;

  @override
  String toString() {
    return 'AddOrderState(status: $status, products: $products, categories: $categories, selectedCategoryId: $selectedCategoryId, filteredProducts: $filteredProducts, selectedItems: $selectedItems, totalEstimatedPrice: $totalEstimatedPrice)';
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _$AddOrderStateImpl &&
            (identical(other.status, status) || other.status == status) &&
            const DeepCollectionEquality().equals(other._products, _products) &&
            const DeepCollectionEquality().equals(
              other._categories,
              _categories,
            ) &&
            (identical(other.selectedCategoryId, selectedCategoryId) ||
                other.selectedCategoryId == selectedCategoryId) &&
            const DeepCollectionEquality().equals(
              other._filteredProducts,
              _filteredProducts,
            ) &&
            const DeepCollectionEquality().equals(
              other._selectedItems,
              _selectedItems,
            ) &&
            (identical(other.totalEstimatedPrice, totalEstimatedPrice) ||
                other.totalEstimatedPrice == totalEstimatedPrice));
  }

  @override
  int get hashCode => Object.hash(
    runtimeType,
    status,
    const DeepCollectionEquality().hash(_products),
    const DeepCollectionEquality().hash(_categories),
    selectedCategoryId,
    const DeepCollectionEquality().hash(_filteredProducts),
    const DeepCollectionEquality().hash(_selectedItems),
    totalEstimatedPrice,
  );

  /// Create a copy of AddOrderState
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  @pragma('vm:prefer-inline')
  _$$AddOrderStateImplCopyWith<_$AddOrderStateImpl> get copyWith =>
      __$$AddOrderStateImplCopyWithImpl<_$AddOrderStateImpl>(this, _$identity);
}

abstract class _AddOrderState implements AddOrderState {
  const factory _AddOrderState({
    final AddOrderStatus status,
    final List<ProductModel> products,
    final List<CategoryModel> categories,
    final int selectedCategoryId,
    final List<ProductModel> filteredProducts,
    final List<Map<String, dynamic>> selectedItems,
    final double totalEstimatedPrice,
  }) = _$AddOrderStateImpl;

  @override
  AddOrderStatus get status;
  @override
  List<ProductModel> get products;
  @override
  List<CategoryModel> get categories;
  @override
  int get selectedCategoryId;
  @override
  List<ProductModel> get filteredProducts; // قائمة لتخزين المنتجات المختارة للطلب
  @override
  List<Map<String, dynamic>> get selectedItems; // إجمالي السعر التقديري بالريال السعودي
  @override
  double get totalEstimatedPrice;

  /// Create a copy of AddOrderState
  /// with the given fields replaced by the non-null parameter values.
  @override
  @JsonKey(includeFromJson: false, includeToJson: false)
  _$$AddOrderStateImplCopyWith<_$AddOrderStateImpl> get copyWith =>
      throw _privateConstructorUsedError;
}
