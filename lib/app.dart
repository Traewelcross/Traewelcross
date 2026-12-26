import 'dart:async';
import 'dart:io';
import 'dart:math';
import 'package:dynamic_color/dynamic_color.dart';
import 'package:flex_color_scheme/flex_color_scheme.dart';
import 'package:material_ui/material_ui.dart';
import 'package:flutter_local_notifications/flutter_local_notifications.dart';
import 'package:flutter_svg/svg.dart';
import 'package:provider/provider.dart';
import 'package:shared_preferences/shared_preferences.dart';
import 'package:traewelcross/components/app_bar_title.dart';
import 'package:traewelcross/components/main_scaffold.dart';
import 'package:traewelcross/components/own_profile_picture.dart';
import 'package:traewelcross/components/ride_icon_tag.dart';
import 'package:traewelcross/components/time_progress.dart';
import 'package:traewelcross/config/config.dart';
import 'package:traewelcross/enums/error_type.dart';
import 'package:traewelcross/pages/detailed_ride_view.dart';
import 'package:traewelcross/pages/error_page.dart';
import 'package:traewelcross/pages/home.dart';
import 'package:traewelcross/pages/notifications.dart';
import 'package:traewelcross/pages/login/oauth_login.dart';
import 'package:traewelcross/pages/on_the_move.dart';
import 'package:traewelcross/pages/preferences/preferences.dart';
import 'package:traewelcross/pages/profile_view.dart';
import 'package:traewelcross/pages/ride_import/ride_import_begin.dart';
import 'package:traewelcross/pages/stats/statistics.dart';
import 'package:traewelcross/pages/tickets/ticket_list.dart';
import 'package:traewelcross/pages/unavailable_service.dart';
import 'package:traewelcross/push_notify/push_common.dart';
import 'package:traewelcross/utils/api_providers/api_models.dart';
import 'package:traewelcross/utils/api_service.dart';
import 'package:traewelcross/utils/custom_providers.dart';
import 'package:traewelcross/utils/authentication.dart';
import 'package:traewelcross/utils/color_scheme.dart';
import 'package:traewelcross/utils/deeplink_service.dart';
import 'package:traewelcross/utils/error_info.dart';
import 'package:traewelcross/utils/ride_icon_tag_info.dart';
import 'package:traewelcross/utils/shared.dart';
import 'package:traewelcross/utils/volume_buttons.dart';
import 'package:watch_it/watch_it.dart';
import 'pages/app_info.dart';
import 'l10n/app_localizations.dart';

class App extends WatchingWidget {
  const App({super.key});
  ColorScheme getColorScheme(
    Color? accentColor,
    bool useSystemAccent,
    ColorScheme? dynamicColor,
    Brightness brightness,
  ) {
    if (useSystemAccent && dynamicColor != null) {
      // https://github.com/material-foundation/flutter-packages/issues/649
      return dynamicColor;
    }
    if (accentColor != null) {
      return ColorScheme.fromSeed(
        seedColor: accentColor,
        brightness: brightness,
        dynamicSchemeVariant: DynamicSchemeVariant.content,
      );
    }
    if (brightness == Brightness.dark) {
      return tcColorSchemeDark;
    }
    return tcColorSchemeLight;
  }

  Color getCardColor(ColorScheme scheme) {
    if (scheme.brightness == Brightness.dark) {
      return Color.alphaBlend(
        (scheme).primaryContainer.withValues(alpha: 0.02),
        (scheme).surface,
      );
    }
    return Color.alphaBlend(
      (scheme).primaryContainer.withValues(alpha: .1),
      (scheme).surface,
    );
  }

