import 'dart:async';
import 'dart:convert';

import 'package:digital_cheque_platform/network_services/api_path.dart';
import 'package:digital_cheque_platform/network_services/http_client.dart';

class NIFTRepository {
  final HttpClient? httpClient;

  NIFTRepository({this.httpClient});

  Future Authenticate(
      {required String client_id,
      required String client_secret,
      required String branch_code,
      required String cnic}) async {

    var requestBody = {
      "client_id": client_id,
      "client_secret": client_secret,
      "branch_code": branch_code,
      "cnic": cnic,
    };

    final response = await HttpClient.instance.postData(
        ApiPathHelper.getValue(APIPath.NIFTAuthentication),
        json.encode(requestBody),
        null);

    return response;
  }
}
