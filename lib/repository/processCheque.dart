import 'dart:async';

import 'package:digital_cheque_platform/network_services/api_path.dart';
import 'package:digital_cheque_platform/network_services/http_client.dart';

import '../model/chequeData.dart';

class ProcessChequeRepository {
  final HttpClient? httpClient;

  ProcessChequeRepository({this.httpClient});

  Future<dynamic> processCheque(dynamic file) async {
    final response = await HttpClient.instance.postFormDataWithFile(
        '${ApiPathHelper.getValue(APIPath.processCheque)}', file);

    ChequeData chequeData = ChequeData.fromJson(response);
    return chequeData;
  }
}
