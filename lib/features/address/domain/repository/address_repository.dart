import 'package:dajajati/app/core/function/function.dart';
import 'package:dajajati/features/address/data/apis/address_apis.dart';
import 'package:dajajati/features/address/data/mapper/address_mapper.dart';
import 'package:dajajati/features/address/data/params/address_params.dart';
import 'package:dajajati/features/address/domain/entities/address_entity.dart';
import 'package:get/get.dart';

abstract class AddressRepository {
  Future<void> addNewAddress({required AddressParams params});

  Future<void> deleteAddress({required int params});

  Future<List<AddressEntity>> getMyAddress();
}

class AddressRepositoryImpl extends AddressRepository {
  final _addressApis = Get.find<AddressApis>();

  @override
  Future<void> addNewAddress({required AddressParams params}) async {
    return await handleRepoData(() async {
      await _addressApis.addNewAddress(params: params);
    });
  }

  @override
  Future<void> deleteAddress({required int params}) async {
    return await handleRepoData(() async {
      await _addressApis.deleteAddress(params: params);
    });
  }

  @override
  Future<List<AddressEntity>> getMyAddress() async {
    return await handleRepoData(() async {
      final response = await _addressApis.getMyAddress();
      return response?.map((e) => e.toDomain()).toList() ?? [];
    });
  }
}
