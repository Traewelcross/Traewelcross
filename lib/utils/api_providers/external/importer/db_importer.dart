import 'dart:convert';
import 'dart:math';

import 'package:traewelcross/utils/api_providers/api_models.dart';
import 'package:traewelcross/utils/api_providers/external/importer/importer.dart';
import 'package:traewelcross/utils/api_service.dart';
import "package:http/http.dart" as http;
import 'package:traewelcross/utils/shared.dart';

class DbImporter implements Importer {
  const DbImporter();
  @override
  Future<ImportResult> fetchRides(Uri uri) async {
    final result = ImportResult(
      checkIns: List.empty(growable: true),
      errorsOccured: {},
    );
    final uuid = uri.queryParameters["vbid"];
    final api = getIt<ApiService>();
    if (uuid!.length != 36) {
      return Future.error("Invalid UUID");
    }
    final client = http.Client();
    final recon = await client.get(
      Uri.parse("https://www.bahn.de/web/api/angebote/verbindung/$uuid"),
    );
    if (recon.statusCode != 200) {
      return Future.error(ImportErrorTypes.unexpectedResponse);
    }
    String reconString;
    try {
      reconString = jsonDecode(recon.body)["hinfahrtRecon"];
    } catch (e) {
      return Future.error(ImportErrorTypes.unexpectedResponse);
    }
    final connectionRequest = await client.post(
      Uri.parse("https://www.bahn.de/web/api/angebote/recon"),
      body: jsonEncode({
        "klasse": "KLASSE_2",
        "reisende": [
          {
            "typ": "ERWACHSENER",
            "ermaessigungen": [
              {"art": "KEINE_ERMAESSIGUNG", "klasse": "KLASSENLOS"},
            ],
            "anzahl": 1,
            "alter": [],
          },
        ],
        "ctxRecon": reconString,
      }),
      encoding: Encoding.getByName("UTF-8"),
      headers: {"Content-Type": "application/json"},
    );
    if (connectionRequest.statusCode != 201) {
      return Future.error(ImportErrorTypes.unexpectedResponse);
    }
    dynamic connections;
    try {
      connections = jsonDecode(
        connectionRequest.body,
      )["verbindungen"][0]["verbindungsAbschnitte"];
    } catch (_) {
      return Future.error(ImportErrorTypes.unexpectedResponse);
    }
    for (var journeyLeg in connections) {
      if (journeyLeg["verkehrsmittel"]["typ"] == "WALK") continue;
      List<Station> startStation = await api.station.autocomplete(
        query: journeyLeg["startHalt"]["name"],
      );
      List<Station> endStation = await api.station.autocomplete(
        query: journeyLeg["zielHalt"]["name"],
      );
      if (startStation.isEmpty || endStation.isEmpty) {
        result.errorsOccured.add(ImportErrorTypes.noStationNameMatch);
        continue;
      }
      startStation = ImportHelper.fuzzySort(
        startStation,
        journeyLeg["startHalt"]["name"],
      );
      endStation = ImportHelper.fuzzySort(
        endStation,
        journeyLeg["zielHalt"]["name"],
      );
      Departure? usedLine;
      for(int i = 0; i < min(3, startStation.length); i++){
        usedLine = await getUsedLine(startStation, endStation, journeyLeg, i);
        if(usedLine != null){
          break;
        }
      }
      if (usedLine == null) {
        result.errorsOccured.add(ImportErrorTypes.noLineWithStation);
        continue;
      }
      result.checkIns.add(
        .new(
          destination: endStation.first.name,
          destinationId: endStation.first.id,
          departure: usedLine.station.name,
          departureId: usedLine.station.id,
          departureTime: usedLine.plannedWhen,
          plannedDeparture: usedLine.plannedWhen,
          category: journeyLeg["verkehrsmittel"]["produktGattung"]
              .toLowerCase(),
          lineName: usedLine.line!.name!,
          tripId: usedLine.tripId,
          attachToLastToot: false,
          plannedArrival: DateTime.parse(journeyLeg["zielHalt"]["ankunft"]["sollzeit"]).toUtc().toIso8601String(),
          arrivalTime: DateTime.parse(journeyLeg["zielHalt"]["ankunft"]["sollzeit"]).toUtc().toIso8601String(),
          visibility: .private,
          toot: false,
        ),
      );
    }
    return result;
  }

  Future<Departure?> getUsedLine(
    List<Station> startStation,
    List<Station> endStation,
    dynamic journeyLeg,
    int startStationIdx,
  ) async {
    final api = getIt<ApiService>();
    final line = await api.station.getDepartures(
      stationId: startStation[startStationIdx].id,
      when: DateTime.parse(journeyLeg["startHalt"]["abfahrt"]["sollzeit"]),
      type: .all,
    );
    final matches = MatchResult.matchCandidates([
      journeyLeg["verkehrsmittel"]["kurzText"],
      journeyLeg["verkehrsmittel"]["mittelText"],
      journeyLeg["verkehrsmittel"]["langText"],
    ], line.map<String>((d) => d.line!.name!).toList());
    matches.sort((a, b) => a.score.compareTo(b.score));
    Departure? usedLine;
    for (var match in matches.reversed) {
      Departure testLine = line.firstWhere(
        (d) => d.line!.name == match.candidate,
      );
      final stops = await api.train.getTrip(
        tripId: testLine.tripId,
        lineName: testLine.line!.name!,
        startStopId: startStation[startStationIdx].id,
      );
      if (stops.stopovers
          .where((stopover) => stopover.station.id == endStation.first.id)
          .isNotEmpty) {
        usedLine = testLine;
        break;
      }
      await Future.delayed(Duration(milliseconds: 50));
    }
    return usedLine;
  }
}
