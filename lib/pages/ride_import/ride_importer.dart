import 'package:intl/intl.dart';
import 'package:material_ui/material_ui.dart';
import 'package:traewelcross/components/alert_card.dart';
import 'package:traewelcross/components/app_bar_title.dart';
import 'package:traewelcross/components/main_scaffold.dart';
import 'package:traewelcross/components/ride_quick_view.dart';
import 'package:traewelcross/enums/trip_type.dart';
import 'package:traewelcross/enums/trip_visibility.dart';
import 'package:traewelcross/l10n/app_localizations.dart';
import 'package:traewelcross/pages/checkin/checkin.dart';
import 'package:traewelcross/pages/checkin/checkin_success.dart';
import 'package:traewelcross/utils/api_providers/api_models.dart';
import 'package:traewelcross/utils/api_providers/external/importer/importer.dart';
import 'package:traewelcross/utils/api_service.dart';
import 'package:traewelcross/utils/check_in_info.dart';
import 'package:traewelcross/utils/shared.dart';

class RideImporter extends StatefulWidget {
  const RideImporter({super.key, required this.uri});
  final Uri uri;
  @override
  State<RideImporter> createState() => _RideImporterState();
}

class _RideImporterState extends State<RideImporter> {
  late Future<ImportResult> cii;
  @override
  void initState() {
    super.initState();
    final importer = acceptedImportHosts[widget.uri.host]!;
    cii = importer.fetchRides(widget.uri);
  }

