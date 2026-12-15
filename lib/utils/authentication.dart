import 'dart:convert';
import 'dart:math';
import 'dart:async';
import 'package:flutter_secure_storage/flutter_secure_storage.dart';
import 'package:logger/logger.dart';
import 'package:oauth2/oauth2.dart' as oauth2;
import 'package:pkce/pkce.dart';
import 'package:traewelcross/config/config.dart';
import 'package:traewelcross/utils/shared.dart';
import 'package:url_launcher/url_launcher.dart';

class AuthService {
  static const clientId = '218';
  static const clientSecret = "x8auLtzRfFy6SdYuX8NI3rIiJrwWgUzV6PBljUSi";
  static const _authEndpoint = 'https://traewelling.de/oauth/authorize';
  static const tokenEndpoint = 'https://traewelling.de/oauth/token';
  static const _redirectUri = 'https://oauth.traewelcross.de';
  static const _webHookUrl = "https://push.traewelcross.de/wh";
  static const _scopes = <String>[
    "read-statuses",
    "read-notifications",
    "read-statistics",
    "read-search",
    "write-statuses",
    "write-likes",
    "write-notifications",
    "write-exports",
    "write-follows",
    "write-followers",
    "write-blocks",
    "write-event-suggestions",
    "write-support-tickets",
    "read-settings",
    "write-settings-profile",
    "read-settings-profile",
    "write-settings-mail",
    "write-settings-profile-picture",
    "write-settings-privacy",
    "read-settings-followers",
    "write-settings-calendar",
  ];
  static const _watchScopes = <String>[
    "read-statuses",
    "read-search",
    "write-statuses",
    "write-likes",
    "write-notifications",
    "read-settings",
  ];
  static final _state = _generateState(64);

  static const _credentialsKey = 'token';
  static const _codeVerifierKey = 'ocv';
  final _secureStorage = const FlutterSecureStorage();

  oauth2.AuthorizationCodeGrant? _grant;

  static final AuthService _instance = AuthService._internal();
  factory AuthService() {
    return _instance;
  }
  AuthService._internal();

  Future<void> saveCredentials(oauth2.Credentials credentials) async {
    if (credentials.refreshToken == null) {
      getIt<Logger>().e("Refresh token is null");
    }
    try {
      await _secureStorage.write(
        key: _credentialsKey,
        value: json.encode(credentials.toJson()),
      );
    } catch (e, st) {
      getIt<Logger>().e(
        "Failed to write credentials",
        error: e,
        stackTrace: st,
      );
    }
    // try to reset _client
    _client = await getAuthenticatedClient(forceRenewal: true);
  }

  Future<oauth2.Credentials?> _loadCredentials() async {
    String? jsonCredentials;
    try {
      jsonCredentials = await _secureStorage.read(key: _credentialsKey);
    } catch (e, st){
      getIt<Logger>().e("Couldn't load credentials", error: e, stackTrace: st);
    }
    if (jsonCredentials != null) {
      try {
        return oauth2.Credentials.fromJson(json.decode(jsonCredentials));
      } catch (e, st) {
        getIt<Logger>().e(
          'Error decoding credentials, deleting...',
          error: e,
          stackTrace: st,
        );
        await _deleteCredentials();
        return null;
      }
    }
    return null;
  }

  Future<void> _deleteCredentials() async {
    await _secureStorage.delete(key: _credentialsKey);
    await _secureStorage.delete(key: _codeVerifierKey);
  }

  Future<bool> isLoggedIn() async {
    return await _secureStorage.containsKey(key: _credentialsKey);
  }

  Future<void> logout() async {
    await _deleteCredentials();
    _client?.close();
    _client = null;
  }

  oauth2.Client? _client;
  void dispose() {
    if (_client != null) {
      _client?.close();
      _client = null;
    }
  }

