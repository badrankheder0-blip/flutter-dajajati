import 'package:dajajati/features/home/domain/entities/branch_entity.dart';
import 'package:dajajati/features/home/domain/entities/category_entity.dart';

class BranchDetailsEntity {
  final BranchEntity branch;
  final List<CategoryEntity> categories;

  BranchDetailsEntity({required this.branch, required this.categories});
}