  @override
  Widget build(BuildContext context) {
    final localize = AppLocalizations.of(context)!;
    return MainScaffold(
      title: AppBarTitle(localize.importRide),
      body: FutureBuilder(
        future: cii,
        builder: (ctx, snp) {
          if (snp.connectionState == .waiting) {
            return Center(
              child: Column(
                mainAxisSize: .min,
                crossAxisAlignment: .center,
                spacing: 4,
                children: [
                  CircularProgressIndicator(),
                  Text(localize.importRideWaiting, textAlign: .center),
                ],
              ),
            );
          }
          if (snp.connectionState == .done) {
            if (snp.hasError) {
              return Center(
                child: Column(
                  mainAxisSize: .min,
                  crossAxisAlignment: .center,
                  spacing: 4,
                  children: [
                    Icon(
                      Icons.error,
                      color: Theme.of(context).colorScheme.error,
                      size: 32,
                    ),
                    Text(localize.importRideFailure, textAlign: .center),
                    if (snp.error is ImportErrorTypes)
                      Text(switch (snp.error as ImportErrorTypes) {
                        .noLineNameMatch =>
                          localize.importRideFailureNoLineNameMatch,
                        .noLineWithStation =>
                          localize.importRideFailureNoLineWithStation,
                        .noStationNameMatch =>
                          localize.importRideFailureNoStationNameMatch,
                        .unexpectedResponse =>
                          localize.importRideFailureUnexpectedResponse,
                      }, textAlign: .center)
                    else
                      Text(snp.error!.toString(), textAlign: .center),
                  ],
                ),
              );
            }
            if (snp.hasData) {
              final checkIns = snp.data!.checkIns;
              if (checkIns.isEmpty) {
                return Center(
                  child: Column(
                    mainAxisSize: .min,
                    crossAxisAlignment: .center,
                    spacing: 4,
                    children: [
                      Icon(
                        Icons.error,
                        color: Theme.of(context).colorScheme.error,
                        size: 32,
                      ),
                      Text(
                        localize.importRideFailureListEmpty,
                        textAlign: .center,
                      ),
                    ],
                  ),
                );
              }
              return ListView.builder(
                itemCount: checkIns.length,
                itemBuilder: (ctx, idx) {
                  final checkin = checkIns[idx];
                  final rideCard = RideQuickView(
                    rideData: Status(
                      id: 0,
                      uuid: "uuid",
                      body: "",
                      bodyMentions: [],
                      business: .commute,
                      visibility: .private,
                      likes: 0,
                      liked: false,
                      isLikable: false,
                      client: .new(
                        id: 0,
                        name: "Träwelcross",
                        privacyPolicyUrl: "",
                      ),
                      checkin: .new(
                        trip: 0,
                        hafasId: "",
                        category: checkin.category!,
                        lineName: checkin.lineName!,
                        journeyNumber: 0,
                        distance: 0,
                        points: 0,
                        duration: 0,
                        origin: .new(
                          station: .new(
                            id: checkin.departureId,
                            name: checkin.departure!,
                            latitude: 0,
                            longitude: 0,
                            areas: null,
                            identifiers: null,
                          ),
                          isArrivalDelayed: false,
                          isDepartureDelayed: false,
                          cancelled: false,
                          departurePlanned: checkin.plannedDeparture,
                        ),
                        destination: .new(
                          station: .new(
                            id: checkin.destinationId,
                            name: checkin.destination,
                            latitude: 0,
                            longitude: 0,
                            areas: null,
                            identifiers: null,
                          ),
                          arrivalPlanned: checkin.plannedArrival,
                          isArrivalDelayed: false,
                          isDepartureDelayed: false,
                          cancelled: false,
                        ),
                        operator: null,
                      ),
                      user: .new(
                        id: 0,
                        uuid: "uuid",
                        displayName: "Träwelcross",
                        username: "@traewelcross",
                        profilePicture: "rideimport",
                        preventIndex: true,
                      ),
                      tags: [],
                      createdAt: DateTime.now().toIso8601String(),
                    ),
                    authUserId: -1,
                    isScreenshot: true,
                    detailedView: true,
                  );
                  if (idx == 0) {
                    final errors = snp.data!.errorsOccured;
                    return Column(
                      mainAxisSize: .min,
                      spacing: 4,
                      children: [
                        if (errors.isEmpty)
                          AlertCard(
                            text: localize.importRideSuccess,
                            type: .success,
                          )
                        else ...[
                          AlertCard(
                            text: localize.importRideSemiSuccess,
                            type: .warning,
                          ),
                          AlertCard(
                            text: "",
                            type: .info,
                            child: Expanded(
                              child: Column(
                                mainAxisSize: .min,
                                spacing: 6,
                                children: [
                                  if (errors.contains(
                                    ImportErrorTypes.noLineNameMatch,
                                  ))
                                    Text(
                                      "- ${localize.importRideFailureNoLineNameMatch}",
                                    ),
                                  if (errors.contains(
                                    ImportErrorTypes.noLineWithStation,
                                  ))
                                    Text(
                                      "- ${localize.importRideFailureNoLineWithStation}",
                                    ),
                                  if (errors.contains(
                                    ImportErrorTypes.noStationNameMatch,
                                  ))
                                    Text(
                                      "- ${localize.importRideFailureNoStationNameMatch}",
                                    ),
                                  if (errors.contains(
                                    ImportErrorTypes.unexpectedResponse,
                                  ))
                                    Text(
                                      "- ${localize.importRideFailureUnexpectedResponse}",
                                    ),
                                ],
                              ),
                            ),
                          ),
                        ],
                        Padding(
                          padding: const EdgeInsets.fromLTRB(8, 0, 0, 0),
                          child: Row(
                            children: [
                              Text(
                                DateFormat.yMMMMEEEEd(
                                  Localizations.localeOf(context).languageCode,
                                ).format(
                                  DateTime.parse(checkin.plannedDeparture!),
                                ),
                                style: const TextStyle(
                                  fontWeight: FontWeight.w500,
                                  fontSize: 20,
                                ),
                              ),
                            ],
                          ),
                        ),
                        rideCard,
                        if (checkIns.length == 1) ...[
                          CheckInAdditionalInfo(cii: checkIns),
                          SizedBox(height: 16),
                        ],
                      ],
                    );
                  }
                  if (idx == checkIns.length - 1) {
                    return Column(
                      mainAxisSize: .min,
                      crossAxisAlignment: .stretch,
                      spacing: 4,
                      children: [
                        rideCard,
                        CheckInAdditionalInfo(cii: checkIns),
                        SizedBox(height: 16),
                      ],
                    );
                  }
                  return rideCard;
                },
              );
            }
            return const Center(child: Icon(Icons.error));
          }
          return const Center(child: Icon(Icons.error));
        },
      ),
    );
  }
}

