//TODO: convert to FIDs, couldn't get onRegistered to fire in v7.0.0, waiting for future release and try again
//reminder to also refactor push server for this

// ignore_for_file: deprecated_member_use

import 'dart:convert';

import 'package:firebase_app_installations/firebase_app_installations.dart';
import 'package:firebase_core/firebase_core.dart';
import 'package:firebase_messaging/firebase_messaging.dart';
import 'package:in_app_review/in_app_review.dart';
import 'package:logger/logger.dart';
import 'package:oauth2/oauth2.dart' as oauth2;
import 'package:traewelcross/push_notify/push_common.dart';
import 'package:traewelcross/push_notify/push_interface.dart';
// ignore: uri_does_not_exist
import 'package:traewelcross/utils/firebase_options.dart';
import 'package:traewelcross/utils/shared.dart';
import "package:flutter_local_notifications/flutter_local_notifications.dart";

@pragma('vm:entry-point')
Future<void> _fmbBackgroundHandler(RemoteMessage msg) async {
  // Needs to be init, else the backend will fail with "Requested entity was not found."
  // ignore: undefined_identifier
  await Firebase.initializeApp(options: DefaultFirebaseOptions.currentPlatform);
  processAndShowNotification(msg.data);
}

class PushPlay implements PushApi {
  static bool _isInit = false;
  static final FirebaseMessaging messaging = FirebaseMessaging.instance;
  static String? _fcmFID;
  @override
  Future<void> initializeNotifications() async {
    if (_isInit) return;
    if (!SharedFunctions.canNotificationsBeUsed) {
      getIt<Logger>().i("Notifications cannot be used on this device.");
      return;
    }

    await Firebase.initializeApp(
      // ignore: undefined_identifier
      options: DefaultFirebaseOptions.currentPlatform,
    );
    await initFirebaseMessaging();

    final FlutterLocalNotificationsPlugin flutterLocalNotificationsPlugin =
        FlutterLocalNotificationsPlugin();

    const AndroidInitializationSettings androidInit =
        AndroidInitializationSettings("@drawable/ic_notify_icon");
    const InitializationSettings initSettings = InitializationSettings(
      android: androidInit,
    );
    messaging.onRegistered.listen((String id) => _fcmFID = id);
    messaging.onUnregistered.listen((String id) => _fcmFID = id);
    _fcmFID = await FirebaseInstallations.instance.getId();
    await flutterLocalNotificationsPlugin.initialize(
      settings: initSettings,
      onDidReceiveNotificationResponse: onDidReceiveNotificationResponse,
    );
    _isInit = true;
    getIt<Logger>().i("Push notifications initialized via PushPlay.");
  }

  static Future<void> initFirebaseMessaging() async {
    final fcm = FirebaseMessaging.instance;
    await fcm.requestPermission(providesAppNotificationSettings: true);
    FirebaseMessaging.onBackgroundMessage(_fmbBackgroundHandler);
    FirebaseMessaging.onMessage.listen((RemoteMessage msg) {
      processAndShowNotification(msg.data);
    });
    FirebaseMessaging.onMessageOpenedApp.listen((RemoteMessage msg) {
      processAndShowNotification(msg.data);
    });
  }

  @override
  Future<String> checkAndSyncToken(
    String currentSaved,
    oauth2.Client? client,
  ) async {
    final String? currentToken = _fcmFID;
    if (client == null) {
      throw Future.error('User is not authenticated.');
    }
    if (currentToken == null) return currentSaved;
    if (currentSaved == "" || currentSaved != currentToken) {
      final uid = await SharedFunctions.getUserId();
      await messaging.register();
      final fcm = _fcmFID ?? await FirebaseInstallations.instance.getId();
      final res = await client.patch(
        SharedFunctions.concatUri([
          SharedFunctions.pushServer.toString(),
          "update",
        ]),
        encoding: Encoding.getByName("UTF-8"),
        headers: {"Content-type": "application/json"},
        body: jsonEncode({
          "fcm_token_old": currentSaved,
          "user_id": uid,
          "fcm_token": fcm,
        }),
      );
      if (res.statusCode == 200) {
        return currentToken;
      }
    }
    return currentSaved;
  }

  @override
  Future<void> unregisterDevice(oauth2.Client? client) async {
    if (client == null) {
      throw Future.error('User is not authenticated.');
    }
    final uid = await SharedFunctions.getUserId();
    await FirebaseMessaging.instance.unregister();
    final fcm = _fcmFID ?? await FirebaseInstallations.instance.getId();
    await client.delete(
      SharedFunctions.concatUri([
        SharedFunctions.pushServer.toString(),
        "unregister",
      ]),
      encoding: Encoding.getByName("UTF-8"),
      headers: {"Content-type": "application/json"},
      body: jsonEncode({"fcm_token": fcm, "user_id": uid, "is_firebase": true}),
    );
  }

  @override
  Future<bool> registerDevice(oauth2.Client? client) async {
    if (client == null) {
      throw Future.error('User is not authenticated.');
    }
    final uid = await SharedFunctions.getUserId();
    await messaging.register();
    final fcm = _fcmFID ?? await FirebaseInstallations.instance.getId();
    final response = await client.post(
      SharedFunctions.concatUri([
        SharedFunctions.pushServer.toString(),
        "register",
      ]),
      encoding: Encoding.getByName("UTF-8"),
      headers: {"Content-type": "application/json"},
      body: jsonEncode({"fcm_token": fcm, "user_id": uid, "is_firebase": true}),
    );
    if (response.statusCode == 201) {
      return true;
    }
    getIt<Logger>().i("notify register status: ${response.statusCode}");
    getIt<Logger>().t(response.body);
    return false;
  }

  @override
  Future<void> askForReview() async {
    final InAppReview inAppReview = InAppReview.instance;
    if (await inAppReview.isAvailable()) {
      await inAppReview.requestReview();
    }
  }
}
