import 'dart:async';
import 'dart:convert';

import 'package:digital_cheque_platform/network_services/api_path.dart';
import 'package:digital_cheque_platform/network_services/http_client.dart';
import 'package:digital_cheque_platform/utils/secure_storage.dart';
import 'package:intl/intl.dart';

import '../model/config.dart';

class ConfigRepository {
  final HttpClient? httpClient;

  ConfigRepository({this.httpClient});

  Future getConfigSetting() async {
    final response = await HttpClient.instance.fetchData(
        "${ApiPathHelper.getValue(APIPath.getConfigSetting)}/get-env/", null);

    Config parsedResponse = Config.fromJson(response);
    return parsedResponse;
  }

  Future generateToken(
      {required String client_id, required String client_secret}) async {

    var requestBody = {
      "client_id": client_id,
      "client_secret": client_secret,
    };

    final response = await HttpClient.instance.postData(
        "${ApiPathHelper.getValue(APIPath.DCPAuthentication)}/generate-token/",
        json.encode(requestBody),
        null);

    final expiresInSeconds = response["expires_in"];
    final expiryTime = DateTime.now().add(Duration(seconds: expiresInSeconds));

    final formattedExpiryTime = DateFormat('yyyy-MM-dd HH:mm:ss').format(expiryTime);

    SecureStorage.setDCPAccessToken(response["token"]);
    SecureStorage.setAccessDCPTokenExpiryTime(formattedExpiryTime);
  }
}
