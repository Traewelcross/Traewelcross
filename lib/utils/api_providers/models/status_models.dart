part of "../api_models.dart";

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

//TODO: Do something about uuid field (probably) getting renamed to id but not in every endpoint
@JsonSerializable(fieldRename: .none)
class Operator {
  final String type;
  // this can be null (because the field is renamed to id). we also dont use this anywhere so who even cares highkey
  final String? uuid;
  final String name;
  final List<OperatorIdentifier>? identifiers;
  const Operator({
    required this.type,
    this.uuid,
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