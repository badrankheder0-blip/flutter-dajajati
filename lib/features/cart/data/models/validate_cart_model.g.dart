// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'validate_cart_model.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

ValidateCartModel _$ValidateCartModelFromJson(Map<String, dynamic> json) =>
    ValidateCartModel(
      isValid: json['isValid'] as bool?,
      warnings: (json['warnings'] as List<dynamic>?)
          ?.map((e) => e as String)
          .toList(),
    );

Map<String, dynamic> _$ValidateCartModelToJson(ValidateCartModel instance) =>
    <String, dynamic>{
      'isValid': instance.isValid,
      'warnings': instance.warnings,
    };
