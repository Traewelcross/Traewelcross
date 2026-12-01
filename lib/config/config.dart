import 'dart:convert';

import 'package:material_ui/material_ui.dart';
import 'package:json_annotation/json_annotation.dart';
import 'package:shared_preferences/shared_preferences.dart';
import 'package:traewelcross/config/appearance_config.dart';
import 'package:traewelcross/config/behavior_config.dart';
import 'package:traewelcross/config/christmas_config.dart';
import 'package:traewelcross/config/misc_config.dart';
import 'package:traewelcross/config/notification_config.dart';
import 'package:traewelcross/config/dialog_config.dart';
import 'package:traewelcross/config/language_config.dart';

part 'config.g.dart';

@JsonSerializable()
class Config with ChangeNotifier {
  Config() {
    appearance.addListener(_onConfigChanged);
    behavior.addListener(_onConfigChanged);
    misc.addListener(_onConfigChanged);
    notification.addListener(_onConfigChanged);
    language.addListener(_onConfigChanged);
  }
  @JsonKey(defaultValue: AppearanceConfig.new)
  AppearanceConfig appearance = AppearanceConfig();
  @JsonKey(defaultValue: BehaviorConfig.new)
  BehaviorConfig behavior = BehaviorConfig();
  @JsonKey(defaultValue: MiscConfig.new)
  MiscConfig misc = MiscConfig();
  @JsonKey(defaultValue: NotificationConfig.new)
  NotificationConfig notification = NotificationConfig();
  @JsonKey(defaultValue: DialogConfig.new)
  DialogConfig dialog = DialogConfig();
  @JsonKey(defaultValue: LanguageConfig.new)
  LanguageConfig language = LanguageConfig();
  @JsonKey(defaultValue: ChristmasConfig.new)
  ChristmasConfig christmas = ChristmasConfig();

  void _onConfigChanged() {
    saveCofig();
    notifyListeners();
  }

  void saveCofig() {
    final jString = jsonEncode(this.toJson());
    SharedPreferencesAsync().setString("config", jString);
  }

  static Future<Config> getConfig() async {
    final jString = await SharedPreferencesAsync().getString("config");
    if (jString == null) {
      return Config();
    } else {
      return Config.fromJson(jsonDecode(jString));
    }
  }

  @override
  void dispose() {
    appearance.removeListener(_onConfigChanged);
    behavior.removeListener(_onConfigChanged);
    misc.removeListener(_onConfigChanged);
    notification.removeListener(_onConfigChanged);
    dialog.removeListener(_onConfigChanged);
    language.removeListener(_onConfigChanged);
    christmas.removeListener(_onConfigChanged);
    super.dispose();
  }

  factory Config.fromJson(Map<String, dynamic> json) {
    final config = _$ConfigFromJson(json);
    config.appearance.addListener(config._onConfigChanged);
    config.behavior.addListener(config._onConfigChanged);
    config.misc.addListener(config._onConfigChanged);
    config.notification.addListener(config._onConfigChanged);
    config.dialog.addListener(config._onConfigChanged);
    config.language.addListener(config._onConfigChanged);
    config.christmas.addListener(config._onConfigChanged);
    return config;
  }
  Map<String, dynamic> toJson() => _$ConfigToJson(this);
}