  @override
  Widget build(BuildContext context) {
    /*final config = watchValue(
      (Config c) => _AppearanceData(
        useSystemAccent: c.appearance.useSystemAccent,
        accentColor: c.appearance.accentColor,
        themeMode: c.appearance.themeMode,
      ),
    );*/
    final useSystemAccent = watchPropertyValue(
      (Config c) => c.appearance.useSystemAccent,
    );
    final accentColor = watchPropertyValue(
      (Config c) => c.appearance.accentColor,
    );
    final themeMode = watchPropertyValue((Config c) => c.appearance.themeMode);
    final fontFamily = watchPropertyValue((Config c) => c.appearance.fontFam);
    final blackerBlack = watchPropertyValue(
      (Config c) => c.appearance.blackerBlack,
    );
    return ChangeNotifierProvider(
      create: (context) => AppState(),
      child: DynamicColorBuilder(
        builder: (ColorScheme? lightDynamic, ColorScheme? darkDynamic) {
          final lightColorScheme = getColorScheme(
            accentColor,
            useSystemAccent,
            lightDynamic,
            Brightness.light,
          );
          final darkColorScheme = getColorScheme(
            accentColor,
            useSystemAccent,
            darkDynamic,
            Brightness.dark,
          );
          return MaterialApp(
            navigatorKey: getIt<GlobalKey<NavigatorState>>(),
            locale: getIt<Config>().language.langCode == null
                ? null
                : Locale(getIt<Config>().language.langCode!),
            scaffoldMessengerKey: getIt<GlobalKey<ScaffoldMessengerState>>(),
            title: "Träwelcross",
            localizationsDelegates: [
              AppLocalizations.delegate,
              ...GlobalMaterialLocalizations.delegates,
            ],
            supportedLocales: AppLocalizations.supportedLocales,
            theme: FlexThemeData.light(
              useMaterial3: true,
              colorScheme: lightColorScheme,
              fontFamily: fontFamily == "system" ? null : fontFamily,
              fontFamilyFallback: ["Outfit", "SUSE"],
              //cardColor: getCardColor(lightColorScheme),
            ),
            darkTheme: FlexThemeData.dark(
              useMaterial3: true,
              colorScheme: !blackerBlack ? darkColorScheme : null,
              fontFamily: fontFamily == "system" ? null : fontFamily,
              fontFamilyFallback: ["Outfit", "SUSE"],
              darkIsTrueBlack: blackerBlack,
              colors: blackerBlack
                  ? .from(
                      primary: darkColorScheme.primary,
                      secondary: darkColorScheme.secondary,
                      tertiary: darkColorScheme.tertiary,
                      primaryContainer: darkColorScheme.primaryContainer,
                      secondaryContainer: darkColorScheme.secondaryContainer,
                      tertiaryContainer: darkColorScheme.tertiaryContainer,
                      error: darkColorScheme.error,
                      errorContainer: darkColorScheme.errorContainer,
                      brightness: .dark,
                    )
                  : null,
              //cardColor: getCardColor(darkColorScheme),
            ),
            themeMode: themeMode,
            home: const AppHome(),
          );
        },
      ),
    );
  }
}

class AppState extends ChangeNotifier {}

class AppHome extends StatefulWidget {
  const AppHome({super.key});
  @override
  State<AppHome> createState() => _AppHomeState();
}

class _AppHomeState extends State<AppHome> {
  void _coldNotificationBootHandler() async {
    final NotificationAppLaunchDetails? launchDetails =
        await FlutterLocalNotificationsPlugin()
            .getNotificationAppLaunchDetails();
    if (launchDetails == null) return;
    if (launchDetails.didNotificationLaunchApp) {
      onDidReceiveNotificationResponse(
        launchDetails.notificationResponse ??
            NotificationResponse(
              notificationResponseType:
                  NotificationResponseType.selectedNotification,
            ),
      );
    }
  }

  @override
  void initState() {
    super.initState();
    // Schedule the deep link initialization to run after the first frame so we are logged in and can open a restricted status
    WidgetsBinding.instance.addPostFrameCallback((_) {
      final config = getIt<Config>();
      if (mounted) {
        getIt<DeepLinkService>().init(
          onLoginSuccess: () {
            if (mounted) setState(() {});
          },
        );
        if (Platform.isAndroid || Platform.isIOS) {
          _coldNotificationBootHandler();
        }
        // This technically allows for the user to launch the app 15 times and get asked to rate it without ever logging in but eh, who cares
        config.misc.launchCount++;
        if (config.misc.launchCount == 15) {
          globalPushManager.askForReview();
        }
        if (config.misc.enableLogging) {
          SharedFunctions.sendSnackBar(
            AppLocalizations.of(context)!.loggingActive,
            duration: .new(seconds: 5),
          );
        }
        if (config.christmas.active && !config.christmas.hideStartupMessage) {
          SharedFunctions.sendSnackBar(
            AppLocalizations.of(context)!.jollyModeActive,
            duration: .new(seconds: 5),
          );
        }
      }
    });
  }

  @override
  void dispose() {
    super.dispose();
  }

  Future<void> _setupNotification() async {
    final authService = getIt<AuthService>();
    final notificationSettings = getIt<Config>().notification;
    final push = globalPushManager;
    if (notificationSettings.notificationsEnabled) {
      await push.initializeNotifications();
      final client = await authService.getAuthenticatedClient();
      if (!notificationSettings.hasBeenRegistered) {
        final status = await push.registerDevice(client);
        if (status) {
          notificationSettings.hasBeenRegistered = true;
        }
      } else {
        notificationSettings.fcmToken = await push.checkAndSyncToken(
          notificationSettings.fcmToken,
          client,
        );
      }
    }
  }