class CheckInAdditionalInfo extends StatefulWidget {
  const CheckInAdditionalInfo({super.key, required this.cii});

  final List<CheckInInfo> cii;

  @override
  State<CheckInAdditionalInfo> createState() => _CheckInAdditionalInfoState();
}

class _CheckInAdditionalInfoState extends State<CheckInAdditionalInfo> {
  Future<void> beginCheckin() async {
    if (isCheckingIn) return;
    bool failedCheckin = false;
    final api = getIt<ApiService>();
    setState(() {
      isCheckingIn = true;
    });
    List<CheckInRequest> cir = [];
    cir = widget.cii
        .map<CheckInRequest>(
          (i) => .fromCheckInInfo(
            cii: i,
            force: false,
            type: tripType,
            visi: tripVisi,
          ),
        )
        .toList();
    for (CheckInRequest request in cir) {
      final response = await api.checkin.checkIn(request);
      if (!response.wasSuccess) {
        failedCheckin = true;
      }
    }
    if (!mounted) return;
    Navigator.push(
      context,
      MaterialPageRoute(
        builder: (ctx) => CheckinSuccess(
          continueSuccess: !failedCheckin,
          statusInfo: .new(
            points: Points(
              points: 0,
              calculation: .new(base: 0, distance: 0, factor: 0, reason: 0),
            ),
            status: .new(
              id: 0,
              uuid: "uuid",
              body: "body",
              bodyMentions: [],
              business: tripType,
              visibility: tripVisi,
              likes: 0,
              liked: false,
              isLikable: false,
              client: null,
              checkin: .new(
                trip: 0,
                hafasId: "hafasId",
                category: "",
                lineName: "Import",
                journeyNumber: 0,
                distance: 0,
                points: 0,
                duration: 0,
                origin: .new(
                  station: .new(
                    id: widget.cii.first.departureId,
                    name: widget.cii.first.departure!,
                    latitude: 0,
                    longitude: 0,
                    areas: null,
                    identifiers: null,
                  ),
                  isArrivalDelayed: false,
                  isDepartureDelayed: false,
                  cancelled: false,
                ),
                destination: .new(
                  station: .new(
                    id: widget.cii.last.destinationId,
                    name: widget.cii.last.destination,
                    latitude: 0,
                    longitude: 0,
                    areas: null,
                    identifiers: null,
                  ),
                  isArrivalDelayed: false,
                  isDepartureDelayed: false,
                  cancelled: false,
                ),
                operator: null,
              ),
              user: .new(
                id: 0,
                uuid: "uuid",
                displayName: "displayName",
                username: "username",
                profilePicture: "profilePicture",
                preventIndex: false,
              ),
              tags: [],
              createdAt: DateTime.now().toIso8601String(),
            ),
          ),
        ),
      ),
    );
    setState(() {
      isCheckingIn = false;
    });
  }

  bool isCheckingIn = false;
  TripType tripType = .private;
  TripVisibilityEnum tripVisi = .followerOnly;
  @override
  Widget build(BuildContext context) {
    final localize = AppLocalizations.of(context)!;
    return Column(
      spacing: 4,
      mainAxisSize: .min,
      children: [
        TripTypeSelection(selectedType: tripType.value, onTypeChanged: (i) => setState(() => tripType = TripType.fromValue(i.first))),
        TripVisibility(selectedVisibility: tripVisi.value, onVisibilityChanged: (i) => setState(() => tripVisi = TripVisibilityEnum.fromValue(i.first))),
        FilledButton.icon(
          onPressed: () => beginCheckin(),
          label: Text(localize.checkIn),
          icon: isCheckingIn
              ? Transform.scale(
                  scale: 0.5,
                  child: const CircularProgressIndicator(strokeWidth: 8),
                )
              : const Icon(Icons.check),
        ),
      ],
    );
  }
}
