import 'package:json_annotation/json_annotation.dart';

import "package:traewelcross/enums/alert_types.dart";
import "package:traewelcross/enums/mastodon_visibility.dart";
import 'package:traewelcross/enums/depart_types.dart';
import 'package:traewelcross/enums/trip_type.dart';
import 'package:traewelcross/enums/trip_visibility.dart';
import 'package:traewelcross/utils/check_in_info.dart';

part "api_models.g.dart";

@JsonSerializable(fieldRename: .none)
class Tag {
  final String? key;
  final String? value;
  final TripVisibilityEnum? visibility;
  const Tag({required this.key, required this.value, required this.visibility});
  factory Tag.fromJson(Map<String, dynamic> json) => _$TagFromJson(json);
  Map<String, dynamic> toJson() => _$TagToJson(this);
}

@JsonSerializable(fieldRename: .none)
class UserAuth extends User {
  final String mapProvider;
  final Station? home;
  final String? language;
  final TripVisibilityEnum defaultStatusVisibility;
  final List<String>? roles;

  UserAuth({
    required super.id,
    required super.uuid,
    required super.displayName,
    required super.username,
    required super.profilePicture,
    required super.totalDistance,
    required super.totalDuration,
    required super.points,
    required super.privateProfile,
    required super.pointsEnabled,
    super.userInvisibleToMe = false,
    super.muted = false,
    super.blocked = false,
    super.following = false,
    super.followPending = false,
    super.followedBy = false,
    required super.preventIndex,
    super.bio,
    super.profileLinks,
    super.mastodonUrl,
    super.likesEnabled,
    required this.mapProvider,
    this.home,
    required this.defaultStatusVisibility,
    this.roles,
    this.language,
  }) : super();
  factory UserAuth.fromJson(Map<String, dynamic> json) =>
      _$UserAuthFromJson(json);
  @override
  Map<String, dynamic> toJson() => _$UserAuthToJson(this);
}

@JsonSerializable(fieldRename: .none)
class User {
  final int id;
  final String? uuid;
  final String displayName;
  final String username;
  final String profilePicture;
  final int totalDistance;
  final int totalDuration;
  final int points;
  final String? mastodonUrl;
  final bool privateProfile;
  final bool? pointsEnabled;
  @JsonKey(name: "likes_enabled")
  final bool? likesEnabled; // nullable for now, so when it get's renamed to likesEnabled, we don't throw an error because we can't find the field
  final bool userInvisibleToMe;
  final bool muted;
  final bool blocked;
  final bool following;
  final bool followPending;
  final bool followedBy;
  final bool preventIndex;
  final String? bio;
  final List<ProfileLink>? profileLinks;
  User({
    required this.id,
    required this.uuid,
    required this.displayName,
    required this.username,
    required this.profilePicture,
    required this.totalDistance,
    required this.totalDuration,
    required this.points,
    this.mastodonUrl,
    required this.privateProfile,
    required this.pointsEnabled,
    required this.userInvisibleToMe,
    required this.muted,
    required this.blocked,
    required this.following,
    required this.followPending,
    required this.followedBy,
    required this.preventIndex,
    required this.bio,
    required this.profileLinks,
    this.likesEnabled,
  });
  factory User.fromJson(Map<String, dynamic> json) => _$UserFromJson(json);
  Map<String, dynamic> toJson() => _$UserToJson(this);
  @override
  String toString() {
    return this.toJson().toString();
  }
}

@JsonSerializable(fieldRename: .none)
class ProfileLink {
  final String name;
  final String url;
  const ProfileLink({required this.name, required this.url});
  factory ProfileLink.fromJson(Map<String, dynamic> json) =>
      _$ProfileLinkFromJson(json);
  Map<String, dynamic> toJson() => _$ProfileLinkToJson(this);
}

@JsonSerializable(fieldRename: .none)
class Mention {
  final User? user;
  final int position;
  final int length;
  const Mention({
    required this.user,
    required this.position,
    required this.length,
  });
  factory Mention.fromJson(Map<String, dynamic> json) =>
      _$MentionFromJson(json);
  Map<String, dynamic> toJson() => _$MentionToJson(this);
}

