import 'dart:async';
import 'dart:convert';
import 'dart:io';
import 'dart:math';

import 'package:dynamic_color/dynamic_color.dart';
import 'package:get_it/get_it.dart';
import 'package:logger/logger.dart';
import 'package:saf_stream/saf_stream.dart';
import 'package:shared_preferences/shared_preferences.dart';
import 'package:traewelcross/config/config.dart';
import 'package:traewelcross/l10n/app_localizations.dart';
import 'package:traewelcross/push_notify/push_common.dart';
import 'package:traewelcross/utils/api_providers/api_models.dart';
import 'package:traewelcross/utils/api_providers/external/importer/db_importer.dart';
import 'package:traewelcross/utils/api_providers/external/importer/importer.dart';
import 'package:traewelcross/utils/api_service.dart';
import 'package:traewelcross/utils/custom_providers.dart';
import 'package:traewelcross/utils/authentication.dart';
import 'package:traewelcross/utils/deeplink_service.dart';
import 'package:traewelcross/utils/line_colors.dart';
import 'package:traewelcross/utils/time_span.dart';
import 'package:traewelcross/utils/volume_buttons.dart';
import 'package:url_launcher/url_launcher.dart';
import 'package:flutter/foundation.dart';
import 'package:material_ui/material_ui.dart';
import "package:path/path.dart" as p;

late final PushManager globalPushManager;

const Map<String, Importer> acceptedImportHosts = {"bahn.de": DbImporter(), "www.bahn.de": DbImporter(), /*"fahrplan.oebb.at": DbImporter(),*/};

final getIt = GetIt.instance;

class _ReleaseLogger extends LogFilter {
  @override
  bool shouldLog(LogEvent event) {
    Level targetLevel = Level.info;
    if (getIt<Config>().misc.logSuccessFull) {
      targetLevel = Level.debug;
    }
    if (event.level >= targetLevel) {
      return true;
    }
    return false;
  }
}

class SharedFunctions {
  static final Uri repoURI = Uri.parse(
    "https://github.com/Traewelcross/traewelcross",
  );

  /// To be used for page loads or substantial requests like checking in.
  /// For smaller requests (e.g. following, homeing) a SnackBar should be used instead
  static void handleRequestTimeout(BuildContext context, dynamic onRetry) {
    final localize = AppLocalizations.of(context)!;
    ScaffoldMessenger.of(context).showMaterialBanner(
      MaterialBanner(
        leading: const Icon(Icons.hourglass_bottom),
        content: Text(localize.requestTimeoutMessage),
        actions: [
          TextButton.icon(
            onPressed: () {
              onRetry.call();
              ScaffoldMessenger.of(context).clearMaterialBanners();
            },
            label: Text(localize.retry),
          ),
        ],
      ),
    );
  }

  static void setupLogging() {
    if (!getIt<Config>().misc.enableLogging) return;
    if (getIt<Config>().misc.logFile == null) return;
    getIt.unregister<Logger>();
    getIt.registerLazySingleton<Logger>(() {
      LogOutput out = FileOutput(
        file: File(
          p.join(
            getIt<Config>().misc.logFile!,
            "app-${getIt<Config>().misc.launchCount}.log",
          ),
        ),
      );
      if (Platform.isAndroid) {
        out = StreamOutput();
        _initLogStream(out as StreamOutput, getIt<Config>().misc.logFile!);
      }
      try {
        final log = Logger(
          printer: SimplePrinter(printTime: true, colors: false),
          filter: _ReleaseLogger(),
          output: out,
        );
        log.i("Log initialized");
        return log;
      } catch (e, st) {
        Logger().e(
          "Failed to initialize logging into file.",
          error: e,
          stackTrace: st,
        );
        return Logger(printer: SimplePrinter(printTime: true, colors: true));
      }
    });
  }

