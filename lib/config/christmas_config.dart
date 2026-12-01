import 'package:json_annotation/json_annotation.dart';
import 'package:material_ui/material_ui.dart';

part 'christmas_config.g.dart';


enum JollynessLevel {
  grinch(),
  regularJolly(),
  superJolly()
}

@JsonSerializable()
class ChristmasConfig with ChangeNotifier {
  ChristmasConfig();
  factory ChristmasConfig.fromJson(Map<String, dynamic> json) =>
      _$ChristmasConfigFromJson(json);
  Map<String, dynamic> toJson() => _$ChristmasConfigToJson(this);

  bool get active => DateTime.now().month == 12;

  JollynessLevel _jollyLevel = .regularJolly;
  @JsonKey(defaultValue: JollynessLevel.regularJolly)
  JollynessLevel get jollyLevel => _jollyLevel;
  set jollyLevel(JollynessLevel lvl) {
    _jollyLevel = lvl;
    notifyListeners();
  }

  bool _hideStartupMessage = false;
  @JsonKey(defaultValue: false)
  bool get hideStartupMessage => _hideStartupMessage;
  set hideStartupMessage(bool val){
    _hideStartupMessage = val;
    notifyListeners();
  }
}