@JsonSerializable(fieldRename: .none)
class Client {
  final int id;
  final String name;
  final String? privacyPolicyUrl;
  const Client({
    required this.id,
    required this.name,
    required this.privacyPolicyUrl,
  });
  factory Client.fromJson(Map<String, dynamic> json) => _$ClientFromJson(json);
  Map<String, dynamic> toJson() => _$ClientToJson(this);
}

@JsonSerializable(fieldRename: .none)
class Stopover {
  // /// Station ID til 2026-11-30, after that stopoverId and removed
  // final int? id;

  // /// Exists until 2026-11-30, after that removed and moved into id
  // final int? stopoverId;

  // /// Deprecated but needed until https://github.com/Traewelling/traewelling/issues/4960 is resolved
  // final String? name;
  final Station station;
  final String? arrivalPlanned;
  final String? arrivalReal;
  final String? arrivalPlatformPlanned;
  final String? arrivalPlatformReal;
  final String? departurePlanned;
  final String? departureReal;
  final String? departurePlatformPlanned;
  final String? departurePlatformReal;
  final String? platform;
  final bool isArrivalDelayed;
  final bool isDepartureDelayed;
  final bool cancelled;
  const Stopover({
    required this.station,
    this.arrivalPlanned,
    this.arrivalReal,
    this.arrivalPlatformPlanned,
    this.arrivalPlatformReal,
    this.departurePlanned,
    this.departureReal,
    this.departurePlatformPlanned,
    this.departurePlatformReal,
    this.platform,
    required this.isArrivalDelayed,
    required this.isDepartureDelayed,
    required this.cancelled,
  });
  factory Stopover.fromJson(Map<String, dynamic> json) =>
      _$StopoverFromJson(json);
  Map<String, dynamic> toJson() => _$StopoverToJson(this);
}

@JsonSerializable(fieldRename: .none)
class OperatorIdentifier {
  final String type;
  final String identifier;
  final String? name;
  const OperatorIdentifier({
    required this.type,
    required this.identifier,
    this.name,
  });
  factory OperatorIdentifier.fromJson(Map<String, dynamic> json) =>
      _$OperatorIdentifierFromJson(json);
  Map<String, dynamic> toJson() => _$OperatorIdentifierToJson(this);
}

@JsonSerializable(fieldRename: .none)
class Operator {
  final String type;
  final String uuid;
  final String name;
  final List<OperatorIdentifier>? identifiers;
  const Operator({
    required this.type,
    required this.uuid,
    required this.name,
    required this.identifiers,
  });
  factory Operator.fromJson(Map<String, dynamic> json) =>
      _$OperatorFromJson(json);
  Map<String, dynamic> toJson() => _$OperatorToJson(this);
}

//TODO: Remove this once every API response returns Operator without numeric id
@JsonSerializable(fieldRename: .none)
class OperatorV2 {
  final String type;
  final String id;
  final String name;
  final List<OperatorIdentifier>? identifiers;
  const OperatorV2({
    required this.type,
    required this.id,
    required this.name,
    required this.identifiers,
  });
  factory OperatorV2.fromJson(Map<String, dynamic> json) =>
      _$OperatorV2FromJson(json);
  Map<String, dynamic> toJson() => _$OperatorV2ToJson(this);
}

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
class Transport {
  final int trip;
  final String hafasId;
  final String category;
  final String? mode;
  final String? number;
  final String lineName;
  final String? routeColor;
  final String? routeTextColor;
  final int? journeyNumber;
  final String? manualJourneyNumber;
  final int distance;
  final int points;
  final int duration;
  final String? manualDeparture;
  final String? manualArrival;
  final Stopover origin;
  final Stopover destination;
  final Operator? operator;
  final DataSource? dataSource;
  const Transport({
    required this.trip,
    required this.hafasId,
    required this.category,
    this.mode,
    this.number,
    required this.lineName,
    this.routeColor,
    this.routeTextColor,
    required this.journeyNumber,
    this.manualJourneyNumber,
    required this.distance,
    required this.points,
    required this.duration,
    this.manualDeparture,
    this.manualArrival,
    required this.origin,
    required this.destination,
    required this.operator,
    this.dataSource,
  });
  factory Transport.fromJson(Map<String, dynamic> json) =>
      _$TransportFromJson(json);
  Map<String, dynamic> toJson() => _$TransportToJson(this);
}