  static void _initLogStream(StreamOutput streamOut, String treeUri) async {
    final saf = SafStream();
    final file = "app-${getIt<Config>().misc.launchCount}.log";
    try {
      final sessionInfo = await saf.startWriteStream(
        treeUri,
        file,
        "text/plain",
      );
      final sessionId = sessionInfo.session;
      streamOut.stream.listen((List<String> e) async {
        try {
          final content = "${e.join("\n")}\n";
          await saf.writeChunk(sessionId, utf8.encode(content));
        } catch (e) {
          "";
        }
      }, onDone: () async => await saf.endWriteStream(sessionId));
    } catch (e, st) {
      Logger().e("Failed to init SAF stream logger", error: e, stackTrace: st);
    }
  }

  static final stableSeed = Random().nextInt(1 << 32);
  static void configureGetIt() {
    getIt.registerSingleton<Config>(Config());
    getIt.registerLazySingleton<AuthService>(
      () => AuthService(),
      dispose: (auth) {
        auth.dispose();
      },
    );
    getIt.registerLazySingleton<ApiService>(
      () => ApiService(getIt<AuthService>()),
    );
    getIt.registerLazySingleton<LineColors>(() => LineColors());
    getIt.registerLazySingleton<AppBarState>(() => AppBarState());
    getIt.registerLazySingleton<UnreadCountProvider>(
      () => UnreadCountProvider(),
    );
    getIt.registerLazySingleton<Logger>(
      () => Logger(printer: SimplePrinter(printTime: true, colors: true)),
    );
    getIt.registerLazySingleton<DeepLinkService>(
      () => DeepLinkService(),
      dispose: (service) => service.dispose(),
    );
    getIt.registerSingleton<GlobalKey<NavigatorState>>(
      GlobalKey<NavigatorState>(),
    );
    getIt.registerSingleton<GlobalKey<ScaffoldMessengerState>>(
      GlobalKey<ScaffoldMessengerState>(),
    );
  }

  static void sharedInit() {
    VolumeButtonService().init();
  }

  /// Refresh the token every time the App is opened, prompting the user to login again if so needed!
  static Future<void> refreshToken() async {
    final misc = getIt<Config>().misc;
    misc.needsRelogin = false;
    if (getIt.isRegistered(type: Config)) {
      final misc = getIt<Config>().misc;
      DateTime? lastBootUp = misc.lastBoot;
      lastBootUp ??= DateTime.now();
      if ((lastBootUp.difference(DateTime.now()).inDays).abs() >= 29) {
        getIt<Logger>().i(
          "lastboot: $lastBootUp / Now: ${DateTime.now()}, relogin required",
        );
        misc.needsRelogin = true;
        return;
      }
    }
    if (getIt.isRegistered(type: ApiService)) {
      if (kDebugMode) print("Refresh Token (boot)");
      final apiService = getIt<ApiService>();
      try {
        await apiService.refreshToken();
      } on TimeoutException {
        return;
      } catch (e) {
        // The exeception, if not a timeout, is most likely due to the fact that the refresh token expired but we didn't catch it above.
        // Just to be sure, we let the user login again.

        // FIXME: The exception, in fact, is also likely to be because we do not have access to the internet.
        misc.needsRelogin = true;
        return;
      }
    }
    misc.lastBoot = DateTime.now();
  }

  static Future<void> launchURL(Uri url, {LaunchMode? launchMode}) async {
    if (!await launchUrl(url, mode: launchMode ?? LaunchMode.platformDefault)) {
      throw Exception('Could not launch $url');
    }
  }

  // ignore: avoid-global-state
  static bool canNotificationsBeUsed = false;

  static final Uri pushServer = Uri.parse("https://push.traewelcross.de/v2");

  static Uri concatUri(List<String> parts) {
    return Uri.parse(
      parts
          .map((part) => part.trim())
          .map((part) => part.replaceAll(RegExp(r'^/+|/+$'), ''))
          .where((part) => part.isNotEmpty)
          .join('/'),
    );
  }

  static Future<Map<String, dynamic>> getUserInfoFromCache() async {
    final userPref =
        await SharedPreferencesAsync().getString("userinfo") ?? "{}";
    return jsonDecode(userPref);
  }

