//TODO: add new fields to ui

part of "../api_models.dart";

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
  @override
  Map<String, dynamic> toJson() => _$EventStatisticsToJson(this);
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
  final Operator? operator;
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