  Future<bool> _setupData() async {
    final authService = getIt<AuthService>();
    final isLoggedIn = await authService.isLoggedIn();
    if (getIt<Config>().misc.needsRelogin) return false;
    if (isLoggedIn) {
      try {
        final apiService = getIt<ApiService>();
        await apiService.getUserFull(withId: true);
        final res = await apiService.notification.getNotificationCount();
        getIt<UnreadCountProvider>().setCount(res);
        _setupNotification();
        return true;
      } on TimeoutException {
        if (!mounted) return false;
        Navigator.push(
          context,
          MaterialPageRoute(
            builder: (context) => ErrorPage(
              errorInfo: ErrorInfo(
                "Login Issue",
                type: ErrorType.httpError,
                exception: Exception("Request timed out after 10 seconds"),
              ),
            ),
          ),
        );
        return false;
      } on UnavailableException {
        final buildCtx =
            getIt<GlobalKey<NavigatorState>>().currentState?.context;
        if (!buildCtx!.mounted) return false;
        Navigator.pushReplacement(
          buildCtx,
          MaterialPageRoute(builder: (ctx) => UnavailableService()),
        );
        return false;
      } catch (e) {
        if (!mounted) return false;
        Navigator.push(
          context,
          MaterialPageRoute(
            builder: (context) => ErrorPage(
              errorInfo: ErrorInfo(
                "Login Issue",
                type: ErrorType.logInError,
                exception: e,
              ),
            ),
          ),
        );
        return false;
      }
    } else {
      return false;
    }
  }

  @override
  Widget build(BuildContext context) {
    return FutureBuilder<bool>(
      future: _setupData(),
      builder: (context, snapshot) {
        if (snapshot.connectionState == ConnectionState.waiting) {
          return const Scaffold(
            body: Center(child: CircularProgressIndicator()),
          );
        }
        if (snapshot.hasError) {
          return Scaffold(
            body: Center(
              child: Text(
                "Something went wrong while trying to find out if the user is authenticated:\n${snapshot.error}",
              ),
            ),
          );
        }
        if (snapshot.data == true) {
          return const Chrome();
        } else {
          return OauthLogin(onLoginSuccess: () => setState(() {}));
        }
      },
    );
  }
}

class _Tab {
  final Widget page;
  final NavigationDestination destination;
  final Widget title;
  final List<Widget>? actions;

  const _Tab({
    required this.page,
    required this.destination,
    required this.title,
    this.actions,
  });
}

class Chrome extends WatchingStatefulWidget {
  const Chrome({super.key});
  @override
  State<Chrome> createState() => _ChromeState();
}

class _ChromeState extends State<Chrome> {
  var selectedPageIndex = 0;
  late ScrollController _scrollController;

  @override
  void initState() {
    super.initState();
    _scrollController = ScrollController();
    _scrollController.addListener(() {
      if (!_scrollController.hasClients) return;
      getIt<AppBarState>().setScrolled(_scrollController.offset > 50);
    });
  }

  @override
  void dispose() {
    _scrollController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context)!;
    final notifyCount = watchIt<UnreadCountProvider>().unreadCount;

