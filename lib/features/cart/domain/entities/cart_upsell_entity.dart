import 'package:dajajati/features/home/domain/entities/product_entity.dart';

class CartUpsellEntity {
  final int id;
  final int productId;
  final ProductEntity product;
  final String description;
  final String introductoryText;
  final int priority;
  final int virtualQuantity;

  CartUpsellEntity({
    required this.id,
    required this.productId,
    required this.product,
    required this.description,
    required this.introductoryText,
    required this.priority,
    required this.virtualQuantity,
  });

  CartUpsellEntity copyWith({
    int? id,
    int? productId,
    ProductEntity? product,
    String? description,
    String? introductoryText,
    int? priority,
    int? virtualQuantity,
  }) {
    return CartUpsellEntity(
      id: id ?? this.id,
      productId: productId ?? this.productId,
      product: product ?? this.product,
      description: description ?? this.description,
      introductoryText: introductoryText ?? this.introductoryText,
      priority: priority ?? this.priority,
      virtualQuantity: virtualQuantity ?? this.virtualQuantity,
    );
  }
}