@JsonSerializable(fieldRename: .none)
class Area {
  final String name;
  @JsonKey(name: "default")
  final bool standard;
  final int adminLevel;
  const Area({
    required this.name,
    required this.standard,
    required this.adminLevel,
  });
  factory Area.fromJson(Map<String, dynamic> json) => _$AreaFromJson(json);
  Map<String, dynamic> toJson() => _$AreaToJson(this);
}

@JsonSerializable(fieldRename: .none)
class StationIdentifier {
  final String type;
  final String identifier;
  final String? name;
  final String? origin;
  const StationIdentifier({
    required this.type,
    required this.identifier,
    this.name,
    this.origin,
  });
  factory StationIdentifier.fromJson(Map<String, dynamic> json) =>
      _$StationIdentifierFromJson(json);
  Map<String, dynamic> toJson() => _$StationIdentifierToJson(this);
}

@JsonSerializable(fieldRename: .none)
class Station {
  final int id;
  final String name;
  final num latitude;
  final num longitude;
  final List<Area>? areas;
  final List<StationIdentifier>? identifiers;
  @JsonKey(name: "time_offset")
  final int? timeOffset;
  @JsonKey(name: "created_at")
  final String? createdAt;
  final bool? history;
  final bool? home;
  const Station({
    required this.id,
    required this.name,
    required this.latitude,
    required this.longitude,
    required this.areas,
    required this.identifiers,
    this.timeOffset,
    this.createdAt,
    this.history,
    this.home,
  });
  factory Station.fromJson(Map<String, dynamic> json) =>
      _$StationFromJson(json);
  Map<String, dynamic> toJson() => _$StationToJson(this);
}


@JsonSerializable(fieldRename: .none)
class Event {
  final int id;
  final String name;
  final String slug;
  final String? hashtag;
  final String? host;
  final String? url;
  final String begin;
  final String end;
  final bool isPride;
  final Station? station;
  const Event({
    required this.id,
    required this.name,
    required this.slug,
    this.hashtag,
    this.host,
    this.url,
    required this.begin,
    required this.end,
    required this.isPride,
    this.station,
  });
  factory Event.fromJson(Map<String, dynamic> json) => _$EventFromJson(json);
  Map<String, dynamic> toJson() => _$EventToJson(this);
}

@JsonSerializable(fieldRename: .none)
class EventStatistics extends Event {
  final int totalDistance;
  final int totalDuration;
  const EventStatistics({
    required super.id,
    required super.name,
    required super.slug,
    super.hashtag,
    super.host,
    super.url,
    required super.begin,
    required super.end,
    required super.isPride,
    super.station,
    required this.totalDistance,
    required this.totalDuration
  });
  factory EventStatistics.fromJson(Map<String, dynamic> json) => _$EventStatisticsFromJson(json);
  Map<String, dynamic> toJson() => _$EventStatisticsToJson(this);
}

@JsonSerializable(fieldRename: .none)
class LightUserMastodon {
  final String? server;
  @JsonKey(name: "user_id")
  final int? userId;
  const LightUserMastodon({required this.server, required this.userId});
  factory LightUserMastodon.fromJson(Map<String, dynamic> json) =>
      _$LightUserMastodonFromJson(json);
  Map<String, dynamic> toJson() => _$LightUserMastodonToJson(this);
}

@JsonSerializable(fieldRename: .none)
class LightUser {
  final int id;
  final String uuid;
  final String displayName;
  final String username;
  final String profilePicture;
  final LightUserMastodon? mastodon;
  final bool preventIndex;
  const LightUser({
    required this.id,
    required this.uuid,
    required this.displayName,
    required this.username,
    required this.profilePicture,
    this.mastodon,
    required this.preventIndex,
  });
  factory LightUser.fromJson(Map<String, dynamic> json) =>
      _$LightUserFromJson(json);
  Map<String, dynamic> toJson() => _$LightUserToJson(this);

  /// Return LightUser info in a User format, wonky but good enough (hopefully)
  /// TODO: Make this better maybe
  User promoteToUser() {
    return User(
      id: id,
      uuid: uuid,
      displayName: displayName,
      username: username,
      profilePicture: profilePicture,
      totalDistance: 0,
      totalDuration: 0,
      points: 0,
      privateProfile: false,
      pointsEnabled: true,
      userInvisibleToMe: false,
      muted: false,
      blocked: false,
      following: false,
      followPending: false,
      followedBy: false,
      preventIndex: preventIndex,
      bio: "",
      profileLinks: [],
    );
  }
}