    final tabs = [
      _Tab(
        page: Home(scrollController: _scrollController),
        title: const HomeTitle(),
        destination: NavigationDestination(
          icon: const Icon(Icons.home),
          label: l10n.navHome,
        ),
        actions: [
          if (!getIt<Config>().behavior.hideTicketButton)
            IconButton(
              onPressed: () => Navigator.push(
                context,
                MaterialPageRoute(builder: (ctx) => TicketList()),
              ),
              icon: const Icon(Icons.qr_code),
            ),
          IconButton(
            onPressed: () => Navigator.push(
              context,
              MaterialPageRoute(builder: (ctx) => RideImportBegin()),
            ),
            icon: const Icon(Icons.file_download_outlined),
          ),
        ],
      ),
      _Tab(
        page: OnTheMove(scrollController: _scrollController),
        title: AppBarTitle(l10n.navOTM),
        destination: NavigationDestination(
          icon: const Icon(Icons.commute),
          label: l10n.navOTM,
        ),
      ),
      _Tab(
        page: NotificationsView(scrollController: _scrollController),
        title: AppBarTitle(l10n.navNotify),
        destination: NavigationDestination(
          icon: notifyCount > 0
              ? Badge.count(
                  count: notifyCount,
                  child: const Icon(Icons.notifications),
                )
              : const Icon(Icons.notifications),
          label: l10n.navNotify,
        ),
        actions: [
          IconButton(
            onPressed: () {
              getIt<ApiService>().notification.markAllRead();
              if (!context.mounted) return;
              getIt<UnreadCountProvider>().reset();
            },
            icon: const Icon(Icons.done_all),
          ),
        ],
      ),
      _Tab(
        page: const Statistics(),
        title: AppBarTitle(l10n.stats),
        destination: NavigationDestination(
          icon: const Icon(Icons.bar_chart),
          label: l10n.stats,
        ),
      ),
      _Tab(
        page: ProfileView(
          isOtherUser: false,
          scrollController: _scrollController,
          tempScrollController: false,
        ),
        title: AppBarTitle(l10n.navProfile),
        destination: NavigationDestination(
          icon: OwnProfilePicture(maxWidth: 42),
          label: l10n.navProfile,
        ),
        actions: [
          IconButton(
            onPressed: () {
              Navigator.push(
                context,
                MaterialPageRoute(builder: (context) => const AppInfo()),
              );
            },
            icon: const Icon(Icons.info),
          ),
          IconButton(
            onPressed: () {
              Navigator.push(
                context,
                MaterialPageRoute(builder: (context) => Preferences()),
              );
            },
            icon: const Icon(Icons.settings),
          ),
        ],
      ),
    ];

    if (selectedPageIndex >= tabs.length) {
      selectedPageIndex = tabs.length - 1;
    }

    final selectedTab = tabs[selectedPageIndex];

    return MainScaffold(
      title: selectedTab.title,
      floatingActionButton: getIt<Config>().behavior.showVolBtnIndicator
          ? FloatingActionButton(
              onPressed: null,
              child: VolumeButtonService().buildHoldProgressIndicator(),
            )
          : null,
      bottomNavigationBar: Column(
        mainAxisSize: .min,
        children: [
          if (getIt<Config>().behavior.showActiveRideCard) ActiveRideCard(),
          NavigationBar(
            backgroundColor: Theme.of(
              context,
            ).navigationBarTheme.backgroundColor,
            destinations: tabs.map((t) => t.destination).toList(),
            selectedIndex: selectedPageIndex,
            onDestinationSelected: (value) {
              if (value == selectedPageIndex) {
                if (_scrollController.hasClients) {
                  _scrollController.animateTo(
                    0,
                    duration: Duration(
                      milliseconds: min(
                        ((_scrollController.offset / 3).floor()),
                        1500,
                      ),
                    ),
                    curve: Curves.easeOut,
                  );
                }
              } else {
                getIt<AppBarState>().setScrolled(false);
              }
              setState(() {
                selectedPageIndex = value;
              });
            },
            labelTextStyle: const WidgetStatePropertyAll(
              TextStyle(overflow: TextOverflow.ellipsis),
            ),
            labelBehavior: NavigationDestinationLabelBehavior.alwaysShow,
            surfaceTintColor: Theme.of(context).colorScheme.secondary,
          ),
        ],
      ),
      actions: selectedTab.actions,
      body: selectedTab.page,
    );
  }
}

class ActiveRideCard extends StatefulWidget {
  const ActiveRideCard({super.key});

  @override
  State<ActiveRideCard> createState() => _ActiveRideCardState();
}

class _ActiveRideCardState extends State<ActiveRideCard> {
  late Future<Status?> activeRide;
  late int userId = 0;
  Future<Status?> _getActiveRide() async {
    final api = getIt<ApiService>();
    await SharedPreferencesAsync()
        .getInt("userid")
        .then((val) => userId = val ?? 0);
    final activeRide = await api.status.getActiveRide();
    return activeRide;
  }

  @override
  void initState() {
    super.initState();
    activeRide = _getActiveRide();
  }

