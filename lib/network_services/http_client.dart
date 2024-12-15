// import 'dart:convert';
// import 'dart:io';
//
// import 'package:flutter/material.dart';
// import 'package:http/http.dart' as http;
// import 'package:http_interceptor/http/intercepted_client.dart';
// import 'package:flutter_secure_storage/flutter_secure_storage.dart';
//
// import '../utils/secure_storage.dart';
// import '../utils/static_data.dart';
// import 'api_base.dart';
// import 'api_exception.dart';
//
// // const authorization = "Bearer Yh32eQwRucDxAsJdXL4PGmlCsgRCFOx5";
//
// class HttpClient {
//   static final HttpClient _singleton = HttpClient();
//
//   static HttpClient get instance => _singleton;
//
//
//   Future<dynamic> fetchData(String url, BuildContext? context,
//       {Map<String, dynamic>? params}) async {
//     String? token ;
//     // print(token);
//     final authorization = "Bearer $token";
//
//     var responseJson;
//
//     var uri = ApiBase.baseURL +
//         url +
//         ((params != null) ? queryParameters(params) : "");
//
//     print("GET: ${Uri.parse(uri)}");
//     // print("GET: ${Uri.parse(uri)}");
//     try {
//
//       final response = await client.get(Uri.parse(uri), headers: {
//         "content-type": "application/json",
//         "accept": "application/json",
//         "authorization": authorization,
//       });
//       responseJson = _returnResponse(response, context: context);
//     } on SocketException {
//       StaticData.rootScaffoldMessengerKey.currentState?.showSnackBar(
//         const SnackBar(
//           content: Text("No Internet connection"),
//         ),
//       );
//       throw FetchDataException('There was a problem with fetching the data');
//     }
//     return responseJson;
//   }
//
//   String queryParameters(Map<String, dynamic> params) {
//     final jsonString = Uri(queryParameters: params);
//     // final jsonString = Uri(queryParameters: params);
//     return '?${jsonString.query}';
//   }
//
//   Future<dynamic> postData(String url, dynamic body, BuildContext? context,
//       {Map<String, String>? params,
//         String? token,
//         bool excludeBaseURL = false}) async {
//     String? token ;
//     final authorization = "Bearer $token";
//
//     var responseJson;
//
//     var uri = excludeBaseURL
//         ? url
//         : ApiBase.baseURL +
//         url +
//         ((params != null) ? this.queryParameters(params) : "");
//
//     print("POST: ${Uri.parse(uri)}");
//     // print("POST: ${Uri.parse(uri)}");
//     try {
//       var response = await client.post(Uri.parse(uri), body: body, headers: {
//         "content-type": "application/json",
//         "accept": "application/json",
//         "authorization": authorization
//       });
//       responseJson = _returnResponse(response);
//     } on SocketException {
//       StaticData.rootScaffoldMessengerKey.currentState?.showSnackBar(
//         const SnackBar(
//           content: Text("No Internet connection"),
//         ),
//       );
//       throw FetchDataException('There was a problem with posting data');
//     }
//     return responseJson;
//   }
//
//   Future<dynamic> putData(String url, dynamic body, BuildContext? context,
//       {String? token}) async {
//     String? token =  await FirebaseAuth.instance.currentUser?.getIdToken();
//     final authorization = "Bearer $token";
//
//     var responseJson;
//     print("PUT: ${Uri.parse(ApiBase.baseURL + url)}");
//     // print("PUT: ${Uri.parse(ApiBase.baseURL + url)}");
//     try {
//       final response = await client
//           .put(Uri.parse(ApiBase.baseURL + url), body: body, headers: {
//         "content-type": "application/json",
//         "accept": "application/json",
//         "authorization": authorization
//       });
//       responseJson = _returnResponse(response);
//     } on SocketException {
//       StaticData.rootScaffoldMessengerKey.currentState?.showSnackBar(
//         const SnackBar(
//           content: Text("No Internet connection"),
//         ),
//       );
//       throw FetchDataException('There was a problem with putting data');
//     }
//     return responseJson;
//   }
//
//   Future<dynamic> deleteData(String url, BuildContext context,
//       {String? token}) async {
//     String? token =  await FirebaseAuth.instance.currentUser?.getIdToken();
//     final authorization = "Bearer $token";
//
//     var responseJson;
//     var uri = ApiBase.baseURL + url;
//     print("DELETE: ${Uri.parse(uri)}");
//     // print("DELETE: ${Uri.parse(uri)}");
//     try {
//       final response = await client.delete(Uri.parse(uri), headers: {
//         "content-type": "application/json",
//         "accept": "application/json",
//         "authorization": authorization
//       });
//       responseJson = _returnResponse(response);
//     } on SocketException {
//       StaticData.rootScaffoldMessengerKey.currentState?.showSnackBar(
//         const SnackBar(
//           content: Text("No Internet connection"),
//         ),
//       );
//       throw FetchDataException('There was problem with putting data');
//     }
//     return responseJson;
//   }
//
//   Future<dynamic> postDataWithoutToken(String url, dynamic body, BuildContext? context,
//       {Map<String, String>? params,
//         String? token,
//         bool excludeBaseURL = false}) async {
//     String? token = await SecureStorage.getAccessToken();
//     final authorization = "Bearer $token";
//
//     var responseJson;
//
//     var uri = excludeBaseURL
//         ? url
//         : ApiBase.baseURL +
//         url +
//         ((params != null) ? this.queryParameters(params) : "");
//
//     print("POST: ${Uri.parse(uri)}");
//     // print("POST: ${Uri.parse(uri)}");
//     try {
//       var response = await client.post(Uri.parse(uri), body: body, headers: {
//         "content-type": "application/json",
//         "accept": "application/json",
//         // "authorization": authorization
//       });
//       responseJson = _returnResponse(response);
//     } on SocketException {
//       StaticData.rootScaffoldMessengerKey.currentState?.showSnackBar(
//         const SnackBar(
//           content: Text("No Internet connection"),
//         ),
//       );
//       throw FetchDataException('There was a problem with posting data');
//     }
//     return responseJson;
//   }
//
//   dynamic _returnResponse(http.Response response, {BuildContext? context}) {
//     switch (response.statusCode) {
//       case 201:
//       case 202:
//       case 200:
//       case 302:
//         var responseJson = response.body.isNotEmpty
//             ? json.decode(response.body.toString())
//             : null;
//         return responseJson;
//       case 400:
//         var responseJson = response.body.isNotEmpty
//             ? json.decode(response.body.toString())
//             : null;
//         throw BadRequestException(responseJson["error"] ?? responseJson["SubscriptionError"]);
//     // case 401:
//     // return Navigator.pushAndRemoveUntil(
//     //   context!,
//     //   MaterialPageRoute(builder: (context) => Login()),
//     //   (Route<dynamic> route) => false,
//     // );
//       case 403:
//         throw UnauthorisedException(response.body.toString());
//       case 500:
//       default:
//         throw FetchDataException(
//             'Error occurred while Communication with Server with StatusCode : ${response.statusCode}');
//     }
//   }
// }
