// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'appearance_config.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

AppearanceConfig _$AppearanceConfigFromJson(Map<String, dynamic> json) =>
    AppearanceConfig()
      ..useSystemAccent = json['useSystemAccent'] as bool? ?? true
      ..accentColor = _$JsonConverterFromJson<int, Color>(
        json['accentColor'],
        const ColorConverter().fromJson,
      )
      ..themeMode =
          $enumDecodeNullable(_$ThemeModeEnumMap, json['themeMode']) ??
          ThemeMode.system
      ..customLineIcons = json['customLineIcons'] as bool? ?? true
      ..lastLineIconUpdate = json['lastLineIconUpdate'] == null
          ? null
          : DateTime.parse(json['lastLineIconUpdate'] as String)
      ..mapType =
          $enumDecodeNullable(_$MapTypeEnumEnumMap, json['mapType']) ??
          MapTypeEnum.standard
      ..fontFam = json['fontFam'] as String? ?? 'Outfit'
      ..prideModePreference = json['prideModePreference'] as bool? ?? false
      ..routeColorColorScheme = json['routeColorColorScheme'] as bool? ?? false
      ..showPredictedPosition = json['showPredictedPosition'] as bool? ?? false
      ..customPrideFlags = json['customPrideFlags'] == null
          ? {}
          : const MapStringIterableColorConverter().fromJson(
              json['customPrideFlags'] as Map<String, dynamic>,
            )
      ..selectedPrideFlags =
          (json['selectedPrideFlags'] as List<dynamic>?)
              ?.map((e) => e as String)
              .toList() ??
          []
      ..blackerBlack = json['blackerBlack'] as bool? ?? false;

Map<String, dynamic> _$AppearanceConfigToJson(AppearanceConfig instance) =>
    <String, dynamic>{
      'useSystemAccent': instance.useSystemAccent,
      'accentColor': _$JsonConverterToJson<int, Color>(
        instance.accentColor,
        const ColorConverter().toJson,
      ),
      'themeMode': _$ThemeModeEnumMap[instance.themeMode]!,
      'customLineIcons': instance.customLineIcons,
      'lastLineIconUpdate': instance.lastLineIconUpdate?.toIso8601String(),
      'mapType': _$MapTypeEnumEnumMap[instance.mapType]!,
      'fontFam': instance.fontFam,
      'prideModePreference': instance.prideModePreference,
      'routeColorColorScheme': instance.routeColorColorScheme,
      'showPredictedPosition': instance.showPredictedPosition,
      'customPrideFlags': const MapStringIterableColorConverter().toJson(
        instance.customPrideFlags,
      ),
      'selectedPrideFlags': instance.selectedPrideFlags,
      'blackerBlack': instance.blackerBlack,
    };

Value? _$JsonConverterFromJson<Json, Value>(
  Object? json,
  Value? Function(Json json) fromJson,
) => json == null ? null : fromJson(json as Json);

const _$ThemeModeEnumMap = {
  ThemeMode.system: 'system',
  ThemeMode.light: 'light',
  ThemeMode.dark: 'dark',
};

const _$MapTypeEnumEnumMap = {
  MapTypeEnum.standard: 'standard',
  MapTypeEnum.signals: 'signals',
  MapTypeEnum.maxSpeed: 'maxSpeed',
};

Json? _$JsonConverterToJson<Json, Value>(
  Value? value,
  Json? Function(Value value) toJson,
) => value == null ? null : toJson(value);
