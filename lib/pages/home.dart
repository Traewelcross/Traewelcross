import 'dart:async';

import 'package:flutter/foundation.dart';
import 'package:material_ui/material_ui.dart';
import 'package:package_info_plus/package_info_plus.dart' as pkg;
import 'package:shared_preferences/shared_preferences.dart';
import 'package:terminate_restart/terminate_restart.dart';
import 'package:traewelcross/components/alert_card.dart';
import 'package:traewelcross/components/dashboard.dart';
import 'package:traewelcross/components/profile_navigation_button.dart';
import 'package:traewelcross/components/progress_bar.dart';
import 'package:traewelcross/config/config.dart';
import 'package:traewelcross/l10n/app_localizations.dart';
import 'package:traewelcross/pages/checkin/select_connection.dart';
import 'package:traewelcross/pages/login/oauth_login.dart';
import 'package:traewelcross/pages/ride_import/ride_import_begin.dart';
import 'package:traewelcross/pages/testpad.dart';
import 'package:traewelcross/utils/api_providers/api_models.dart';
import 'package:traewelcross/utils/api_service.dart';
import 'package:geolocator/geolocator.dart';

import 'package:traewelcross/utils/shared.dart';
import 'package:traewelcross/utils/volume_buttons.dart';

class Home extends StatefulWidget {
  const Home({super.key, required this.scrollController});
  final ScrollController scrollController;
  @override
  State<Home> createState() => _HomeState();
}

class _HomeState extends State<Home> {
  final _scrollController = ScrollController();
  final _stationController = TextEditingController();
  final FocusNode _stationFocus = FocusNode();
  final DashboardController _dashboardController = DashboardController();
  List<Station> history = [];
  StreamSubscription<VolumeEvent>? _volumeSubscription;

  bool stationFocus = false;
  bool typedText = false;
  bool gotResults = false;
  bool isUserSearch = false;
  bool isLocating = false;
  List<dynamic> results = [];
  Timer? debounce;

