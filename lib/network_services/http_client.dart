import 'dart:convert';
import 'dart:io';

import 'package:flutter/material.dart';
import 'package:http/http.dart' as http;
import 'package:intl/intl.dart';

import '../utils/secure_storage.dart';
import 'api_base.dart';
import 'api_exception.dart';
import 'api_path.dart';

class HttpClient {
  static final HttpClient _singleton = HttpClient();

  static HttpClient get instance => _singleton;

  /// Check if the token is expired
  Future<bool> isTokenExpired({bool excludeBaseURL = false}) async {
    final expiryTimeString = excludeBaseURL
        ? await SecureStorage.getNIFTAccessTokenExpiryTime()
        : await SecureStorage.getDCPAccessTokenExpiryTime();
    if (expiryTimeString == null) return true;

    final expiryTime = DateTime.parse(expiryTimeString).toUtc();
    final currentTime = DateTime.now().toUtc();

    return currentTime.isAfter(expiryTime);
  }
  Future<void> refreshToken({bool excludeBaseURL = false}) async {
    try {
      var requestBody = excludeBaseURL
          ? {
        "client_id": "704659ca-316e-48fd-b87c-75bce3eb25f5",
        "client_secret": "92cc5112-5b91-44c8-9406-45024e5df215",
        "branch_code": "0001",
        "cnic": "4219876578907"
      }
          : {
        "client_id": "client_id",
        "client_secret": "client_secret",
      };

      final url = excludeBaseURL
          ? "${ApiBase.NIFTBaseURL}${ApiPathHelper.getValue(APIPath.NIFTAuthentication)}"
          : "${ApiBase.baseURL}${ApiPathHelper.getValue(APIPath.DCPAuthentication)}/generate-token/";

      // Serialize the requestBody to JSON
      final jsonBody = jsonEncode(requestBody);

      final response = await http.post(
        Uri.parse(url),
        body: jsonBody,
        headers: {
          "content-type": "application/json",
          "accept": "application/json",
        },
      );

      final responseBody = json.decode(response.body);
      final expiresInSeconds = responseBody["expires_in"];
      final expiryTime = DateTime.now().add(Duration(seconds: expiresInSeconds));
      final formattedExpiryTime =
      DateFormat('yyyy-MM-dd HH:mm:ss').format(expiryTime);

      if (excludeBaseURL) {
        SecureStorage.setNIFTAccessToken(responseBody["access_token"]);
        SecureStorage.setNIFTAccessTokenExpiryTime(formattedExpiryTime);
      } else {
        SecureStorage.setDCPAccessToken(responseBody["token"]);
        SecureStorage.setAccessDCPTokenExpiryTime(formattedExpiryTime);
      }
    } catch (e) {
      rethrow;
    }
  }

  /// Ensure the token is valid
  Future<void> ensureValidToken({bool excludeBaseURL = false}) async {
    if (await isTokenExpired(excludeBaseURL: excludeBaseURL)) {
      await refreshToken(excludeBaseURL: excludeBaseURL);
    }
  }


  /// Constructs the URL dynamically based on `excludeBaseURL`
  String constructUrl(String url,
      {bool excludeBaseURL = false, Map<String, String>? params}) {
    String rawURL = url + ((params != null) ? queryParameters(params) : "");
    return excludeBaseURL ? rawURL : ApiBase.baseURL + rawURL;
  }

  /// Handles dynamic query parameters
  String queryParameters(Map<String, String> params) {
    final jsonString = Uri(queryParameters: params);
    return '?${jsonString.query}';
  }

  /// Fetch data (GET request) with token handling
  Future<dynamic> fetchData(String url, BuildContext? context,
      {Map<String, String>? params, bool excludeBaseURL = false}) async {
    await ensureValidToken(excludeBaseURL: excludeBaseURL);
    var responseJson;

    // Determine the token dynamically based on excludeBaseURL
    final String? authToken = excludeBaseURL
        ? await SecureStorage.getNIFTAccessToken()
        : await SecureStorage.getDCPAccessToken();

    var uri = constructUrl(url, excludeBaseURL: excludeBaseURL, params: params);
    print("GET URL: $uri");

    try {
      final response = await http.get(Uri.parse(uri), headers: {
        "content-type": "application/json",
        "accept": "application/json",
        "authorization": 'Bearer $authToken',
      });
      responseJson = _returnResponse(response, context: context);
    } on SocketException {
      throw FetchDataException('No Internet connection');
    }
    return responseJson;
  }

