import 'dart:convert';
import 'package:http/http.dart' as http;
import 'config.dart';
import 'secure_storage_service.dart';
import 'device_fingerprint_service.dart';

class ApiClient {
  static final ApiClient _instance = ApiClient._internal();
  factory ApiClient() => _instance;
  ApiClient._internal();

  /// Centralized GET request
  Future<Map<String, dynamic>> get(String endpoint) async {
    return _request('GET', endpoint);
  }

  /// Centralized POST request
  Future<Map<String, dynamic>> post(String endpoint, {Map<String, dynamic>? body}) async {
    return _request('POST', endpoint, body: body);
  }

  /// Core request logic that injects JWT, Device ID, and handles standard errors
  Future<Map<String, dynamic>> _request(String method, String endpoint, {Map<String, dynamic>? body}) async {
    final uri = Uri.parse('${AppConfig.instance.apiBaseUrl}$endpoint');
    
    // Build Secure Headers
    final headers = await _buildHeaders();

    try {
      http.Response response;
      if (method == 'POST') {
        response = await http.post(uri, headers: headers, body: jsonEncode(body));
      } else {
        response = await http.get(uri, headers: headers);
      }

      return _handleResponse(response);
    } catch (e) {
      throw ApiException(message: 'Network error: $e', statusCode: 0);
    }
  }

  Future<Map<String, String>> _buildHeaders() async {
    final headers = {
      'Content-Type': 'application/json',
      'Accept': 'application/json',
    };

    // Inject JWT if available
    final token = await SecureStorageService.getToken();
    if (token != null) {
      headers['Authorization'] = 'Bearer $token';
    }

    // Inject Device Fingerprint
    final deviceId = await DeviceFingerprintService.getDeviceFingerprint();
    headers['X-Device-Id'] = deviceId;

    return headers;
  }

  /// Response Filtering & Error Handling
  Map<String, dynamic> _handleResponse(http.Response response) {
    if (response.statusCode >= 200 && response.statusCode < 300) {
      final decoded = jsonDecode(response.body) as Map<String, dynamic>;
      
      // Strict Response Filtering Layer
      // Drops known sensitive backend fields just in case the backend over-fetches
      decoded.remove('password_hash');
      decoded.remove('stripe_secret');
      decoded.remove('internal_admin_flags');

      return decoded;
    } else {
      // Catch specific errors like Rate Limiting (429) or Unauthorized (401)
      String message = 'API Error';
      try {
        final errorData = jsonDecode(response.body);
        message = errorData['message'] ?? message;
      } catch (_) {}

      if (response.statusCode == 429) {
        throw ApiException(message: 'Rate limit exceeded. Please try again later.', statusCode: 429);
      } else if (response.statusCode == 401) {
        // Trigger global logout or token refresh flow
        throw ApiException(message: 'Unauthorized. Please log in again.', statusCode: 401);
      }

      throw ApiException(message: message, statusCode: response.statusCode);
    }
  }
}

class ApiException implements Exception {
  final String message;
  final int statusCode;

  ApiException({required this.message, required this.statusCode});

  @override
  String toString() => 'ApiException: $message (Status: $statusCode)';
}
