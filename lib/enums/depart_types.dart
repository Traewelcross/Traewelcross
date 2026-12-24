import 'package:json_annotation/json_annotation.dart';

enum DepartTypes {
  @JsonValue("express")
  express("express",true),

  @JsonValue("nationalExpress")
  nationalExpress("nationalExpress",false),

  @JsonValue("national")
  national("national",false),

  @JsonValue("regionalExp")
  regionalExp("regionalExp",false),

  @JsonValue("regional")
  regional("regional",true),

  @JsonValue("suburban")
  subUrban("suburban",true),

  @JsonValue("subway")
  subway("subway",true),

  @JsonValue("tram")
  tram("tram",true),

  @JsonValue("bus")
  bus("bus",true),

  @JsonValue("ferry")
  ferry("ferry",true),

  @JsonValue("taxi")
  taxi("taxi",true),

  @JsonValue("plane")
  plane("plane",true),

  @JsonValue("freightTrain")
  freightTrain("freightTrain",true),

  all("",false);

  final String value;
  final bool validForTripCreation;
  const DepartTypes(this.value, this.validForTripCreation);

  @override
  String toString() => value;

  static DepartTypes fromValue(String val) {
    return DepartTypes.values.firstWhere((e) => e.value.toLowerCase() == val.toLowerCase());
  }
}
