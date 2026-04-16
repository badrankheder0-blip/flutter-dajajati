import 'package:dajajati/features/home/domain/entities/product_entity.dart';

class CartProductModel {
  final ProductEntity product;
  final int qty;
  final List<ProductOptionEntity> selectedOption;
  final String? note;

  CartProductModel({
    required this.product,
    required this.selectedOption,
    required this.qty,
    this.note,
  });

  CartProductModel copyWith({
    ProductEntity? product,
    int? qty,
    List<ProductOptionEntity>? selectedOption,
    String? note,
  }) {
    return CartProductModel(
      product: product ?? this.product,
      qty: qty ?? this.qty,
      selectedOption: selectedOption ?? this.selectedOption,
      note: note ?? this.note,
    );
  }
}
