import 'package:dajajati/features/home/domain/entities/product_entity.dart';

class CategoryEntity {
  final int id;
  final String name;
  final String description;
  final String icon;
  final String iconUrl;
  final List<ProductEntity> products;

  CategoryEntity({
    required this.id,
    required this.name,
    required this.description,
    required this.icon,
    required this.iconUrl,
    required this.products,
  });
}
