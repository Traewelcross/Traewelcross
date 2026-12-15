import 'package:json_annotation/json_annotation.dart';

enum ShareBehavior {
  @JsonValue("image")
  image("image"),
  @JsonValue("text")
  text("text"),
  @JsonValue("ask")
  ask("ask");

  final String value;
  const ShareBehavior(this.value);

  @override
  String toString() => value;

  static ShareBehavior fromValue(String val) {
    return ShareBehavior.values.firstWhere((e) => e.value == val);
  }
}
