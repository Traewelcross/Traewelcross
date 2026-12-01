// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'christmas_config.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

ChristmasConfig _$ChristmasConfigFromJson(Map<String, dynamic> json) =>
    ChristmasConfig()
      ..jollyLevel =
          $enumDecodeNullable(_$JollynessLevelEnumMap, json['jollyLevel']) ??
          JollynessLevel.regularJolly
      ..hideStartupMessage = json['hideStartupMessage'] as bool? ?? false;

Map<String, dynamic> _$ChristmasConfigToJson(ChristmasConfig instance) =>
    <String, dynamic>{
      'jollyLevel': _$JollynessLevelEnumMap[instance.jollyLevel]!,
      'hideStartupMessage': instance.hideStartupMessage,
    };

const _$JollynessLevelEnumMap = {
  JollynessLevel.grinch: 'grinch',
  JollynessLevel.regularJolly: 'regularJolly',
  JollynessLevel.superJolly: 'superJolly',
};