  void _checkInAtStation(Station station) {
    Navigator.push(
      context,
      MaterialPageRoute(
        builder: (BuildContext context) =>
            SelectConnection(stationId: station.id, stationName: station.name),
      ),
    );
  }
  void _openImport() {
    Navigator.push(context, MaterialPageRoute(builder: (ctx) => RideImportBegin()));
  }
  Future<void> _checkInGPSStation() async {
    if (!mounted || isLocating) return;
    setState(() {
      isLocating = true;
    });
    final pos = await _determinePosition();
    if (pos == null) {
      if (!mounted) return;
      setState(() {
        isLocating = false;
      });
      return;
    }
    if (!mounted) return;
    final apiService = getIt<ApiService>();
    Station station;
    try {
      station = await apiService.station.getNearestStation(
        pos.latitude,
        pos.longitude,
      );
    } on TimeoutException {
      if (!mounted) return;
      setState(() {
        isLocating = false;
      });
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(
          content: Text(AppLocalizations.of(context)!.geoLocationTookTooLong),
          duration: Duration(seconds: 6),
          action: SnackBarAction(
            label: AppLocalizations.of(context)!.retry,
            onPressed: () => _checkInGPSStation(),
          ),
        ),
      );
      return;
    }
    if (!mounted) return;
    setState(() {
      isLocating = false;
    });
    _checkInAtStation(station);
  }

  void _typedText() {
    debounce?.cancel();

    final searchTerm = _stationController.text.trim();
    final bool newIsUserSearch = searchTerm.startsWith('@');

    setState(() {
      // If the search type changed (e.g., user added/removed '@'), clear old results.
      if (isUserSearch != newIsUserSearch) {
        results = [];
      }
      // Update the search type for the current build and for the API call.
      isUserSearch = newIsUserSearch;

      if (searchTerm.isEmpty) {
        typedText = false;
        _loadHistory();
      } else {
        typedText = true;
        gotResults = false;
      }
    });

    if (searchTerm.isEmpty) {
      return;
    }

    debounce = Timer(const Duration(milliseconds: 10), () async {
      if (searchTerm != _stationController.text.trim()) {
        return;
      }

      final apiService = getIt<ApiService>();
      List<dynamic> newResults = [];
      String? error;

      try {
        if (!isUserSearch) {
          final response = await apiService.station.autocomplete(
            query: searchTerm,
          );
          newResults = response;
        } else {
          if (searchTerm.length == 1) {
            return;
          }
          final userQuery = searchTerm.substring(1);
          newResults = await apiService.user.searchUser(userQuery);
        }
      } catch (e) {
        error = e.toString();
      }

      if (!mounted) return;

      if (kDebugMode && searchTerm == "testpad") {
        Navigator.push(
          context,
          MaterialPageRoute(builder: (context) => Testpad()),
        );
      }

      if (searchTerm == _stationController.text.trim()) {
        if (error == null) {
          setState(() {
            gotResults = true;
            results = newResults;
          });
        } else {
          ScaffoldMessenger.of(context).showSnackBar(
            SnackBar(
              content: Text(
                AppLocalizations.of(context)!.genericErrorSnackBar + error,
              ),
            ),
          );
          setState(() {
            gotResults = true;
          });
        }
      }
    });
  }

  Future<void> _getHistory() async {
    final apiService = getIt<ApiService>();
    final response = await apiService.user.getHistory();
    // Refresh User Info to potentially update
    if (!mounted) return;
    setState(() {
      history.addAll(response);
    });
  }

  void _loadHistory() {
    setState(() {
      typedText = true;
      gotResults = true;
      isUserSearch = false;
      results = history;
    });
  }

  // Irrelavant since we now renew automatically
  /*Future<void> _checkTokenExpire() async {
    final apiService = getIt<ApiService>();
    final client = await apiService.getAuthenticatedClient();
    final expiration = client?.credentials.expiration;
    if (expiration != null &&
        !expiration.isBefore(DateTime.now()) &&
        expiration.isBefore(DateTime.now().add(Duration(days: 31)))) {
      if (!mounted) return;
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(
          content: Text(AppLocalizations.of(context)!.authTokenAboutToExpire),
          action: SnackBarAction(
            label: AppLocalizations.of(context)!.renew,
            onPressed: () => Navigator.push(
              context,
              MaterialPageRoute(builder: (context) => AccountPreferences()),
            ),
          ),
          duration: Duration(seconds: 3),
        ),
      );
    }
  }*/

  Future<void> _isAppUpdate() async {
    bool isUpdate = false;
    final packageInfo = await pkg.PackageInfo.fromPlatform();
    final currentBuildNumber = int.parse(packageInfo.buildNumber);
    final lastBuildNumber =
        await SharedPreferencesAsync(
          options: SharedPreferencesOptions(),
        ).getInt("buildNumber") ??
        0;
    if (currentBuildNumber > lastBuildNumber) {
      isUpdate = true;
    }
    if (!isUpdate) return;
    await SharedPreferencesAsync(
      options: SharedPreferencesOptions(),
    ).setInt("buildNumber", currentBuildNumber);
    //TODO: remove in future release
    if (getIt<Config>().notification.notificationsEnabled &&
        !getIt<Config>().notification.hasMigrated) {
      await globalPushManager.initializeNotifications();
      globalPushManager.registerDevice(
        (await getIt<ApiService>().getAuthenticatedClient()),
      );
      getIt<Config>().notification.hasMigrated = true;
    }
    if(!mounted) return;
    SharedFunctions.sendSnackBar(AppLocalizations.of(context)!.updateNotify);
    // TODO: Display Update SnackBar (give option to view changelog)
  }

  @override
  void initState() {
    super.initState();
    WidgetsBinding.instance.addPostFrameCallback((_) {
      if (!mounted) return;
      _volumeSubscription = VolumeButtonService().stream.listen((e) {
        if (!mounted || ModalRoute.of(context)?.isCurrent != true) return;
        if (e.action == .held) {
          _checkInGPSStation();
        }
      });
      if (getIt<Config>().misc.needsRelogin) {
        Navigator.of(context).push(
          MaterialPageRoute(
            builder: (context) {
              return OauthLogin(
                onLoginSuccess: () => TerminateRestart.instance.restartApp(
                  options: TerminateRestartOptions(terminate: true),
                ),
                relogin: true,
              );
            },
          ),
        );
        return;
      }
    });
    _getHistory();
    _stationController.addListener(_typedText);
    _stationFocus.addListener(() {
      if (_stationFocus.hasFocus) {
        if (_stationController.text.isEmpty) {
          _loadHistory();
        } else {
          setState(() {
            typedText = true;
          });
        }
      } else {
        setState(() {
          typedText = false;
        });
      }
    });
    _isAppUpdate();
  }

  @override
  void dispose() {
    _scrollController.dispose();
    _stationController.dispose();
    _stationFocus.dispose();
    _volumeSubscription?.cancel();
    debounce?.cancel();
    super.dispose();
  }

  Future<Position?> _determinePosition() async {
    bool serviceEnabled;
    LocationPermission permission;

    serviceEnabled = await Geolocator.isLocationServiceEnabled();
    if (!serviceEnabled) {
      if (!mounted) return null;
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(content: Text(AppLocalizations.of(context)!.locationDisabled)),
      );
      return null;
    }

    permission = await Geolocator.checkPermission();
    if (permission == LocationPermission.denied) {
      permission = await Geolocator.requestPermission();
      if (permission == LocationPermission.denied) {
        if (!mounted) return null;
        ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(
            content: Text(AppLocalizations.of(context)!.locationNotAllowed),
          ),
        );
        return null;
      }
    }

    if (permission == LocationPermission.deniedForever) {
      if (!mounted) return null;
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(
          content: Text(AppLocalizations.of(context)!.locationDenyForever),
          action: SnackBarAction(
            label: AppLocalizations.of(context)!.yes,
            onPressed: () => Geolocator.openAppSettings(),
          ),
        ),
      );
      return null;
    }

    Future<Position?> pos;
    try {
      pos = Geolocator.getCurrentPosition(
        locationSettings: LocationSettings(timeLimit: Duration(seconds: 8)),
      );
    } on TimeoutException {
      if (!mounted) return null;
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(
          content: Text(AppLocalizations.of(context)!.geoLocationTookTooLong),
          duration: Duration(seconds: 6),
        ),
      );
      setState(() {
        isLocating = false;
      });
      return null;
    }
    return pos;
  }

  String _getArea(List<Area>? areas) {
    String areaString = "";
    String defaultString = "";
    if (areas == null) {
      return "";
    }
    for (var area in areas) {
      if (area.standard) {
        defaultString = area.name;
      } else {
        areaString += area.name;
      }
    }
    if (defaultString.isEmpty && areaString.isEmpty) {
      return "";
    }
    if (defaultString.isEmpty) {
      return "— $areaString";
    }
    if (areaString.isEmpty) {
      return "— $defaultString";
    }
    return " — $defaultString, $areaString";
  }

  String _getRIL(Station station) {
    if (station.identifiers == null) {
      return "";
    }
    final identList = station.identifiers!;
    final ril100 = identList.where((ident) => ident.type == "de_db_ril100");
    return ril100.isEmpty ? "" : " [${ril100.first.identifier}]";
  }

  @override
  Widget build(BuildContext context) {
    final localize = AppLocalizations.of(context)!;
    final scrollController = ScrollController();
    return RefreshIndicator(
      onRefresh: () async {
        await Future.wait([_getHistory(), _dashboardController.refresh()]);
      },
      child: CustomScrollView(
        controller: widget.scrollController,
        physics: const AlwaysScrollableScrollPhysics(),
        slivers: [
          SliverToBoxAdapter(
            child: Card(
              clipBehavior: Clip.hardEdge,
              child: Column(
                children: [
                  Padding(
                    padding: const EdgeInsets.symmetric(horizontal: 16),
                    child: TextField(
                      controller: _stationController,
                      focusNode: _stationFocus,
                      decoration: InputDecoration(
                        border: InputBorder.none,
                        hintText: localize.homeCheckInPlaceholder,
                        suffixIcon: isLocating
                            ? Transform.scale(
                                scale: 0.5,
                                child: CircularProgressIndicator(
                                  strokeWidth: 8,
                                ),
                              )
                            : Row(
                              mainAxisSize: .min,
                              spacing: 4,
                              children: [
                                IconButton(onPressed: () => _openImport(), icon: const Icon(Icons.file_download_outlined)),
                                IconButton(
                                    onPressed: () async {
                                      try {
                                        await _checkInGPSStation().timeout(
                                          Duration(seconds: 15),
                                        );
                                      } on TimeoutException {
                                        if (!context.mounted) return;
                                        ScaffoldMessenger.of(context).showSnackBar(
                                          SnackBar(
                                            content: Text(
                                              AppLocalizations.of(
                                                context,
                                              )!.geoLocationTookTooLong,
                                            ),
                                            duration: Duration(seconds: 6),
                                          ),
                                        );
                                        setState(() {
                                          isLocating = false;
                                        });
                                      }
                                    },
                                    icon: const Icon(Icons.my_location),
                                  ),
                              ],
                            ),
                      ),
                    ),
                  ),
                  AnimatedContainer(
                    duration: const Duration(milliseconds: 300),
                    curve: Curves.easeInOut,
                    height: typedText ? 300 : 0,
                    child: ClipRRect(
                      child: Column(
                        children: [
                          if (!gotResults) const ProgressBar(),
                          Expanded(
                            child: Scrollbar(
                              controller: scrollController,
                              thumbVisibility: true,
                              child: ListView.builder(
                                controller: scrollController,
                                itemCount: results.length,
                                itemBuilder: (BuildContext context, int i) {
                                  return Column(
                                    children: [
                                      if (i == 0)
                                        Row(
                                          children: [
                                            Padding(
                                              padding: const EdgeInsets.all(
                                                8.0,
                                              ),
                                              child: Text(
                                                isUserSearch
                                                    ? localize.users
                                                    : localize.stops,
                                                style: TextStyle(fontSize: 24),
                                                textAlign: TextAlign.start,
                                              ),
                                            ),
                                          ],
                                        ),
                                      if (!isUserSearch) ...[
                                        InkWell(
                                          onTap: () {
                                            _checkInAtStation(
                                              results[i] as Station,
                                            );
                                          },
                                          child: Padding(
                                            padding: const EdgeInsets.symmetric(
                                              horizontal: 8.0,
                                              vertical: 8.0,
                                            ),
                                            child: Row(
                                              children: [
                                                if ((results[i] as Station)
                                                        .home ??
                                                    false) ...[
                                                  const Icon(Icons.home),
                                                ] else ...[
                                                  if ((results[i] as Station)
                                                          .history ??
                                                      false) ...[
                                                    const Icon(Icons.history),
                                                  ] else ...[
                                                    const Icon(Icons.train),
                                                  ],
                                                ],
                                                const SizedBox(width: 16),
                                                Expanded(
                                                  child: RichText(
                                                    text: TextSpan(
                                                      children: [
                                                        TextSpan(
                                                          text:
                                                              "${(results[i] as Station).name}${_getRIL(results[i])}",
                                                          style:
                                                              Theme.of(context)
                                                                  .textTheme
                                                                  .bodyMedium,
                                                        ),
                                                        TextSpan(
                                                          text: _getArea(
                                                            (results[i]
                                                                    as Station)
                                                                .areas,
                                                          ),
                                                          style:
                                                              Theme.of(context)
                                                                  .textTheme
                                                                  .bodyMedium!
                                                                  .copyWith(
                                                                    fontSize:
                                                                        11,
                                                                  ),
                                                        ),
                                                      ],
                                                    ),
                                                  ),
                                                ),
                                              ],
                                            ),
                                          ),
                                        ),
                                      ] else ...[
                                        ProfileNavigationButton(
                                          user: results[i] as User,
                                          appendUsername: true,
                                        ),
                                      ],
                                    ],
                                  );
                                },
                              ),
                            ),
                          ),
                        ],
                      ),
                    ),
                  ),
                ],
              ),
            ),
          ),
          Alerts(appAlerts: false),
          Alerts(appAlerts: true),
          Dashboard(
            controller: _dashboardController,
            scrollController: widget.scrollController,
          ),
        ],
      ),
    );
  }
}