  static bool get isDesktop {
    if (kIsWeb) return false;
    return [
      TargetPlatform.windows,
      TargetPlatform.linux,
      TargetPlatform.macOS,
    ].contains(defaultTargetPlatform);
  }

  static TimeSpan parseDuration(int duration) {
    return TimeSpan(duration);
  }

  static String parseDateTime(String isoDateTime, String value) {
    switch (value) {
      case "hour":
        return DateTime.parse(
          isoDateTime,
        ).toLocal().hour.toString().padLeft(2, "0");
      case "minute":
        return DateTime.parse(
          isoDateTime,
        ).toLocal().minute.toString().padLeft(2, "0");
      case "day":
        return DateTime.parse(
          isoDateTime,
        ).toLocal().day.toString().padLeft(2, "0");
      default:
        return "";
    }
  }

  static Color secondCard(BuildContext context) => Color.alphaBlend(
    Colors.white.withValues(alpha: .03),
    Theme.of(context).cardColor,
  );

  static Future<int> getUserId() async {
    int userid = 0;
    userid = await SharedPreferencesAsync().getInt("userid") ?? 0;
    return userid;
  }

  /// Compare two Maps and return the differences
  static Map<String, dynamic> diffMaps(
    Map<String, dynamic> oldMap,
    Map<String, dynamic> newMap,
  ) {
    final diff = <String, dynamic>{};
    for (final entry in newMap.entries) {
      final key = entry.key;
      final newValue = entry.value;
      final oldValue = oldMap[key];
      if (newValue != oldValue) {
        diff[key] = newValue;
      }
    }
    return diff;
  }

  static Future<bool> dynamicColorSupport() async {
    final accent = await DynamicColorPlugin.getAccentColor();
    final pal = await DynamicColorPlugin.getCorePalette();
    if (Platform.isAndroid && pal != null) {
      return true;
    }
    if (accent == null) {
      return false;
    }
    return true;
  }

  static Color getColorById({required int id}) {
    final random = Random(id);
    final color = Color(
      (random.nextDouble() * 0xFFFFFF).toInt(),
    ).withValues(alpha: 1);
    HSLColor hslColor = HSLColor.fromColor(color);
    if (hslColor.lightness > 0.5) {
      hslColor = hslColor.withLightness(0.5);
    }
    return hslColor.toColor();
  }

  static void sendSnackBar(String text, {Duration? duration}) {
    final messenger = getIt<GlobalKey<ScaffoldMessengerState>>().currentState;
    if (messenger != null) {
      messenger.showSnackBar(
        SnackBar(
          content: Text(text),
          duration: duration ?? Duration(seconds: 4),
        ),
      );
    }
  }

  static String? getOperatorHAFASIdent(List<OperatorIdentifier>? identifiers) {
    if (identifiers == null) {
      return "";
    }
    final hafasIdent = identifiers.where((ident) => ident.type == "hafas");
    return hafasIdent.isEmpty ? "" : hafasIdent.first.identifier;
  }

  static ThemeData deriviateThemeFromRouteColor(
    String? routeColor,
    BuildContext context,
  ) {
    if (routeColor == null ||
        getIt<Config>().appearance.routeColorColorScheme == false) {
      return Theme.of(context);
    }
    final cs = ColorScheme.fromSeed(
      seedColor: Color(int.parse(routeColor.padLeft(8, "FF"), radix: 16)),
      brightness: Theme.of(context).brightness,
    );
    return Theme.of(context).copyWith(colorScheme: cs);
  }

  static Color? tryParseColor(String? color) {
    if (color == null) return null;
    final colorInt = int.parse("FF$color", radix: 16);
    return Color(colorInt);
  }

  static String getDurationString(int duration, BuildContext context) {
    final dur = Duration(minutes: duration);
    return AppLocalizations.of(
      context,
    )!.time_summary(dur.inDays, dur.inHours % 24, dur.inMinutes % 60);
  }
}
