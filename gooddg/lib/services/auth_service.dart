import 'package:oauth2_client/oauth2_client.dart';
import 'package:oauth2_client/oauth2_helper.dart';
import 'dart:convert';
import 'package:flutter/foundation.dart';
import 'dart:html' as html;
import 'dart:async';
import 'package:flutter_secure_storage/flutter_secure_storage.dart';
import 'package:http/http.dart' as http;

class AuthService with ChangeNotifier {
  late OAuth2Helper _oauth2Helper;
  late OAuth2Client _client;
  final String _clientId = '164054824035-nj1d46keapf1m1qetfk4gveoevqi2pah.apps.googleusercontent.com';
  bool _isAuthenticated = false;
  Map<String, dynamic>? _userData;
  bool _isAuthenticating = false;
  final _storage = const FlutterSecureStorage();

  bool get isAuthenticated => _isAuthenticated;
  Map<String, dynamic>? get userData => _userData;
  bool get isAuthenticating => _isAuthenticating;

  AuthService() {
    _client = OAuth2Client(
      authorizeUrl: 'https://accounts.google.com/o/oauth2/v2/auth',
      tokenUrl: 'https://oauth2.googleapis.com/token',
      redirectUri: 'http://localhost:5000/oauth2callback',
      customUriScheme: 'http',
    );

    _oauth2Helper = OAuth2Helper(
      _client,
      grantType: OAuth2Helper.authorizationCode,
      clientId: _clientId,
      scopes: ['email', 'profile', 'openid'],
    );
  }

  Future<bool> signIn() async {
    try {
      print('Starting sign in process...');
      _isAuthenticating = true;
      notifyListeners();

      // Clear any existing tokens
      await _storage.deleteAll();

      // Get access token
      final token = await _oauth2Helper.getToken();
      if (token != null) {
        await _storage.write(
          key: 'access_token',
          value: token.accessToken,
        );
        
        if (token.refreshToken != null) {
          await _storage.write(
            key: 'refresh_token',
            value: token.refreshToken,
          );
        }

        await _storage.write(
          key: 'expires_at',
          value: DateTime.now()
              .add(Duration(seconds: token.expiresIn ?? 3600))
              .toIso8601String(),
        );

        _isAuthenticated = true;
        await _fetchUserInfo();
        return true;
      }
      return false;
    } catch (e) {
      print('Authentication error: $e');
      _isAuthenticated = false;
      return false;
    } finally {
      _isAuthenticating = false;
      notifyListeners();
    }
  }

  Future<void> signOut() async {
    try {
      print('Signing out...');
      await _storage.deleteAll();
      _isAuthenticated = false;
      _userData = null;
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
        Uri.parse('https://www.googleapis.com/oauth2/v2/userinfo'),
        headers: {
          'Authorization': 'Bearer $token',
        },
      );
      _userData = jsonDecode(response.body);
      print('User info received: $_userData');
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
      final expiresAt = await _storage.read(key: 'expires_at');
      
      if (token != null && expiresAt != null) {
        final expiry = DateTime.parse(expiresAt);
        _isAuthenticated = DateTime.now().isBefore(expiry);
        
        if (_isAuthenticated && _userData == null) {
          await _fetchUserInfo();
        }
      } else {
        _isAuthenticated = false;
      }
      
      print('Auth status: $_isAuthenticated');
      notifyListeners();
      return _isAuthenticated;
    } catch (e) {
      print('Error checking auth status: $e');
      _isAuthenticated = false;
      notifyListeners();
      return false;
    }
  }
} 