  /// Post data with token handling
  Future<dynamic> postData(String url, dynamic body, BuildContext? context,
      {Map<String, String>? params, bool excludeBaseURL = false}) async {
    await ensureValidToken(excludeBaseURL: excludeBaseURL);
    var responseJson;

    // Determine the token dynamically based on excludeBaseURL
    final String? authToken = excludeBaseURL
        ? await SecureStorage.getNIFTAccessToken()
        : await SecureStorage.getDCPAccessToken();

    var uri = constructUrl(url, excludeBaseURL: excludeBaseURL, params: params);
    print("POST URL: $uri");

    try {
      final response = await http.post(Uri.parse(uri), body: body, headers: {
        "content-type": "application/json",
        "accept": "application/json",
        "authorization": 'Bearer $authToken',
      });
      responseJson = _returnResponse(response);
    } on SocketException {
      throw FetchDataException('No Internet connection');
    }
    return responseJson;
  }

  /// Handle PUT requests
  Future<dynamic> putData(String url, dynamic body,
      {bool excludeBaseURL = false}) async {
    await ensureValidToken(excludeBaseURL: excludeBaseURL);
    var responseJson;

    final String? authToken = excludeBaseURL
        ? await SecureStorage.getNIFTAccessToken()
        : await SecureStorage.getDCPAccessToken();

    var uri = constructUrl(url, excludeBaseURL: excludeBaseURL);
    print("PUT URL: $uri");

    try {
      final response = await http.put(Uri.parse(uri), body: body, headers: {
        "content-type": "application/json",
        "accept": "application/json",
        "authorization": 'Bearer $authToken',
      });
      responseJson = _returnResponse(response);
    } on SocketException {
      throw FetchDataException('No Internet connection');
    }
    return responseJson;
  }

  /// Handle DELETE requests
  Future<dynamic> deleteData(String url, BuildContext? context,
      {bool excludeBaseURL = false}) async {
    await ensureValidToken(excludeBaseURL: excludeBaseURL);
    var responseJson;

    final String? authToken = excludeBaseURL
        ? await SecureStorage.getNIFTAccessToken()
        : await SecureStorage.getDCPAccessToken();

    var uri = constructUrl(url, excludeBaseURL: excludeBaseURL);
    print("DELETE URL: $uri");

    try {
      final response = await http.delete(Uri.parse(uri), headers: {
        "content-type": "application/json",
        "accept": "application/json",
        "authorization": 'Bearer $authToken',
      });
      responseJson = _returnResponse(response);
    } on SocketException {
      throw FetchDataException('No Internet connection');
    }
    return responseJson;
  }

  /// Parse the response from the server
  dynamic _returnResponse(http.Response response, {BuildContext? context}) {
    switch (response.statusCode) {
      case 200:
      case 201:
      case 202:
      case 302:
        var responseBody = utf8.decode(response.bodyBytes);
        var responseJson =
            responseBody.isNotEmpty ? json.decode(responseBody) : null;
        return responseJson;
      case 400:
        var responseJson = response.body.isNotEmpty
            ? json.decode(response.body.toString())
            : null;
        throw BadRequestException(responseJson?["message"] ?? "Bad Request");
      case 403:
        throw UnauthorisedException(response.body.toString());
      case 500:
      default:
        throw FetchDataException(
            'Error occurred while communicating with server. Status code: ${response.statusCode}');
    }
  }
}


