import 'dart:async';
import 'dart:convert';

import 'package:digital_cheque_platform/network_services/api_base.dart';
import 'package:digital_cheque_platform/network_services/api_path.dart';
import 'package:digital_cheque_platform/network_services/http_client.dart';
import 'package:intl/intl.dart';

import '../utils/secure_storage.dart';

class NIFTRepository {
  final HttpClient? httpClient;

  NIFTRepository({this.httpClient});

  Future NIFTAuthenticate(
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
        "${ApiBase.NIFTBaseURL}${ApiPathHelper.getValue(APIPath.NIFTAuthentication)}",
        json.encode(requestBody),
        null,
        excludeBaseURL: true);

    final expiresInSeconds = response["expires_in"];
    final expiryTime = DateTime.now().add(Duration(seconds: expiresInSeconds));
    final formattedExpiryTime =
        DateFormat('yyyy-MM-dd HH:mm:ss').format(expiryTime);

    SecureStorage.setNIFTAccessToken(response["access_token"]);
    SecureStorage.setNIFTAccessTokenExpiryTime(formattedExpiryTime);

    return response;
  }

  Future NIFTDepositCheque({
    required String issuerBankCode,
    required String issuerAccountNumber,
    required String issuerAccountTitle,
    required String beneficiaryBankCode,
    required String beneficiaryAccountNumber,
    required String beneficiaryAccountTitle,
    required String chequeNumber,
    required double chequeAmount,
    required String chequeDate,
    required String chequeFrontImg,
    required String chequeBackImg,
    required String mfa,
    required String depositorType,
    required String status,
    required double latitude,
    required double longitude,
    required String deviceID,
  }) async {
    var requestBody = {
      "issuer_bank_code": issuerBankCode,
      "issuer_account_number": issuerAccountNumber,
      "issuer_account_title": issuerAccountTitle,
      "beneficiary_bank_code": beneficiaryBankCode,
      "beneficiary_account_number": beneficiaryAccountNumber,
      "beneficiary_account_title": beneficiaryAccountTitle,
      "cheque_number": chequeNumber,
      "cheque_amount": chequeAmount,
      "cheque_date": chequeDate,
      "cheque_front_img": chequeFrontImg,
      "cheque_back_img": chequeBackImg,
      "mfa": mfa,
      "depositor_type": depositorType,
      "status": status,
      "latitude": latitude,
      "longitude": longitude,
      "device_id": deviceID,
    };

    final response = await HttpClient.instance.postData(
        "${ApiBase.NIFTBaseURL}${ApiPathHelper.getValue(APIPath.NIFTDepositCheque)}/deposit",
        json.encode(requestBody),
        null,
        excludeBaseURL: true);

    return response;
  }
}
