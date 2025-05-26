import 'package:oauth2_client/oauth2_client.dart';
import 'package:oauth2_client/oauth2_helper.dart';
import 'dart:convert';
import 'package:flutter/foundation.dart';
import 'dart:html' as html;
import 'dart:async';
import 'package:flutter_secure_storage/flutter_secure_storage.dart';
import 'package:http/http.dart' as http;
import 'user_profile_service.dart';

class AuthService with ChangeNotifier {
  late OAuth2Helper _oauth2Helper;
  late OAuth2Client _client;
  final String _clientId = 'Ov23li0i9Iyg5oKk5Jwo'; // GitHub Client ID
  bool _isAuthenticated = false;
  Map<String, dynamic>? _userData;
  bool _isAuthenticating = false;
  final _storage = const FlutterSecureStorage();
  final String _redirectUri = 'http://localhost:5000/oauth2callback.html';
  final _userProfileService = UserProfileService();

  bool get isAuthenticated => _isAuthenticated;
  Map<String, dynamic>? get userData => _userData;
  bool get isAuthenticating => _isAuthenticating;

  AuthService() {
    _client = OAuth2Client(
      authorizeUrl: 'https://github.com/login/oauth/authorize',
      tokenUrl: 'https://github.com/login/oauth/access_token',
      redirectUri: _redirectUri,
      customUriScheme: 'http',
    );

    _oauth2Helper = OAuth2Helper(
      _client,
      grantType: OAuth2Helper.authorizationCode,
      clientId: _clientId,
      scopes: ['read:user', 'user:email'],
    );

    if (kIsWeb) {
      print('Setting up message listener...');
      html.window.onMessage.listen((event) {
        print('Received message from popup: ${event.data}');
        if (event.data is Map && event.data['type'] == 'oauth2callback') {
          final url = event.data['url'] as String;
          print('Got callback URL: $url');
          final uri = Uri.parse(url);
          final code = uri.queryParameters['code'];
          final error = uri.queryParameters['error'];

          if (error != null) {
            print('Received error from GitHub: $error');
            _isAuthenticating = false;
            notifyListeners();
            return;
          }

          if (code != null) {
            print('Found auth code in URL, handling...');
            _handleAuthCode(code);
          } else {
            print('No code found in URL');
            _isAuthenticating = false;
            notifyListeners();
          }
        } else {
          print('Received unknown message type');
        }
      });
    }
  }

  Future<void> _handleAuthCode(String code) async {
    try {
      print('Handling auth code: ${code.substring(0, 5)}...');

      final response = await http.post(
        Uri.parse('http://localhost:3000/proxy/token'),
        headers: {
          'Accept': 'application/json',
          'Content-Type': 'application/json',
        },
        body: jsonEncode({
          'client_id': _clientId,
          'client_secret': 'd5da2d392a8ccc01ade8f0afc438b188879639cf',
          'code': code,
          'redirect_uri': _redirectUri,
        }),
      );

      print('Token response status: ${response.statusCode}');
      print('Token response body: ${response.body}');

      if (response.statusCode != 200) {
        print('Error getting token: ${response.statusCode}');
        _isAuthenticated = false;
        _isAuthenticating = false;
        notifyListeners();
        return;
      }

      final data = jsonDecode(response.body);
      if (data['access_token'] != null) {
        print('Got access token, storing...');
        await _storage.write(
          key: 'access_token',
          value: data['access_token'],
        );

        _isAuthenticated = true;
        await _fetchUserInfo();
        if (_userData != null) {
          await _userProfileService.loginUser(_userData!);
        }
        print('Authentication complete!');
      } else {
        print('No access token in response: $data');
        _isAuthenticated = false;
      }
    } catch (e, stackTrace) {
      print('Error handling auth code: $e');
      print('Stack trace: $stackTrace');
      _isAuthenticated = false;
    } finally {
      _isAuthenticating = false;
      notifyListeners();
    }
  }

  Future<bool> signIn() async {
    try {
      print('Starting sign in process...');
      _isAuthenticating = true;
      notifyListeners();

      await _storage.deleteAll();

      if (kIsWeb) {
        final url = Uri.parse('https://github.com/login/oauth/authorize').replace(
          queryParameters: {
            'client_id': _clientId,
            'redirect_uri': _redirectUri,
            'scope': 'read:user user:email',
            'state': DateTime.now().millisecondsSinceEpoch.toString(),
          },
        );

        print('Opening GitHub auth URL: ${url.toString()}');
        final authWindow = html.window.open(
          url.toString(),
          'github_oauth',
          'width=500,height=600,menubar=no,toolbar=no,location=no,status=no,left=${(html.window.screen?.width ?? 1024 - 500) ~/ 2},top=${(html.window.screen?.height ?? 768 - 600) ~/ 2}',
        );

        if (authWindow == null) {
          print('Failed to open auth window - popup might be blocked');
          _isAuthenticating = false;
          notifyListeners();
          return false;
        }

        return true;
      }

      return false;
    } catch (e) {
      print('Authentication error: $e');
      _isAuthenticated = false;
      _isAuthenticating = false;
      notifyListeners();
      return false;
    }
  }

  Future<void> signOut() async {
    try {
      print('Signing out...');
      await _storage.deleteAll();
      await _userProfileService.logoutUser();
      _isAuthenticated = false;
      _userData = null;
      _isAuthenticating = false;
      notifyListeners();
      print('Successfully signed out');
    } catch (e) {
      print('Sign out error: $e');
      rethrow;
    }
  }

  Future<void> _fetchUserInfo() async {
    try {
      print('Fetching user info...');
      final token = await _storage.read(key: 'access_token');
      final response = await http.get(
        Uri.parse('https://api.github.com/user'),
        headers: {
          'Authorization': 'token $token',
          'Accept': 'application/vnd.github.v3+json',
        },
      );

      print('User info response status: ${response.statusCode}');
      print('User info response body: ${response.body}');

      if (response.statusCode == 200) {
        _userData = jsonDecode(response.body);
        print('User info received: $_userData');
      } else {
        print('Error getting user info: ${response.statusCode}');
        _userData = null;
      }
      notifyListeners();
    } catch (e) {
      print('Error getting user info: $e');
      _userData = null;
      rethrow;
    }
  }

  Future<bool> checkAuthStatus() async {
    try {
      print('Checking auth status...');
      final token = await _storage.read(key: 'access_token');

      if (token != null) {
        // Verifica se o token ainda é válido fazendo uma chamada à API do GitHub
        final response = await http.get(
          Uri.parse('https://api.github.com/user'),
          headers: {
            'Authorization': 'token $token',
            'Accept': 'application/vnd.github.v3+json',
          },
        );

        if (response.statusCode == 200) {
          _isAuthenticated = true;
          _userData = jsonDecode(response.body);
          if (_userData != null) {
            await _userProfileService.loginUser(_userData!);
          }
        } else {
          // Token inválido, limpa os dados
          await signOut();
        }
      } else {
        _isAuthenticated = false;
        _userData = null;
      }

      print('Auth status: $_isAuthenticated');
      notifyListeners();
      return _isAuthenticated;
    } catch (e) {
      print('Error checking auth status: $e');
      await signOut();
      return false;
    }
  }
}
