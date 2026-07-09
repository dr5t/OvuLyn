import 'dart:convert';
import 'dart:io';
import 'dart:async';
import 'package:http/http.dart' as http;
import 'config.dart';
import 'secure_storage_service.dart';
import 'device_fingerprint_service.dart';

class ApiResponse<T> {
  final bool isSuccess;
  final T? data;
  final String? errorMessage;
  final int? statusCode;

  ApiResponse({required this.isSuccess, this.data, this.errorMessage, this.statusCode});

  factory ApiResponse.success(T data) {
    return ApiResponse(isSuccess: true, data: data);
  }

  factory ApiResponse.failure(String message, {int? statusCode}) {
    return ApiResponse(isSuccess: false, errorMessage: message, statusCode: statusCode);
  }
}

class ApiClient {
  static final ApiClient _instance = ApiClient._internal();
  factory ApiClient() => _instance;
  ApiClient._internal();

  static const int _timeoutSeconds = 10;

  /// Centralized GET request
  Future<ApiResponse<Map<String, dynamic>>> get(String endpoint) async {
    return _request('GET', endpoint);
  }

  /// Centralized POST request
  Future<ApiResponse<Map<String, dynamic>>> post(String endpoint, {Map<String, dynamic>? body}) async {
    return _request('POST', endpoint, body: body);
  }

  /// Core request logic that injects JWT, Device ID, and handles standard errors gracefully
  Future<ApiResponse<Map<String, dynamic>>> _request(String method, String endpoint, {Map<String, dynamic>? body}) async {
    final uri = Uri.parse('${AppConfig.instance.apiBaseUrl}$endpoint');
    final headers = await _buildHeaders();

    try {
      http.Response response;
      if (method == 'POST') {
        response = await http.post(uri, headers: headers, body: jsonEncode(body))
            .timeout(const Duration(seconds: _timeoutSeconds));
      } else {
        response = await http.get(uri, headers: headers)
            .timeout(const Duration(seconds: _timeoutSeconds));
      }

      return _handleResponse(response);
    } on SocketException {
      return ApiResponse.failure('You seem to be offline. Please check your internet connection.', statusCode: 0);
    } on TimeoutException {
      return ApiResponse.failure('The cosmic waves are slow today. Request timed out.', statusCode: 408);
    } catch (e) {
      return ApiResponse.failure('An unexpected error occurred.', statusCode: 500);
    }
  }

  Future<Map<String, String>> _buildHeaders() async {
    final headers = {
      'Content-Type': 'application/json',
      'Accept': 'application/json',
    };

    final token = await SecureStorageService.getToken();
    if (token != null) {
      headers['Authorization'] = 'Bearer $token';
    }

    final deviceId = await DeviceFingerprintService.getDeviceFingerprint();
    headers['X-Device-Id'] = deviceId;

    return headers;
  }

  /// Response Filtering & Error Handling
  ApiResponse<Map<String, dynamic>> _handleResponse(http.Response response) {
    if (response.statusCode >= 200 && response.statusCode < 300) {
      try {
        final decoded = jsonDecode(response.body) as Map<String, dynamic>;
        
        // Strict Response Filtering Layer
        decoded.remove('password_hash');
        decoded.remove('stripe_secret');
        decoded.remove('internal_admin_flags');

        return ApiResponse.success(decoded);
      } catch (e) {
        return ApiResponse.failure('Failed to parse response.', statusCode: response.statusCode);
      }
    } else {
      String message = 'API Error';
      try {
        final errorData = jsonDecode(response.body);
        message = errorData['message'] ?? message;
      } catch (_) {}

      if (response.statusCode >= 500) {
        return ApiResponse.failure('Server is experiencing issues. Please try again later.', statusCode: response.statusCode);
      } else if (response.statusCode == 429) {
        return ApiResponse.failure('Rate limit exceeded. Please try again later.', statusCode: 429);
      } else if (response.statusCode == 401) {
        return ApiResponse.failure('Session expired. Please log in again.', statusCode: 401);
      }

      return ApiResponse.failure(message, statusCode: response.statusCode);
    }
  }
}