// import 'dart:convert';
// import 'dart:io';
// import 'package:flutter/material.dart';
// import 'package:http/http.dart' as http;
// import 'package:intl/intl.dart';
//
// import '../utils/secure_storage.dart';
// import 'api_base.dart';
// import 'api_exception.dart';
// import 'api_path.dart';
//
// class HttpClient {
//   static final HttpClient _singleton = HttpClient._internal();
//   factory HttpClient() => _singleton;
//   HttpClient._internal();
//
//   static const Map<String, String> defaultHeaders = {
//     "content-type": "application/json",
//     "accept": "application/json",
//   };
//
//   /// General method to handle token-based headers
//   Future<Map<String, String>> _getHeaders({required bool excludeBaseURL}) async {
//     final String? authToken = excludeBaseURL
//         ? await SecureStorage.getNIFTAccessToken()
//         : await SecureStorage.getDCPAccessToken();
//
//     return {
//       ...defaultHeaders,
//       if (authToken != null) "authorization": 'Bearer $authToken',
//     };
//   }
//
//   /// Ensure token validity and refresh if needed
//   Future<void> _ensureValidToken({bool excludeBaseURL = false}) async {
//     if (await _isTokenExpired(excludeBaseURL: excludeBaseURL)) {
//       await _refreshToken(excludeBaseURL: excludeBaseURL);
//     }
//   }
//
//   /// Check if the token is expired
//   Future<bool> _isTokenExpired({required bool excludeBaseURL}) async {
//     final expiryTimeString = excludeBaseURL
//         ? await SecureStorage.getNIFTAccessTokenExpiryTime()
//         : await SecureStorage.getDCPAccessTokenExpiryTime();
//
//     if (expiryTimeString == null) return true;
//
//     final expiryTime = DateTime.parse(expiryTimeString).toUtc();
//     final currentTime = DateTime.now().toUtc();
//     return currentTime.isAfter(expiryTime);
//   }
//
//   /// Refresh the token
//   Future<void> _refreshToken({bool excludeBaseURL = false}) async {
//     final requestBody = excludeBaseURL
//         ? {
//       "client_id": "client_id",
//       "client_secret": "client_secret",
//       "branch_code": "branch_code",
//       "cnic": "cnic",
//     }
//         : {
//       "client_id": "client_id",
//       "client_secret": "client_secret",
//     };
//
//     final url = excludeBaseURL
//         ? "${ApiBase.NIFTBaseURL}${ApiPathHelper.getValue(APIPath.NIFTAuthentication)}"
//         : "${ApiPathHelper.getValue(APIPath.DCPAuthentication)}/generate-token/";
//
//     final response = await _makeRequest(
//       method: "POST",
//       url: url,
//       body: requestBody,
//       headers: defaultHeaders,
//     );
//
//     final expiresInSeconds = response["expires_in"];
//     final expiryTime = DateTime.now().add(Duration(seconds: expiresInSeconds));
//     final formattedExpiryTime =
//     DateFormat('yyyy-MM-dd HH:mm:ss').format(expiryTime);
//
//     if (excludeBaseURL) {
//       SecureStorage.setNIFTAccessToken(response["access_token"]);
//       SecureStorage.setNIFTAccessTokenExpiryTime(formattedExpiryTime);
//     } else {
//       SecureStorage.setDCPAccessToken(response["token"]);
//       SecureStorage.setAccessDCPTokenExpiryTime(formattedExpiryTime);
//     }
//   }
//
//   /// Make a generic HTTP request
//   Future<dynamic> _makeRequest({
//     required String method,
//     required String url,
//     Map<String, String>? headers,
//     dynamic body,
//   }) async {
//     final uri = Uri.parse(url);
//     final http.Client client = http.Client();
//     http.Response response;
//
//     try {
//       switch (method.toUpperCase()) {
//         case "GET":
//           response = await client.get(uri, headers: headers);
//           break;
//         case "POST":
//           response = await client.post(uri, headers: headers, body: json.encode(body));
//           break;
//         case "PUT":
//           response = await client.put(uri, headers: headers, body: json.encode(body));
//           break;
//         case "DELETE":
//           response = await client.delete(uri, headers: headers);
//           break;
//         default:
//           throw UnsupportedError("HTTP method $method is not supported.");
//       }
//       return _handleResponse(response);
//     } on SocketException {
//       throw FetchDataException("No Internet connection");
//     } finally {
//       client.close();
//     }
//   }
//
//   /// Handle server response
//   dynamic _handleResponse(http.Response response) {
//     final responseBody = utf8.decode(response.bodyBytes);
//     final responseJson = responseBody.isNotEmpty ? json.decode(responseBody) : null;
//
//     switch (response.statusCode) {
//       case 200:
//       case 201:
//       case 202:
//         return responseJson;
//       case 400:
//         throw BadRequestException(responseJson?["message"] ?? "Bad Request");
//       case 403:
//         throw UnauthorisedException(response.body);
//       case 500:
//       default:
//         throw FetchDataException(
//           "Server error: ${response.statusCode}",
//         );
//     }
//   }
//
//   /// Public method to perform GET requests
//   Future<dynamic> get(String url, {bool excludeBaseURL = false, Map<String, String>? params}) async {
//     await _ensureValidToken(excludeBaseURL: excludeBaseURL);
//     final headers = await _getHeaders(excludeBaseURL: excludeBaseURL);
//     final constructedUrl = _constructUrl(url, params: params, excludeBaseURL: excludeBaseURL);
//
//     return await _makeRequest(method: "GET", url: constructedUrl, headers: headers);
//   }
//
//   /// Public method to perform POST requests
//   Future<dynamic> post(String url, dynamic body, {bool excludeBaseURL = false}) async {
//     await _ensureValidToken(excludeBaseURL: excludeBaseURL);
//     final headers = await _getHeaders(excludeBaseURL: excludeBaseURL);
//     final constructedUrl = _constructUrl(url, excludeBaseURL: excludeBaseURL);
//
//     return await _makeRequest(method: "POST", url: constructedUrl, headers: headers, body: body);
//   }
//
//   /// Construct URL with optional query parameters
//   String _constructUrl(String url, {Map<String, String>? params, bool excludeBaseURL = false}) {
//     final queryString = params != null ? Uri(queryParameters: params).query : "";
//     final fullUrl = "$url${queryString.isNotEmpty ? '?$queryString' : ''}";
//     return excludeBaseURL ? fullUrl : "${ApiBase.baseURL}$fullUrl";
//   }
// }
//
