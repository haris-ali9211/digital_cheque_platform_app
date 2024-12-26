import 'dart:async';
import 'dart:convert';

import 'package:digital_cheque_platform/network_services/api_path.dart';
import 'package:digital_cheque_platform/network_services/http_client.dart';

import '../model/chequeData.dart';

class ProcessChequeRepository {
  final HttpClient? httpClient;

  ProcessChequeRepository({this.httpClient});

  Future<dynamic> processCheque(dynamic file) async {
    final response = await HttpClient.instance.postFormDataWithFile(
        ApiPathHelper.getValue(APIPath.processCheque), file);

    ChequeData chequeData = ChequeData.fromJson(response);
    return chequeData;
  }

  Future processChequeWithGPT(String url) async {
    var requestBody = {
      "image_url": url,
    };

    final response = await HttpClient.instance.postData(
        ApiPathHelper.getValue(APIPath.analyzeChequeWithGPT),
        json.encode(requestBody),
        null);

    ChequeDetailsParseWithGPT parsedResponse =
        ChequeDetailsParseWithGPT.fromJson(response);

    return parsedResponse;
  }

  Future getConfigSetting() async {
    final response = await HttpClient.instance
        .fetchData(ApiPathHelper.getValue(APIPath.getConfigSetting), null);

    Config parsedResponse = Config.fromJson(response);
    return parsedResponse;
  }
}
