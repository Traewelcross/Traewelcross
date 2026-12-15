import 'dart:io';

import 'package:material_ui/material_ui.dart';
import 'package:flutter/services.dart';
import 'package:json_annotation/json_annotation.dart';
import 'package:traewelcross/enums/share_behavior.dart';

part 'behavior_config.g.dart';

@JsonSerializable()
class BehaviorConfig with ChangeNotifier {
  BehaviorConfig();
  factory BehaviorConfig.fromJson(Map<String, dynamic> json) =>
      _$BehaviorConfigFromJson(json);
  Map<String, dynamic> toJson() => _$BehaviorConfigToJson(this);

  /// If the timestamp in ride_view_quick.dart is pressed, should the time be overwritten or select_connection.dart for the appropriate timestamp and station?
  bool _overrideOnTimeTap = true;
  @JsonKey(defaultValue: true)
  bool get overrideOnTimeTap => _overrideOnTimeTap;
  set overrideOnTimeTap(bool value) {
    _overrideOnTimeTap = value;
    notifyListeners();
  }

  /// If overrideOnTimeTap is active, this is the delay needed to not display system time but planned time instead
  /// Example:
  /// Departure: 10:15; System time: 10:20; Delay: 15 min -> If Timestamp is tapped, system time will be prefilled
  /// If System time were 10:40 though, instead of system time, planned time is used instead
  /// Can be disabled by setting to a negative value
  /// disabled by default
  int _delaySystemTimeOverride = -1;
  @JsonKey(defaultValue: -1)
  int get delaySystemTimeOverride => _delaySystemTimeOverride;
  set delaySystemTimeOverride(int val) {
    _delaySystemTimeOverride = val;
    notifyListeners();
  }

  /// Confirm deletion?
  bool _confirmDelete = true;
  @JsonKey(defaultValue: true)
  bool get confirmDelete => _confirmDelete;
  set confirmDelete(bool value) {
    _confirmDelete = value;
    notifyListeners();
  }

  /// If the planned time differs from the actual time provided by the API BUT the override equals the planned time, the override shouldn't be displayed.
  /// This seems to be the behavior on the official traewelling.de site
  /// If active, override will be hidden if: manual = planned (api) ≠ real (api)
  bool _hideManualOnTimeOverride = true;
  @JsonKey(defaultValue: true)
  bool get hideManualOnTimeOverride => _hideManualOnTimeOverride;
  set hideManualOnTimeOverride(bool value) {
    _hideManualOnTimeOverride = value;
    notifyListeners();
  }

  String? _defaultStatusText;
  @JsonKey(defaultValue: null)
  String? get defaultStatusText => _defaultStatusText;
  set defaultStatusText(String? value) {
    _defaultStatusText = value;
    notifyListeners();
  }

  static const _volChan = MethodChannel("volume");

  /// Can the user control the App via the volume buttons
  /// Experimental!
  bool _volumeBtnCtrl = false;
  @JsonKey(defaultValue: false)
  bool get volumeBtnCtrl => _volumeBtnCtrl;
  set volumeBtnCtrl(bool val) {
    _volumeBtnCtrl = val;
    if (Platform.isAndroid) {
      _volChan.invokeMethod("setOverrideStatus", {"val": val});
    }
    notifyListeners();
  }

  bool _volumeBtnCtrlShowIndicator = true;
  @JsonKey(defaultValue: true)
  bool get volumeBtnCtrlShowIndicator => _volumeBtnCtrlShowIndicator;
  set volumeBtnCtrlShowIndicator(bool val) {
    _volumeBtnCtrlShowIndicator = val;
    notifyListeners();
  }

  bool get showVolBtnIndicator => _volumeBtnCtrl && _volumeBtnCtrlShowIndicator;

  bool _showAltDepartureStops = true;
  @JsonKey(defaultValue: true)
  bool get showAltDepartureStops => _showAltDepartureStops;
  set showAltDepartureStops(bool val) {
    _showAltDepartureStops = val;
    notifyListeners();
  }

  int _stopSearchRadius = 500;
  @JsonKey(defaultValue: 500)
  int get stopSearchRadius => _stopSearchRadius;
  set stopSearchRadius(int val) {
    _stopSearchRadius = val;
    notifyListeners();
  }

  bool _showActiveRideCard = true;
  @JsonKey(defaultValue: true)
  bool get showActiveRideCard => _showActiveRideCard;
  set showActiveRideCard(bool val) {
    _showActiveRideCard = val;
    notifyListeners();
  }

  bool _multiAccountSupport = false;
  @JsonKey(defaultValue: false)
  bool get multiAccountSupport => _multiAccountSupport;
  set multiAccountSupport(bool val) {
    _multiAccountSupport = val;
    notifyListeners();
  }

  /// Specifies how many minutes should be added/subtracted from system time, when opening departures
  int _systemTimeDeviation = -3;
  @JsonKey(defaultValue: -3)
  int get systemTimeDeviation => _systemTimeDeviation;
  set systemTimeDeviation(int val) {
    _systemTimeDeviation = val;
    notifyListeners();
  }

  bool _hideTicketButton = false;
  @JsonKey(defaultValue: false)
  bool get hideTicketButton => _hideTicketButton;
  set hideTicketButton(bool val) {
    _hideTicketButton = val;
    notifyListeners();
  }

  bool _showLikeButtonForOwnRides = true;
  @JsonKey(defaultValue: true)
  bool get showLikeButtonForOwnRides => _showLikeButtonForOwnRides;
  set showLikeButtonForOwnRides(bool val) {
    _showLikeButtonForOwnRides = val;
    notifyListeners();
  }

  ShareBehavior _shareBehavior = .ask;
  @JsonKey(defaultValue: ShareBehavior.ask)
  ShareBehavior get shareBehavior => _shareBehavior;
  set shareBehavior(ShareBehavior val){
    _shareBehavior = val;
    notifyListeners();
  }
}
