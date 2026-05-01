import 'dart:convert';
import 'dart:developer';
import 'package:flutter/foundation.dart';
import 'package:http/http.dart' as http;
import 'package:hulul_employee/core/constants/api_constants.dart';
import 'package:hulul_employee/core/error_handler/exceptions.dart';
import 'package:injectable/injectable.dart';

@singleton
class NetworkServices {
  // Private constructor

  final String baseUrl = ApiConstants.baseUrl; // Change this as needed

  // GET request
  Future<http.Response> get(
    String endpoint, {
    Map<String, String>? headers,
    Map<String, dynamic>? queryParameters,
  }) async {
    Uri url =
        endpoint.startsWith('http')
            ? Uri.parse(endpoint)
            : Uri.parse('$baseUrl$endpoint');

    if (queryParameters != null && queryParameters.isNotEmpty) {
      // Map all values to string properly
      final params = queryParameters.map(
        (key, value) => MapEntry(key, value.toString()),
      );
      url = url.replace(queryParameters: params);
    }

    _logRequest('GET', url, headers: headers);
    try {
      final response = await http.get(url, headers: headers);
      _logResponse(response);
      _handleErrors(response);
      return response;
    } catch (e) {
      rethrow;
    }
  }

  // POST request
  Future<http.Response> post(
    String endpoint,
    Map<String, dynamic> body, {
    Map<String, String>? headers,
  }) async {
    final url =
        endpoint.startsWith('http')
            ? Uri.parse(endpoint)
            : Uri.parse('$baseUrl$endpoint');
    final combinedHeaders = {
      'Content-Type': 'application/json',
      "Accept": "application/json",
      if (headers != null) ...headers,
    };
    final encodedBody = jsonEncode(body);

    _logRequest('POST', url, headers: combinedHeaders, body: body);

    try {
      final response = await http.post(
        url,
        headers: combinedHeaders,
        body: encodedBody,
      );

      _logResponse(response);
      _handleErrors(response);
      return response;
    } catch (e) {
      rethrow;
    }
  }

  // PUT request
  Future<http.Response> put(
    String endpoint,
    Map<String, dynamic> body, {
    Map<String, String>? headers,
  }) async {
    final url =
        endpoint.startsWith('http')
            ? Uri.parse(endpoint)
            : Uri.parse('$baseUrl$endpoint');
    final combinedHeaders = {
      'Content-Type': 'application/json',
      "Accept": "application/json",
      if (headers != null) ...headers,
    };
    final encodedBody = jsonEncode(body);

    _logRequest('PUT', url, headers: combinedHeaders, body: body);

    try {
      final response = await http.put(
        url,
        headers: combinedHeaders,
        body: encodedBody,
      );

      _logResponse(response);
      _handleErrors(response);
      return response;
    } catch (e) {
      rethrow;
    }
  }

  // DELETE request
  Future<http.Response> delete(
    String endpoint, {
    Map<String, String>? headers,
  }) async {
    final url =
        endpoint.startsWith('http')
            ? Uri.parse(endpoint)
            : Uri.parse('$baseUrl$endpoint');
    final combinedHeaders = {
      "Accept": "application/json",
      if (headers != null) ...headers,
    };

    _logRequest('DELETE', url, headers: combinedHeaders);

    try {
      final response = await http.delete(url, headers: combinedHeaders);
      _logResponse(response);
      _handleErrors(response);
      return response;
    } catch (e) {
      rethrow;
    }
  }

  Future<http.StreamedResponse> postMultipart(
    String endpoint, {
    required Map<String, String> fields,
    required List<http.MultipartFile> files,
    Map<String, String>? headers,
  }) async {
    final url =
        endpoint.startsWith('http')
            ? Uri.parse(endpoint)
            : Uri.parse('$baseUrl$endpoint');

    try {
      final request = http.MultipartRequest('POST', url);

      // Add fields (non-file form data)
      request.fields.addAll(fields);

      // Add files (like images)
      request.files.addAll(files);

      // Add headers
      if (headers != null) {
        request.headers.addAll(headers);
      }

      _logMultipartRequest(request);

      final streamedResponse = await request.send();
      _logStreamedResponse(streamedResponse);

      if (streamedResponse.statusCode < 200 ||
          streamedResponse.statusCode >= 300) {
        final responseString = await streamedResponse.stream.bytesToString();
        if (kDebugMode) {
          debugPrint('Error Body: $responseString');
        }
        final decoded = jsonDecode(responseString) as Map<String, dynamic>;
        throw AppException(
          decoded['message'],
          statusCode: streamedResponse.statusCode,
        );
      }

      return streamedResponse;
    } catch (e) {
      rethrow;
    }
  }

  void _handleErrors(http.Response response) {
    if (response.statusCode < 200 || response.statusCode >= 300) {
      final decoded = jsonDecode(response.body) as Map<String, dynamic>;
      throw AppException(
        decoded['message'] ?? decoded['error'] ?? 'Unexpected error',
        statusCode: response.statusCode,
      );
    }
  }

  void _logRequest(
    String method,
    Uri url, {
    Map<String, String>? headers,
    Object? body,
  }) {
    if (kDebugMode) {
      debugPrint('🚀 [NETWORK] REQUEST: $method $url');
      if (headers != null && headers.isNotEmpty) {
        debugPrint('Headers: $headers');
      }
      if (body != null) {
        log('Body: $body');
      }
      debugPrint('---------------------------------------------------------');
    }
  }

  void _logResponse(http.Response response) {
    if (kDebugMode) {
      debugPrint(
        '✅ [NETWORK] RESPONSE: ${response.statusCode} ${response.request?.url}',
      );
      log('Body: ${response.body}');
      debugPrint('=========================================================');
    }
  }

  void _logMultipartRequest(http.MultipartRequest request) {
    if (kDebugMode) {
      debugPrint(
        '🚀 [NETWORK] MULTIPART REQUEST: ${request.method} ${request.url}',
      );
      debugPrint('Fields: ${request.fields}');
      debugPrint(
        'Files: ${request.files.map((f) => '${f.field}: ${f.filename}').toList()}',
      );
      debugPrint('---------------------------------------------------------');
    }
  }

  void _logStreamedResponse(http.StreamedResponse response) {
    if (kDebugMode) {
      debugPrint(
        '✅ [NETWORK] STREAMED RESPONSE: ${response.statusCode} ${response.request?.url}',
      );
      debugPrint('=========================================================');
    }
  }
}
