enum DiscountType { percentage, amount }

extension DiscountTypeExtension on String? {
  DiscountType toDomain() {
    switch (this?.toLowerCase()) {
      case 'percentage':
        return DiscountType.percentage;
      default:
        return DiscountType.amount;
    }
  }
}
