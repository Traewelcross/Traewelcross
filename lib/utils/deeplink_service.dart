import 'dart:async';
import 'dart:io';
import 'package:app_links/app_links.dart';
import 'package:flutter/services.dart';
import 'package:material_ui/material_ui.dart';
import 'package:logger/logger.dart';
import 'package:receive_sharing_intent/receive_sharing_intent.dart';
import 'package:shared_preferences/shared_preferences.dart';
import 'package:traewelcross/pages/detailed_ride_view.dart';
import 'package:traewelcross/pages/ride_import/ride_import_begin.dart';
import 'package:traewelcross/utils/authentication.dart';
import 'package:traewelcross/utils/shared.dart';

class DeepLinkService {
  late AppLinks _appLinks;
  StreamSubscription<Uri>? _linkSubscription;
  StreamSubscription? _shareIntentSub;
  static const wearOSChannel = MethodChannel("watchChannel");
  Function? onLoginSuccess;

  void init({Function? onLoginSuccess}) {
    this.onLoginSuccess = onLoginSuccess;
    _appLinks = AppLinks();
    _initDeepLinks();
  }

  Future<void> _initDeepLinks() async {
    // Handle initial link that launched the app
    final initialUri = await _appLinks.getInitialLink();
    if (initialUri != null) {
      _handleUri(initialUri);
    }

    // Handle links received while the app is running
    _linkSubscription = _appLinks.uriLinkStream.listen((uri) {
      _handleUri(uri);
    });

    _shareIntentSub = ReceiveSharingIntent.instance.getMediaStream().listen(
      (files) => _handleShare(files),
    );
    if(Platform.isAndroid || Platform.isIOS){

    ReceiveSharingIntent.instance.getInitialMedia().then((files) {
      if (files.isNotEmpty) {
        _handleShare(files);
      }
    });
    }
  }

  void _handleShare(List<SharedMediaFile> text) {
    if (text.first.type == .text) {
      getIt<GlobalKey<NavigatorState>>().currentState?.push(
        MaterialPageRoute(
          builder: (ctx) => RideImportBegin(initText: text.first.path),
        ),
      );
    }
  }

  void _handleUri(Uri uri) {
    if (uri.host == "oauth.traewelcross.de") {
      if (uri.pathSegments.isNotEmpty && uri.pathSegments[0] == "wear") {
        _handleWearOS(uri);
        return;
      }
      _handleOauthCallback(uri);
    } else if (uri.host == "traewelling.de") {
      _handleTraewelling(uri);
    }
  }

  void _handleWearOS(Uri uri) async {
    final result = await wearOSChannel.invokeMethod<String>("transferToken", {
      "token": uri.queryParameters["code"],
    });
    if (result == "SUCCESS") {
      SharedFunctions.sendSnackBar("SUCCESS");
    }
  }

  void _handleTraewelling(Uri uri) async {
    int userId = 0;
    await SharedPreferencesAsync()
        .getInt("userid")
        .then((val) => userId = val ?? 0);
    getIt<Logger>().i(uri.pathSegments);
    if (uri.pathSegments[0] == "status") {
      getIt<GlobalKey<NavigatorState>>().currentState?.push(
        MaterialPageRoute(
          builder: (context) => DetailedRideView(
            rideId: (int.parse(uri.pathSegments[1])),
            authUserId: userId,
          ),
        ),
      );
    }
  }

  void _handleOauthCallback(Uri uri) {
    final authService = getIt<AuthService>();
    authService.handleAuthorizationResponse(uri.queryParameters).then((client) {
      if (client != null) {
        onLoginSuccess?.call();
      }
    });
  }

  void dispose() {
    _linkSubscription?.cancel();
    _shareIntentSub?.cancel();
  }
}
