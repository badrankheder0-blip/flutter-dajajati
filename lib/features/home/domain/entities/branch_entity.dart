import 'package:dajajati/features/home/data/enum/branch_status.dart';

class BranchEntity {
  final int id;
  final String name;
  final String address;
  final String location;
  final String image;
  final String latitude;
  final String longitude;
  final String phone;
  final bool isCongested;
  final num congestionExtraMinutes;
  final bool isOpen;
  final String imageUrl;
  final BranchStatus status;

  BranchEntity({
    required this.id,
    required this.name,
    required this.address,
    required this.location,
    required this.image,
    required this.latitude,
    required this.longitude,
    required this.phone,
    required this.isCongested,
    required this.congestionExtraMinutes,
    required this.isOpen,
    required this.imageUrl,
    required this.status,
  });
}