class Alerts extends StatefulWidget {
  const Alerts({super.key, required this.appAlerts});
  final bool appAlerts;
  @override
  State<Alerts> createState() => _AlertsState();
}

class _AlertsState extends State<Alerts> {
  late final Future<List<Alert>> _alerts;
  Future<List<Alert>> _getAlerts() async {
    final apiService = getIt<ApiService>();
    return await apiService.alert.get();
  }

  Future<List<Alert>> _getAppAlerts() async {
    final apiService = getIt<ApiService>();
    return await apiService.alert.getAppAlerts();
  }

  @override
  void initState() {
    super.initState();
    _alerts = widget.appAlerts ? _getAppAlerts() : _getAlerts();
  }

  @override
  Widget build(BuildContext context) {
    return FutureBuilder(
      future: _alerts,
      builder: (context, asyncSnapshot) {
        if (asyncSnapshot.connectionState == ConnectionState.done &&
            asyncSnapshot.hasData) {
          return SliverList.builder(
            itemCount: asyncSnapshot.data!.length,
            itemBuilder: (context, index) {
              final alert = asyncSnapshot.data![index];
              return AlertCard(
                text: alert.translations
                    .firstWhere(
                      (e) =>
                          e.locale ==
                          Localizations.localeOf(context).languageCode,
                      orElse: () => alert.translations.first,
                    )
                    .content,
                title: alert.translations
                    .firstWhere(
                      (e) =>
                          e.locale ==
                          Localizations.localeOf(context).languageCode,
                      orElse: () => alert.translations.first,
                    )
                    .title,
                type: alert.type,
                url: alert.url ?? alert.translations
                    .firstWhere(
                      (e) =>
                          e.locale ==
                          Localizations.localeOf(context).languageCode,
                      orElse: () => alert.translations.first,
                    )
                    .url,
              );
            },
          );
        }
        return SliverToBoxAdapter(child: SizedBox(height: 0));
      },
    );
  }
}
