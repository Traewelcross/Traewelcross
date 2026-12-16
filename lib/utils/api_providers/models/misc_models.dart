part of "../api_models.dart";

@JsonSerializable(fieldRename: .none)
class DataSource {
  final String id;
  final String attribution;
  const DataSource({required this.id, required this.attribution});
  factory DataSource.fromJson(Map<String, dynamic> json) =>
      _$DataSourceFromJson(json);
  Map<String, dynamic> toJson() => _$DataSourceToJson(this);
}
@JsonSerializable(fieldRename: .none)
class Notification {
  final String id;
  final String type;
  final String lead;
  final String? leadFormatted;
  final String? noticeFormatted;
  final String? notice;
  final String? link;
  final dynamic data;
  String? readAt;
  final String createdAt;
  final String createdAtForHumans;
  Notification({
    required this.id,
    required this.type,
    required this.lead,
    this.leadFormatted,
    this.noticeFormatted,
    required this.notice,
    this.link,
    this.data,
    this.readAt,
    required this.createdAt,
    required this.createdAtForHumans,
  });
  factory Notification.fromJson(Map<String, dynamic> json) =>
      _$NotificationFromJson(json);
  Map<String, dynamic> toJson() => _$NotificationToJson(this);
}

@JsonSerializable(fieldRename: .none)
class CheckInRequest {
  String? body;
  TripType? business;
  TripVisibilityEnum? visibility;
  int? eventId;
  bool? toot;
  bool? chainPost;
  String? tripId;
  String? lineName;
  int? start;
  int? destination;
  String? departure;
  String? arrival;
  bool force = false;
  @JsonKey(name: "with")
  List<int>? alsoCheckIn;
  @JsonKey(includeFromJson: false, includeToJson: false)
  String? manualDepart;
  @JsonKey(includeFromJson: false, includeToJson: false)
  String? manualArrive;
  @JsonKey(includeFromJson: false, includeToJson: false)
  String? eventName;
  CheckInRequest(
    this.body,
    this.business,
    this.visibility,
    this.eventId,
    this.toot,
    this.chainPost,
    this.tripId,
    this.lineName,
    this.start,
    this.destination,
    this.departure,
    this.arrival,
    this.force,
    this.alsoCheckIn,
  );
  factory CheckInRequest.fromJson(Map<String, dynamic> json) =>
      _$CheckInRequestFromJson(json);
  Map<String, dynamic> toJson() => _$CheckInRequestToJson(this);
  factory CheckInRequest.fromCheckInInfo({
    required CheckInInfo cii,
    int? eventId,
    List<int>? withUsers,
    required bool force,
    required TripType type,
    required TripVisibilityEnum visi,
  }) {
    return .new(
      cii.body,
      type,
      visi,
      eventId,
      cii.toot,
      cii.attachToLastToot,
      cii.tripId,
      cii.lineName,
      cii.departureId,
      cii.destinationId,
      cii.departureTime,
      cii.arrivalTime,
      force,
      withUsers,
    );
  }
}
@JsonSerializable(fieldRename: .none)
class Alert {
  final String id;
  final AlertTypes type;
  @JsonKey(name: "active_from")
  final String activeFrom;
  @JsonKey(name: "active_until")
  final String? activeUntil;
  final String? url;
  final List<AlertTranslation> translations;

  const Alert({
    required this.id,
    required this.type,
    required this.activeUntil,
    required this.activeFrom,
    required this.url,
    required this.translations,
  });
  factory Alert.fromJson(Map<String, dynamic> json) => _$AlertFromJson(json);
  Map<String, dynamic> toJson() => _$AlertToJson(this);
}

@JsonSerializable(fieldRename: .none)
class AlertTranslation {
  final String title;
  final String content;
  final String? url;
  final String locale;
  const AlertTranslation({
    required this.title,
    required this.content,
    this.url,
    required this.locale,
  });
  factory AlertTranslation.fromJson(Map<String, dynamic> json) =>
      _$AlertTranslationFromJson(json);
  Map<String, dynamic> toJson() => _$AlertTranslationToJson(this);
}
@JsonSerializable(fieldRename: .none)
class ProviderConfigInfo {
  final String appName;
  final String appUrl;
  final String version;
  const ProviderConfigInfo({
    required this.appName,
    required this.appUrl,
    required this.version,
  });
  factory ProviderConfigInfo.fromJson(Map<String, dynamic> json) =>
      _$ProviderConfigInfoFromJson(json);
  Map<String, dynamic> toJson() => _$ProviderConfigInfoToJson(this);
}