  @override
  Widget build(BuildContext context) {
    return FutureBuilder<Status?>(
      future: activeRide,
      builder: (context, asyncSnapshot) {
        if (asyncSnapshot.connectionState == .done) {
          if (!asyncSnapshot.hasData) {
            return SizedBox.shrink();
          }
          final ride = asyncSnapshot.data!;
          final startDate = DateTime.parse(
            (ride.checkin.manualDeparture ??
                ride.checkin.origin.departureReal ??
                ride.checkin.origin.departurePlanned ??
                "1970-01-01"),
          ).toLocal();
          final endDate = DateTime.parse(
            (ride.checkin.manualArrival ??
                ride.checkin.destination.arrivalReal ??
                ride.checkin.destination.arrivalPlanned ??
                "1970-01-01"),
          ).toLocal();
          return StreamBuilder(
            stream: Stream.periodic(Duration(seconds: 30)),
            builder: (context, _) {
              Duration untilArrival = endDate.difference(DateTime.now());
              if (untilArrival.isNegative && untilArrival.inSeconds < -15) {
                return SizedBox.shrink();
              }
              return GestureDetector(
                onTap: () {
                  Navigator.push(
                    context,
                    MaterialPageRoute(
                      builder: (ctx) => DetailedRideView(
                        rideId: ride.id,
                        rideData: ride,
                        authUserId: userId,
                      ),
                    ),
                  );
                },
                child: Card.filled(
                  shape: const RoundedRectangleBorder(
                    borderRadius: BorderRadiusGeometry.only(
                      topLeft: Radius.circular(24),
                      topRight: Radius.circular(24),
                    ),
                  ),
                  margin: .zero,
                  child: Padding(
                    padding: EdgeInsets.all(16.0),
                    child: Column(
                      children: [
                        Row(
                          children: [
                            Expanded(
                              child: Column(
                                crossAxisAlignment: .start,
                                children: [
                                  Row(
                                    mainAxisSize: .min,
                                    children: [
                                      Text(ride.checkin.origin.station.name),
                                      const Icon(Icons.arrow_right),
                                    ],
                                  ),
                                  Row(
                                    children: [
                                      Expanded(
                                        child: Text(
                                          ride.checkin.destination.station.name,
                                          style: Theme.of(
                                            context,
                                          ).textTheme.headlineSmall,
                                          overflow: TextOverflow.ellipsis,
                                        ),
                                      ),
                                    ],
                                  ),
                                ],
                              ),
                            ),
                            RideIconTag(
                              iconInfo: RideIconTagInfo(
                                showCategoryIcon: false,
                                width: 24,
                                category: ride.checkin.category,
                                lineName: ride.checkin.lineName,
                                operatorIdentifier: ride.checkin.operator?.name,
                                routeColor: SharedFunctions.tryParseColor(
                                  ride.checkin.routeColor,
                                ),
                                routeTextColor: SharedFunctions.tryParseColor(
                                  ride.checkin.routeTextColor,
                                ),
                                /*SharedFunctions.getOperatorHAFASIdent(
                                      ride.checkin.operator?.identifiers,
                                    )*/
                              ),
                            ),
                          ],
                        ),
                        Row(
                          mainAxisAlignment: .end,
                          children: [
                            Text(
                              AppLocalizations.of(context)!.arrivalIn(
                                (untilArrival.inHours % 24).toString(),
                                ((untilArrival.inMinutes % 60) < 1
                                        ? "<1"
                                        : (untilArrival.inMinutes % 60))
                                    .toString(),
                              ),
                            ),
                          ],
                        ),
                        TimeProgress(
                          startDate: startDate,
                          endDate: endDate,
                          rideId: ride.id,
                        ),
                      ],
                    ),
                  ),
                ),
              );
            },
          );
        }
        return SizedBox.shrink();
      },
    );
  }
}

class HomeTitle extends WatchingWidget {
  const HomeTitle({super.key});

  @override
  Widget build(BuildContext context) {
    final isScrolled = watchIt<AppBarState>().isScrolled;

    return TweenAnimationBuilder<double>(
      tween: Tween<double>(end: isScrolled ? 0.0 : 1.0),
      duration: const Duration(milliseconds: 250),
      builder: (context, value, child) {
        return TraewelcrossLogo(value: value);
      },
    );
  }
}

class TraewelcrossLogo extends StatelessWidget {
  const TraewelcrossLogo({
    super.key,
    required this.value,
    this.style,
    this.width,
  });
  final double value;
  final TextStyle? style;
  final double? width;
  @override
  Widget build(BuildContext context) {
    final defaultStyle = TextStyle(
      color: Theme.of(context).colorScheme.primary,
    );
    return Row(
      mainAxisSize: MainAxisSize.min,
      children: [
        SvgPicture.asset(
          "icons/raw_icon.svg",
          // ignore: deprecated_member_use
          color: Theme.of(context).colorScheme.primary,
          width: width ?? 24,
        ),
        SizedBox(width: 8 * value),
        ClipRect(
          child: Align(
            alignment: Alignment.centerLeft,
            widthFactor: value,
            child: Opacity(
              opacity: value,
              child: Text("Träwelcross", style: defaultStyle.merge(style)),
            ),
          ),
        ),
      ],
    );
  }
}