@JsonSerializable(fieldRename: .none)
class Status {
  final int id;
  //TODO: Eventually only use UUIDs, but not yet, since not every endpoint supports them for whatever reason
  final String uuid;
  final String body;
  final List<Mention> bodyMentions;
  final TripType business;
  final TripVisibilityEnum visibility;
  int likes;
  bool liked;
  final bool isLikable;
  final Client? client;
  final Transport checkin;
  final Event? event;
  final LightUser user;
  final LightUser? createdBy;
  final List<Tag> tags;
  final String createdAt;
  Status({
    required this.id,
    required this.uuid,
    required this.body,
    required this.bodyMentions,
    required this.business,
    required this.visibility,
    required this.likes,
    required this.liked,
    required this.isLikable,
    required this.client,
    required this.checkin,
    this.event,
    required this.user,
    this.createdBy,
    required this.tags,
    required this.createdAt,
  });
  factory Status.fromJson(Map<String, dynamic> json) => _$StatusFromJson(json);
  Map<String, dynamic> toJson() => _$StatusToJson(this);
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
class PointsCalculation {
  final double base;
  final double distance;
  final double factor;
  final int reason;
  const PointsCalculation({
    required this.base,
    required this.distance,
    required this.factor,
    required this.reason,
  });
  factory PointsCalculation.fromJson(Map<String, dynamic> json) =>
      _$PointsCalculationFromJson(json);
  Map<String, dynamic> toJson() => _$PointsCalculationToJson(this);
}

@JsonSerializable(fieldRename: .none)
class Points {
  final int points;
  final PointsCalculation calculation;
  const Points({required this.points, required this.calculation});
  factory Points.fromJson(Map<String, dynamic> json) => _$PointsFromJson(json);
  Map<String, dynamic> toJson() => _$PointsToJson(this);
}

@JsonSerializable(fieldRename: .none)
class CheckinResponse {
  final Status status;
  final List<Status>? alsoOnThisConnection;
  final Points points;
  const CheckinResponse({
    required this.points,
    this.alsoOnThisConnection,
    required this.status,
  });
  factory CheckinResponse.fromJson(Map<String, dynamic> json) =>
      _$CheckinResponseFromJson(json);
  Map<String, dynamic> toJson() => _$CheckinResponseToJson(this);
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
class TrustedUser {
  final LightUser user;
  final String? expiresAt;
  const TrustedUser({required this.user, this.expiresAt});
  factory TrustedUser.fromJson(Map<String, dynamic> json) =>
      _$TrustedUserFromJson(json);
  Map<String, dynamic> toJson() => _$TrustedUserToJson(this);
}

@JsonSerializable(fieldRename: .none)
class Departure {
  final String tripId;
  final String? when;
  final String plannedWhen;
  final String? platform;
  final String? plannedPlatform;
  final String direction;
  final LineResource? line;
  final bool cancelled;
  final Station station;
  final Operator? operator;
  const Departure({
    required this.tripId,
    this.when,
    required this.plannedWhen,
    this.platform,
    this.plannedPlatform,
    required this.direction,
    this.line,
    this.operator,
    required this.cancelled,
    required this.station,
  });
  factory Departure.fromJson(Map<String, dynamic> json) =>
      _$DepartureFromJson(json);
  Map<String, dynamic> toJson() => _$DepartureToJson(this);
}

@JsonSerializable(fieldRename: .none)
class LineResource {
  final String? type;
  final String? id;
  final String? fahrtNr;
  final String? name;
  final String? color;
  final String? textColor;
  final String? mode;
  final String? product;
  const LineResource({
    this.type,
    this.id,
    this.fahrtNr,
    this.name,
    this.color,
    this.textColor,
    this.mode,
    this.product,
  });
  factory LineResource.fromJson(Map<String, dynamic> json) =>
      _$LineResourceFromJson(json);
  Map<String, dynamic> toJson() => _$LineResourceToJson(this);
}

@JsonSerializable(fieldRename: .none)
class TripResource {
  final int id;
  final String tripId;
  final String category;
  final String? mode;
  final String? routeColor;
  final String? routeTextColor;
  final String number;
  final String lineName;
  final int? journeyNumber;
  final Station origin;
  final Operator? operator;
  final Station destination;
  List<Stopover> stopovers;
  final DataSource? dataSource;
  final TripResource? continuationTrip;
  TripResource({
    required this.id,
    required this.tripId,
    required this.category,
    this.mode,
    this.routeColor,
    this.routeTextColor,
    this.operator,
    required this.number,
    required this.lineName,
    required this.journeyNumber,
    required this.origin,
    required this.destination,
    required this.stopovers,
    this.dataSource,
    this.continuationTrip,
  });
  factory TripResource.fromJson(Map<String, dynamic> json) =>
      _$TripResourceFromJson(json);
  Map<String, dynamic> toJson() => _$TripResourceToJson(this);
}

@JsonSerializable(fieldRename: .none)
class TripDraft {
  DepartTypes? category;
  String? lineName;
  int? journeyNumber;
  String? operatorId;
  int? originId;
  String? originDeparturePlanned;
  int? destinationId;
  String? destinationArrivalPlanned;
  List<StopoverDraft>? stopovers;
  TripDraft({
    this.category,
    this.lineName,
    this.journeyNumber,
    this.operatorId,
    this.originId,
    this.originDeparturePlanned,
    this.destinationId,
    this.destinationArrivalPlanned,
    this.stopovers,
  });
  factory TripDraft.fromJson(Map<String, dynamic> json) =>
      _$TripDraftFromJson(json);
  Map<String, dynamic> toJson() => _$TripDraftToJson(this);
}

@JsonSerializable(fieldRename: .none)
class StopoverDraft implements Comparable<StopoverDraft> {
  int stationId;
  String? arrival;
  String departure;
  @JsonKey(includeToJson: false)
  String name;
  StopoverDraft({
    required this.stationId,
    this.arrival,
    required this.name,
    required this.departure,
  });
  factory StopoverDraft.fromJson(Map<String, dynamic> json) =>
      _$StopoverDraftFromJson(json);
  Map<String, dynamic> toJson() => _$StopoverDraftToJson(this);
  @override
  int compareTo(StopoverDraft other) {
    return DateTime.parse(departure).isBefore(DateTime.parse(other.departure))
        ? -1
        : 1;
  }
}

class TripResourceDraft {
  final int? id;
  final String? tripId;
  final String? category;
  final String? mode;
  final String? routeColor;
  final String? routeTextColor;
  final String? number;
  final String? lineName;
  final int? journeyNumber;
  final Station? origin;
  final Operator? operator;
  final Station? destination;
  List<Stopover>? stopovers;
  final DataSource? dataSource;
  final TripResource? continuationTrip;
  TripResourceDraft({
    this.id,
    this.tripId,
    this.category,
    this.mode,
    this.routeColor,
    this.routeTextColor,
    this.operator,
    this.number,
    this.lineName,
    this.journeyNumber,
    this.origin,
    this.destination,
    this.stopovers,
    this.dataSource,
    this.continuationTrip,
  });
  factory TripResourceDraft.fromResource(TripResource? r) {
    if (r == null) return TripResourceDraft();
    return TripResourceDraft(
      id: r.id,
      tripId: r.tripId,
      category: r.category,
      mode: r.mode,
      routeColor: r.routeColor,
      routeTextColor: r.routeTextColor,
      operator: r.operator,
      number: r.number,
      lineName: r.lineName,
      journeyNumber: r.journeyNumber,
      origin: r.origin,
      destination: r.destination,
      stopovers: r.stopovers,
      dataSource: r.dataSource,
      continuationTrip: r.continuationTrip,
    );
  }
  TripResource? build() {
    try {
      return TripResource(
        id: id!,
        tripId: tripId!,
        category: category!,
        mode: mode,
        routeColor: routeColor,
        routeTextColor: routeTextColor,
        operator: operator,
        number: number!,
        lineName: lineName!,
        journeyNumber: journeyNumber,
        origin: origin!,
        destination: destination!,
        stopovers: stopovers!,
        dataSource: dataSource,
        continuationTrip: continuationTrip,
      );
    } catch (e) {
      rethrow;
    }
  }
}

@JsonSerializable(fieldRename: .none)
class MastoCustomEmoji {
  final String shortcode;
  final String url;
  @JsonKey(name: "static_url")
  final String staticUrl;

