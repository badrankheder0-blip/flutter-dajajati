import '../../data/enum/offer_type.dart';

class OfferEntity {
  final int id;
  final OfferType type;
  final String name;
  final String description;
  final String sliderImage;
  final String startDate;
  final String endDate;
  final String notificationText;
  final bool active;
  final List<int> productIds;
  final List<int> categoryIds;
  final int buyQuantity;
  final int getQuantity;
  final List<int> bundleProducts;
  final String startTime;
  final String endTime;
  final List<int> daysOfWeek;
  final String createdAt;
  final String updatedAt;
  final num priceBefore;
  final num priceAfter;

  OfferEntity({
    required this.id,
    required this.type,
    required this.name,
    required this.description,
    required this.sliderImage,
    required this.startDate,
    required this.endDate,
    required this.notificationText,
    required this.active,
    required this.productIds,
    required this.categoryIds,
    required this.buyQuantity,
    required this.getQuantity,
    required this.bundleProducts,
    required this.startTime,
    required this.endTime,
    required this.daysOfWeek,
    required this.createdAt,
    required this.updatedAt,
    required this.priceBefore,
    required this.priceAfter,
  });
}
