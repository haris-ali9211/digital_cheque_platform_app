import 'dart:async';
import 'dart:convert';

import 'package:digital_cheque_platform/network_services/api_path.dart';
import 'package:digital_cheque_platform/network_services/http_client.dart';

import '../model/chequeData.dart';

class ProcessChequeRepository {
  final HttpClient? httpClient;

  ProcessChequeRepository({this.httpClient});

  Future processChequeWithGPT(String url) async {
    var requestBody = {
      "image_url": url,
    };

    final response = await HttpClient.instance.postData(
        "${ApiPathHelper.getValue(APIPath.analyzeChequeWithGPT)}/process-cheque-gpt/",
        json.encode(requestBody),
        null);

    ChequeDetailsParseWithGPT parsedResponse =
        ChequeDetailsParseWithGPT.fromJson(response);

    return parsedResponse;
  }
}
