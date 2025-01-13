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
    required int beneficiaryCnic,
    required String beneficiaryNickName,
    required double amount,
    required String payeeName,
    required String chequeDate,
    required int micrIssuerBank,
    required int micrIssuerBranch,
    required String micrIssuerAccountNumber,
    required int micrChequeNumber,
    required String ocrIssuerAccountTitle,
    required String ocrIssuerAccountNumber,
    required String ocrChequeNumber,
    required String icrChequeDate,
    required double icrAmount,
    required String icrPayeeTitle,
    required String icrAmountWords,
    required String micr,
    required int mfa,
    required String chequeFrontImg,
    required String chequeBackImg,
  }) async {
    var requestBody = {
      "beneficiary_cnic": beneficiaryCnic,
      "beneficiary_nick_name": beneficiaryNickName,
      "amount": amount,
      "payee_name": payeeName,
      "cheque_date": chequeDate,
      "micr_issuer_bank": micrIssuerBank,
      "micr_issuer_branch": micrIssuerBranch,
      "micr_issuer_account_number": micrIssuerAccountNumber,
      "micr_cheque_number": micrChequeNumber,
      "ocr_issuer_account_title": ocrIssuerAccountTitle,
      "ocr_issuer_account_number": ocrIssuerAccountNumber,
      "ocr_cheque_number": ocrChequeNumber,
      "icr_cheque_date": icrChequeDate,
      "icr_amount": icrAmount,
      "icr_payee_title": icrPayeeTitle,
      "icr_amount_words": icrAmountWords,
      "micr": micr,
      "mfa": mfa,
      "chequeFrontImg": chequeFrontImg,
      "chequeBackImg": chequeBackImg,
    };

    final response = await HttpClient.instance.postData(
        "${ApiBase.NIFTBaseURL}${ApiPathHelper.getValue(APIPath.NIFTDepositCheque)}/deposit",
        json.encode(requestBody),
        null,
        excludeBaseURL: true);

    return response;
  }
}
