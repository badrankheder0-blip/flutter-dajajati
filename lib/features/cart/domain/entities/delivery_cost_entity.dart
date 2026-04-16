class DeliveryCostEntity {
  final bool inZone;
  final int branchId;
  final String branchName;
  final int zoneId;
  final String zoneName;
  final num deliveryFee;
  final num estimatedDeliveryTimeMinutes;
  final num distanceKm;
  final String message;

  DeliveryCostEntity({
    required this.inZone,
    required this.branchId,
    required this.branchName,
    required this.zoneId,
    required this.zoneName,
    required this.deliveryFee,
    required this.estimatedDeliveryTimeMinutes,
    required this.distanceKm,
    required this.message,
  });
}