  const MastoCustomEmoji({
    required this.shortcode,
    required this.url,
    required this.staticUrl,
  });
  factory MastoCustomEmoji.fromJson(Map<String, dynamic> json) =>
      _$MastoCustomEmojiFromJson(json);
  Map<String, dynamic> toJson() => _$MastoCustomEmojiToJson(this);
}

@JsonSerializable(fieldRename: .none)
class UserProfileSettings {
  String username;
  String displayName;
  String profilePicture;
  bool privateProfile;
  bool preventIndex;
  TripVisibilityEnum defaultStatusVisibility;
  int? privacyHideDays;
  bool password;
  String email;
  bool emailVerified;
  bool profilePictureSet;
  String? mastodon;
  MastodonVisibility mastodonVisibility;
  //TODO: Use enum
  String friendCheckin;
  bool likesEnabled;
  bool pointsEnabled;
  String timezone;
  String? bio;
  List<ProfileLink>? profileLinks;
  bool experimental;
  UserProfileSettings({
    required this.username,
    required this.displayName,
    required this.profilePicture,
    required this.privateProfile,
    required this.preventIndex,
    required this.defaultStatusVisibility,
    this.privacyHideDays,
    required this.password,
    required this.email,
    required this.emailVerified,
    required this.profilePictureSet,
    this.mastodon,
    required this.mastodonVisibility,
    required this.friendCheckin,
    required this.likesEnabled,
    required this.pointsEnabled,
    required this.timezone,
    this.bio,
    this.profileLinks,
    required this.experimental,
  });
  factory UserProfileSettings.fromJson(Map<String, dynamic> json) =>
      _$UserProfileSettingsFromJson(json);
  Map<String, dynamic> toJson() => _$UserProfileSettingsToJson(this);
}

@JsonSerializable(fieldRename: .none)
class RouteMapEntry {
  final String? routeSegmentId;
  //Station? fromStation;
  //Station? toStation;
  final String polyline;
  final int polylinePrecision;
  final int? distance;
  final String? pathType;
  final List<String>? categories;
  final bool? approximated;
  const RouteMapEntry({
    this.routeSegmentId,
    required this.polyline,
    required this.polylinePrecision,
    required this.distance,
    this.pathType,
    this.categories,
    this.approximated,
  });
  factory RouteMapEntry.fromJson(Map<String, dynamic> json) =>
      _$RouteMapEntryFromJson(json);
  Map<String, dynamic> toJson() => _$RouteMapEntryToJson(this);
}

// Have to rename the fields to snake_case until https://github.com/Traewelling/traewelling/issues/5124 is fixed
@JsonSerializable(fieldRename: .snake)
// ["data"]["summary"]
class StatisticsOverview {
  final int totalCheckins;
  final int activeDays;
  final double totalDistanceKm;
  final double meanDistanceKm;
  final Status? longestCheckinByDistance;
  final Status? shortestCheckinByDistance;
  final Status? longestCheckinByDuration;
  final Status? shortestCheckinByDuration;
  // camel case
  @JsonKey(name: "totalDurationMinutes")
  final int totalDurationMinutes;
  @JsonKey(name: "totalArrivalDelayMinutes")
  final int totalPunctualArrivals;
  @JsonKey(name: "totalArrivalsWithActualTime")
  final int totalArrivalsWithActualTime;
  @JsonKey(name: "totalOperators")
  final int totalOperators;
  @JsonKey(name: "totalOperatorsWithoutWikidata")
  final int totalOperatorsWithoutWikidata;
  @JsonKey(name: "totalLines")
  final int totalLines;
  @JsonKey(name: "totalStations")
  final int totalStations;
  @JsonKey(name: "totalEvents")
  final int totalEvents;
  const StatisticsOverview({
    required this.totalCheckins,
    required this.activeDays,
    required this.totalDistanceKm,
    required this.meanDistanceKm,
    required this.longestCheckinByDistance,
    required this.shortestCheckinByDistance,
    required this.longestCheckinByDuration,
    required this.shortestCheckinByDuration,
    required this.totalDurationMinutes,
    required this.totalPunctualArrivals,
    required this.totalArrivalsWithActualTime,
    required this.totalOperators,
    required this.totalOperatorsWithoutWikidata,
    required this.totalLines,
    required this.totalStations,
    required this.totalEvents,

  });
  factory StatisticsOverview.fromJson(Map<String, dynamic> json) =>
      _$StatisticsOverviewFromJson(json);
  Map<String, dynamic> toJson() => _$StatisticsOverviewToJson(this);
}

@JsonSerializable(fieldRename: .none)
class StatisticsHistory {
  final List<StatisticsHistoryListEntry>? yearly;
  final List<StatisticsHistoryListEntry>? monthly;
  final List<StatisticsHistoryListEntry>? weekly;
  const StatisticsHistory({this.yearly, this.monthly, this.weekly});
  factory StatisticsHistory.fromJson(Map<String, dynamic> json) =>
      _$StatisticsHistoryFromJson(json);
  Map<String, dynamic> toJson() => _$StatisticsHistoryToJson(this);
}

@JsonSerializable(fieldRename: .snake)
class StatisticsHistoryListEntry {
  final String period;
  final String periodType;
  final int checkinCount;
  final double distanceKm;
  const StatisticsHistoryListEntry({
    required this.period,
    required this.periodType,
    required this.checkinCount,
    required this.distanceKm,
  });
  factory StatisticsHistoryListEntry.fromJson(Map<String, dynamic> json) =>
      _$StatisticsHistoryListEntryFromJson(json);
  Map<String, dynamic> toJson() => _$StatisticsHistoryListEntryToJson(this);
}

@JsonSerializable(fieldRename: .none)
class StatisticsFavorites {
  final List<StatisticsFavoritesStation>? stations;
  final List<StatisticsFavoritesLine>? lines;
  final List<StatisticsFavoritesRoute>? routes;
  final List<StatisticsFavoritesOperator>? operators;
  const StatisticsFavorites({this.stations, this.lines, this.routes, this.operators});
  factory StatisticsFavorites.fromJson(Map<String, dynamic> json) =>
      _$StatisticsFavoritesFromJson(json);
  Map<String, dynamic> toJson() => _$StatisticsFavoritesToJson(this);
}

@JsonSerializable(fieldRename: .none)
class StatisticsFavoritesOperator {
  final String operatorId;
  final String name;
  final String? wikidataId;
  final int count;
  final double distanceKm;
  final int durationMinutes;
  const StatisticsFavoritesOperator({
    required this.operatorId,
    required this.name,
    this.wikidataId,
    required this.count,
    required this.distanceKm,
    required this.durationMinutes
  });
  factory StatisticsFavoritesOperator.fromJson(Map<String, dynamic> json) => _$StatisticsFavoritesOperatorFromJson(json);
  Map<String, dynamic> toJson() => _$StatisticsFavoritesOperatorToJson(this);
}

@JsonSerializable(fieldRename: .snake)
class StatisticsFavoritesStation {
  final int stationId;
  final String name;
  final int count;
  const StatisticsFavoritesStation({
    required this.stationId,
    required this.name,
    required this.count,
  });
  factory StatisticsFavoritesStation.fromJson(Map<String, dynamic> json) =>
      _$StatisticsFavoritesStationFromJson(json);
  Map<String, dynamic> toJson() => _$StatisticsFavoritesStationToJson(this);
}

@JsonSerializable(fieldRename: .snake)
class StatisticsFavoritesLine {
  final String linename;
  final String number;
  final int count;
  final double distanceKm;
  @JsonKey(name: "durationMinutes")
  final int durationMinutes;
  final OperatorV2 operator;
  const StatisticsFavoritesLine({
    required this.linename,
    required this.number,
    required this.count,
    required this.distanceKm,
    required this.durationMinutes,
    required this.operator
  });
  factory StatisticsFavoritesLine.fromJson(Map<String, dynamic> json) =>
      _$StatisticsFavoritesLineFromJson(json);
  Map<String, dynamic> toJson() => _$StatisticsFavoritesLineToJson(this);
}

@JsonSerializable(fieldRename: .snake)
class StatisticsFavoritesRoute {
  final int originId;
  final String origin;
  final int destinationId;
  final String destination;
  final int count;
  final double distanceKm;
  @JsonKey(name: "durationMinutes")
  final int durationMinutes;
  const StatisticsFavoritesRoute({
    required this.originId,
    required this.origin,
    required this.destinationId,
    required this.destination,
    required this.count,
    required this.distanceKm,
    required this.durationMinutes,
  });
  factory StatisticsFavoritesRoute.fromJson(Map<String, dynamic> json) =>
      _$StatisticsFavoritesRouteFromJson(json);
  Map<String, dynamic> toJson() => _$StatisticsFavoritesRouteToJson(this);
}

@JsonSerializable(fieldRename: .none)
class StatisticsPersonal {
  final List<StatisticsPersonalPurpose>? purpose;
  final List<StatisticsPersonalCategory>? categories;
  final List<StatisticsPersonalOperator>? operators;
  final List<StatisticsPersonalTime>? time;
  const StatisticsPersonal({
    this.purpose,
    this.categories,
    this.operators,
    this.time,
  });
  factory StatisticsPersonal.fromJson(Map<String, dynamic> json) =>
      _$StatisticsPersonalFromJson(json);
  Map<String, dynamic> toJson() => _$StatisticsPersonalToJson(this);
}

@JsonSerializable(fieldRename: .none)
class StatisticsPersonalPurpose {
  final int name;
  final int count;
  final int duration;
  const StatisticsPersonalPurpose({
    required this.name,
    required this.count,
    required this.duration,
  });
  factory StatisticsPersonalPurpose.fromJson(Map<String, dynamic> json) =>
      _$StatisticsPersonalPurposeFromJson(json);
  Map<String, dynamic> toJson() => _$StatisticsPersonalPurposeToJson(this);
}

@JsonSerializable(fieldRename: .none)
class StatisticsPersonalCategory {
  final DepartTypes name;
  final int count;
  final int duration;
  const StatisticsPersonalCategory({
    required this.name,
    required this.count,
    required this.duration,
  });
  factory StatisticsPersonalCategory.fromJson(Map<String, dynamic> json) =>
      _$StatisticsPersonalCategoryFromJson(json);
  Map<String, dynamic> toJson() => _$StatisticsPersonalCategoryToJson(this);
}

@JsonSerializable(fieldRename: .none)
class StatisticsPersonalOperator {
  final String? name;
  final int count;
  final int duration;
  const StatisticsPersonalOperator({
    this.name,
    required this.count,
    required this.duration,
  });
  factory StatisticsPersonalOperator.fromJson(Map<String, dynamic> json) =>
      _$StatisticsPersonalOperatorFromJson(json);
  Map<String, dynamic> toJson() => _$StatisticsPersonalOperatorToJson(this);
}

@JsonSerializable(fieldRename: .none)
class StatisticsPersonalTime {
  final DateTime date;
  final int count;
  final int duration;
  const StatisticsPersonalTime({
    required this.date,
    required this.count,
    required this.duration,
  });
  factory StatisticsPersonalTime.fromJson(Map<String, dynamic> json) =>
      _$StatisticsPersonalTimeFromJson(json);
  Map<String, dynamic> toJson() => _$StatisticsPersonalTimeToJson(this);
}

@JsonSerializable(fieldRename: .none)
class StatisticsRecords {
  final Status? fastest;
  final Status? slowest;
  final Status? mostDelayed;
  final List<Status>? mostLiked;
  const StatisticsRecords({
    this.fastest,
    this.slowest,
    this.mostDelayed,
    this.mostLiked
  });
  factory StatisticsRecords.fromJson(Map<String,dynamic> json) => _$StatisticsRecordsFromJson(json);
  Map<String, dynamic> toJson() => _$StatisticsRecordsToJson(this);
}

@JsonSerializable(fieldRename: .none)
class StatisticsEvent {
  final EventStatistics event;
  final int count;
  final double distanceKm;
  final int durationMinutes;
  const StatisticsEvent({
    required this.event,
    required this.count,
    required this.distanceKm,
    required this.durationMinutes
  });
  factory StatisticsEvent.fromJson(Map<String,dynamic> json) => _$StatisticsEventFromJson(json);
  Map<String, dynamic> toJson() => _$StatisticsEventToJson(this);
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

@JsonSerializable(fieldRename: .none)
class LineColor {
  final String background;
  final String text;
  final String border;
  final String shape;
  LineColor({
    required this.background,
    required this.text,
    required this.border,
    required this.shape,
  });
  factory LineColor.fromJson(Map<String, dynamic> json) =>
      _$LineColorFromJson(json);
  Map<String, dynamic> toJson() => _$LineColorToJson(this);
}

class GenericStatusResponse {
  final bool wasSuccess;
  final String? body;
  const GenericStatusResponse({required this.wasSuccess, this.body});
}

class GenericStatusResponseWithObject extends GenericStatusResponse {
  final dynamic object;

  GenericStatusResponseWithObject({
    required super.wasSuccess,
    required this.object,
  });
}
