import 'package:dajajati/features/address/data/models/address_model.dart';
import 'package:dajajati/features/address/domain/entities/address_entity.dart';

extension AddressMapper on AddressModel? {
  AddressEntity toDomain() {
    return AddressEntity(
      id: this?.id ?? 0,
      userId: this?.userId ?? '',
      name: this?.name ?? '',
      area: this?.area ?? '',
      street: this?.street ?? '',
      buildingNumber: this?.buildingNumber ?? '',
      details: this?.details ?? '',
      latitude: this?.latitude ?? '',
      longitude: this?.longitude ?? '',
      isDefault: this?.isDefault ?? false,
    );
  }
}