  Future<oauth2.Client?> getAuthenticatedClient({
    bool forceRenewal = false,
  }) async {
    final credentials = await _loadCredentials();
    if (credentials == null) {
      return null;
    }
    if (_client == null || forceRenewal) {
      /*final httpClient = HttpClient();
      httpClient.userAgent = "";*/

      _client = oauth2.Client(
        credentials,
        identifier: clientId,
        secret: clientSecret,
        onCredentialsRefreshed: (refreshedCredentials) {
          saveCredentials(refreshedCredentials);
        },
      );
    }
    return _client;
  }

  void createWatchToken() {
    final pkcePair = PkcePair.generate();

    _grant = oauth2.AuthorizationCodeGrant(
      "310",
      Uri.parse(_authEndpoint),
      Uri.parse(tokenEndpoint),
      secret: null,
      codeVerifier: pkcePair.codeVerifier,
    );

    Uri authUrl = _grant!.getAuthorizationUrl(
      Uri.parse("https://oauth.traewelcross.de/wear"),
      scopes: _watchScopes,
      state: _state,
    );
    // It would be nicer to use a In-App Browser View, but I can't get that to work atm and this works good enough.
    SharedFunctions.launchURL(
      authUrl,
      launchMode: LaunchMode.externalApplication,
    );
  }

  Future<void> loginWithPKCE() async {
    final pkcePair = PkcePair.generate();
    await _secureStorage.write(
      key: _codeVerifierKey,
      value: pkcePair.codeVerifier,
    );

    _grant = oauth2.AuthorizationCodeGrant(
      clientId,
      Uri.parse(_authEndpoint),
      Uri.parse(tokenEndpoint),
      secret: clientSecret,
      codeVerifier: pkcePair.codeVerifier,
    );

    Uri authUrl = _grant!.getAuthorizationUrl(
      Uri.parse(_redirectUri),
      scopes: _scopes,
      state: _state,
    );
    Map<String, String> webhookQuery = {
      "trwl_webhook_events": "notification",
      "trwl_webhook_url": _webHookUrl,
    };
    webhookQuery.addAll(authUrl.queryParameters);
    authUrl = authUrl.replace(queryParameters: webhookQuery);
    // It would be nicer to use a In-App Browser View, but I can't get that to work atm and this works good enough.
    SharedFunctions.launchURL(
      authUrl,
      launchMode: LaunchMode.externalApplication,
    );
  }

  Future<oauth2.Client?> handleAuthorizationResponse(
    Map<String, String> queryParameters,
  ) async {
    if (queryParameters['state'] != _state) {
      getIt<Logger>().e(
        "Invalid state parameter in authorization response. Got ${queryParameters['state']} but expected $_state",
      );
      throw Exception('Invalid state parameter in authorization response.');
    }

    // If the grant is null (e.g. app was restarted), recreate it.
    if (_grant == null) {
      final codeVerifier = await _secureStorage.read(key: _codeVerifierKey);
      if (codeVerifier == null) {
        getIt<Logger>().e(
          'Code verifier not found. Authentication flow might have been interrupted.',
        );
        throw Exception(
          'Code verifier not found. Authentication flow might have been interrupted.',
        );
      }
      _grant = oauth2.AuthorizationCodeGrant(
        clientId,
        Uri.parse(_authEndpoint),
        Uri.parse(tokenEndpoint),
        secret: clientSecret,
        codeVerifier: codeVerifier,
      );
    }

    try {
      final client = await _grant!.handleAuthorizationResponse(queryParameters);
      await saveCredentials(client.credentials);
      getIt<Config>().misc.needsRelogin = false;
      getIt<Config>().misc.lastBoot = DateTime.now();
      return client;
    } catch (e) {
      getIt<Logger>().e('Error handling authorization response: $e');
      return null;
    } finally {
      await _secureStorage.delete(key: _codeVerifierKey);
      _grant = null;
    }
  }
}

String _generateState(int len) {
  final rand = Random.secure();
  const chars =
      'ABCDEFGHIJKLMNOPQRSTUVWXYZabcdefghijklmnopqrstuvwxyz0123456789';
  return List.generate(len, (_) => chars[rand.nextInt(chars.length)]).join();
}
