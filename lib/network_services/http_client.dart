import 'dart:convert';
import 'dart:io';

import 'package:flutter/material.dart';
import 'package:http/http.dart' as http;

import 'api_base.dart';
import 'api_exception.dart';

class HttpClient {
  static final HttpClient _singleton = HttpClient();

  static HttpClient get instance => _singleton;

  Future<dynamic> fetchData(String url, BuildContext? context,
      {Map<String, String>? params, String? token}) async {
    var responseJson;

    var uri = ApiBase.baseURL +
        url +
        ((params != null) ? queryParameters(params) : "");

    try {
      final response = await http.get(Uri.parse(uri), headers: {
        "content-type": "application/json",
        "accept": "application/json",
        "authorization": 'Bearer $token',
      });
      responseJson = _returnResponse(response, context: context);
    } on SocketException {
      throw FetchDataException('No Internet connection');
    }
    return responseJson;
  }

  String queryParameters(Map<String, String> params) {
    final jsonString = Uri(queryParameters: params);
    return '?${jsonString.query}';
  }

  Future<dynamic> postData(String url, dynamic body, BuildContext? context,
      {Map<String, String>? params, String? token}) async {
    var responseJson;

    var uri = ApiBase.baseURL +
        url +
        ((params != null) ? queryParameters(params) : "");

    try {
      final response = await http.post(Uri.parse(uri), body: body, headers: {
        "content-type": "application/json",
        "accept": "application/json",
        "authorization": 'Bearer $token',
      });
      responseJson = _returnResponse(response);
    } on SocketException {
      throw FetchDataException('No Internet connection');
    } catch (e) {
      print(e);
    }
    return responseJson;
  }

  Future<dynamic> putData(String url, dynamic body, {String? token}) async {
    var responseJson;
    try {
      final response = await http
          .put(Uri.parse(ApiBase.baseURL + url), body: body, headers: {
        "content-type": "application/json",
        "accept": "application/json",
        "authorization": 'Bearer $token',
      });
      responseJson = _returnResponse(response);
    } on SocketException {
      throw FetchDataException('No Internet connection');
    }
    return responseJson;
  }

  Future<dynamic> postFormData(String url, dynamic body) async {
    var responseJson;
    try {
      final response =
          await http.post(Uri.parse(ApiBase.baseURL + url), body: body);

      responseJson = _returnResponse(response);
    } on SocketException {
      throw FetchDataException('No Internet connection');
    }
    return responseJson;
  }

  Future<dynamic> postFormDataWithFile(String url, File file) async {
    var responseJson;
    var request =
        http.MultipartRequest('POST', Uri.parse(ApiBase.baseURL + url));
    request.headers['accept'] = 'application/json';
    // request.headers['authorization'] = 'Bearer $token';

    // Attach file
    var fileName = file.path.split('/').last;
    request.files.add(await http.MultipartFile.fromPath('file', file.path,
        filename: fileName));

    try {
      final streamedResponse = await request.send();
      final response = await http.Response.fromStream(streamedResponse);
      responseJson =
          _returnResponse(response); // Use the same _returnResponse method
    } on SocketException {
      throw FetchDataException('No Internet connection');
    }
    return responseJson;
  }

  Future<dynamic> deleteData(String url, BuildContext context,
      {String? token}) async {
    var responseJson;
    var uri = ApiBase.baseURL + url;
    try {
      final response = await http.delete(Uri.parse(uri), headers: {
        "content-type": "application/json",
        "accept": "application/json",
        "authorization": 'Bearer $token',
      });
      responseJson = _returnResponse(response);
    } on SocketException {
      throw FetchDataException('No Internet connection');
    }
    return responseJson;
  }

  dynamic _returnResponse(http.Response response, {BuildContext? context}) {
    switch (response.statusCode) {
      case 201:
      case 202:
      case 200:
      case 302:
        var responseBody = utf8.decode(response.bodyBytes);
        var responseJson =
            responseBody.isNotEmpty ? json.decode(responseBody) : null;
        return responseJson;
      case 400:
        var responseJson = response.body.isNotEmpty
            ? json.decode(response.body.toString())
            : null;
        throw BadRequestException(responseJson["message"]);
      case 403:
        throw UnauthorisedException(response.body.toString());
      case 500:
      default:
        throw FetchDataException(
            'Error occurred while Communication with Server with StatusCode : ${response.statusCode}');
    }
  }
}
