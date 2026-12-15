// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'behavior_config.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

BehaviorConfig _$BehaviorConfigFromJson(
  Map<String, dynamic> json,
) => BehaviorConfig()
  ..overrideOnTimeTap = json['overrideOnTimeTap'] as bool? ?? true
  ..delaySystemTimeOverride =
      (json['delaySystemTimeOverride'] as num?)?.toInt() ?? -1
  ..confirmDelete = json['confirmDelete'] as bool? ?? true
  ..hideManualOnTimeOverride = json['hideManualOnTimeOverride'] as bool? ?? true
  ..defaultStatusText = json['defaultStatusText'] as String?
  ..volumeBtnCtrl = json['volumeBtnCtrl'] as bool? ?? false
  ..volumeBtnCtrlShowIndicator =
      json['volumeBtnCtrlShowIndicator'] as bool? ?? true
  ..showAltDepartureStops = json['showAltDepartureStops'] as bool? ?? true
  ..stopSearchRadius = (json['stopSearchRadius'] as num?)?.toInt() ?? 500
  ..showActiveRideCard = json['showActiveRideCard'] as bool? ?? true
  ..multiAccountSupport = json['multiAccountSupport'] as bool? ?? false
  ..systemTimeDeviation = (json['systemTimeDeviation'] as num?)?.toInt() ?? -3
  ..hideTicketButton = json['hideTicketButton'] as bool? ?? false
  ..showLikeButtonForOwnRides =
      json['showLikeButtonForOwnRides'] as bool? ?? true
  ..shareBehavior =
      $enumDecodeNullable(_$ShareBehaviorEnumMap, json['shareBehavior']) ??
      ShareBehavior.ask;

Map<String, dynamic> _$BehaviorConfigToJson(BehaviorConfig instance) =>
    <String, dynamic>{
      'overrideOnTimeTap': instance.overrideOnTimeTap,
      'delaySystemTimeOverride': instance.delaySystemTimeOverride,
      'confirmDelete': instance.confirmDelete,
      'hideManualOnTimeOverride': instance.hideManualOnTimeOverride,
      'defaultStatusText': instance.defaultStatusText,
      'volumeBtnCtrl': instance.volumeBtnCtrl,
      'volumeBtnCtrlShowIndicator': instance.volumeBtnCtrlShowIndicator,
      'showAltDepartureStops': instance.showAltDepartureStops,
      'stopSearchRadius': instance.stopSearchRadius,
      'showActiveRideCard': instance.showActiveRideCard,
      'multiAccountSupport': instance.multiAccountSupport,
      'systemTimeDeviation': instance.systemTimeDeviation,
      'hideTicketButton': instance.hideTicketButton,
      'showLikeButtonForOwnRides': instance.showLikeButtonForOwnRides,
      'shareBehavior': _$ShareBehaviorEnumMap[instance.shareBehavior]!,
    };

const _$ShareBehaviorEnumMap = {
  ShareBehavior.image: 'image',
  ShareBehavior.text: 'text',
  ShareBehavior.ask: 'ask',
};
