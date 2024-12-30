import 'dart:convert';
import 'dart:io';

import 'package:flutter/material.dart';
import 'package:http/http.dart' as http;

import '../repository/NIFT.dart';
import '../repository/config.dart';
import '../utils/secure_storage.dart';
import 'api_base.dart';
import 'api_exception.dart';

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

    // Get current time in UTC
    final currentTime = DateTime.now().toUtc();

    print("isTokenExpired ${currentTime.isAfter(expiryTime)}");
    print("isTokenExpired Expiry Time: $expiryTime");
    print("isTokenExpired Current Time: $currentTime");

    return currentTime.isAfter(expiryTime);
  }

  /// Refresh the token
  Future<void> refreshToken({bool excludeBaseURL = false}) async {
    if(excludeBaseURL == true){
       final ConfigRepository _configRepository = ConfigRepository();
       await _configRepository.generateToken(client_id: "client_id", client_secret: "client_secret");
    }else{
      final NIFTRepository _niftRepository = NIFTRepository();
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
        ? await SecureStorage.getDCPAccessToken()
        : await SecureStorage.getNIFTAccessToken();

    var uri = constructUrl(url, excludeBaseURL: excludeBaseURL, params: params);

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
