import 'dart:convert';

import 'package:traewelcross/utils/api_providers/api_models.dart';
import 'package:traewelcross/utils/api_providers/external/importer/importer.dart';
import 'package:traewelcross/utils/api_service.dart';
import 'package:traewelcross/utils/check_in_info.dart';
import "package:http/http.dart" as http;
import 'package:traewelcross/utils/shared.dart';

class DbImporter implements Importer {
  const DbImporter();
  @override
  Future<List<CheckInInfo>> fetchRides(Uri uri) async {
    final uuid = uri.queryParameters["vbid"];
    final api = getIt<ApiService>();
    if (uuid!.length != 36) {
      return Future.error("Invalid UUID");
    }
    final client = http.Client();
    final recon = await client.get(
      Uri.parse("https://www.bahn.de/web/api/angebote/verbindung/$uuid"),
    );
    if (recon.statusCode != 200)
      return Future.error(ImportErrorTypes.unexpectedResponse);
    final reconString = jsonDecode(recon.body)["hinfahrtRecon"];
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
    if (connectionRequest.statusCode != 201)
      return Future.error(ImportErrorTypes.unexpectedResponse);
    final connections = jsonDecode(
      connectionRequest.body,
    )["verbindungen"][0]["verbindungsAbschnitte"];
    List<CheckInInfo> checkIns = .empty(growable: true);
    for (var journeyLeg in connections) {
      final startStation = await api.station.autocomplete(
        query: journeyLeg["startHalt"]["name"],
      );
      final endStation = await api.station.autocomplete(
        query: journeyLeg["zielHalt"]["name"],
      );
      if (startStation.isEmpty || endStation.isEmpty) {
        return Future.error(ImportErrorTypes.noStationNameMatch);
      }
      final line = await api.station.getDepartures(
        stationId: startStation.first.id,
        when: DateTime.parse(journeyLeg["startHalt"]["abfahrt"]["sollzeit"]),
        type: .all,
      );
      final matches = MatchResult.matchCandidates([
        journeyLeg["verkehrsmittel"]["kurzText"],
        journeyLeg["verkehrsmittel"]["mittelText"],
        journeyLeg["verkehrsmittel"]["langText"],
      ], line.map<String>((d) => d.line!.name!).toList());
      Departure usedLine = line.firstWhere(
        (d) => d.line!.name == matches.first.candidate,
      );
      checkIns.add(
        .new(
          destination: endStation.first.name,
          destinationId: endStation.first.id,
          departure: startStation.first.name,
          departureId: startStation.first.id,
          departureTime: journeyLeg["startHalt"]["abfahrt"]["sollzeit"],
          plannedDeparture: journeyLeg["startHalt"]["abfahrt"]["sollzeit"],
          plannedArrival: journeyLeg["zielHalt"]["ankunft"]["sollzeit"],
          category: journeyLeg["verkehrsmittel"]["produktGattung"],
          lineName: usedLine.line!.name!,
          tripId: usedLine.tripId,
          attachToLastToot: false,
          arrivalTime: journeyLeg["zielHalt"]["ankunft"]["echtzeit"],
          visibility: .private,
          toot: false
        ),
      );
    }
    return checkIns;
  }
}
