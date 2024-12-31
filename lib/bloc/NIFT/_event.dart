part of '_bloc.dart';

sealed class NIFTEvent extends Equatable {
  const NIFTEvent();

  @override
  List<Object?> get props => [];
}

class NIFTAuthenticate extends NIFTEvent {
  final String? client_id;
  final String? client_secret;
  final String? branch_code;
  final String? cnic;

  const NIFTAuthenticate(
       this.client_id, this.client_secret, this.branch_code, this.cnic);

  @override
  List<Object?> get props => [client_id, client_secret, branch_code, cnic];
}


class DepositCheque extends NIFTEvent {
  final String issuerBankCode;
  final String issuerAccountNumber;
  final String issuerAccountTitle;
  final String beneficiaryBankCode;
  final String beneficiaryAccountNumber;
  final String beneficiaryAccountTitle;
  final String chequeNumber;
  final double amount;
  final String chequeDate;
  final String chequeFrontImg;
  final String chequeBackImg;
  final String mfa;
  final String depositorType;
  final String status;
  final double latitude;
  final double longitude;
  final String deviceID;

  const DepositCheque({
    required this.issuerBankCode,
    required this.issuerAccountNumber,
    required this.issuerAccountTitle,
    required this.beneficiaryBankCode,
    required this.beneficiaryAccountNumber,
    required this.beneficiaryAccountTitle,
    required this.chequeNumber,
    required this.amount,
    required this.chequeDate,
    required this.chequeFrontImg,
    required this.chequeBackImg,
    required this.mfa,
    required this.depositorType,
    required this.status,
    required this.latitude,
    required this.longitude,
    required this.deviceID
  });

  @override
  List<Object?> get props => [
    issuerBankCode,
    issuerAccountNumber,
    issuerAccountTitle,
    beneficiaryBankCode,
    beneficiaryAccountNumber,
    beneficiaryAccountTitle,
    chequeNumber,
    amount,
    chequeDate,
    chequeFrontImg,
    chequeBackImg,
    mfa,
    depositorType,
    status,
    latitude,
    longitude,
    deviceID
  ];

}