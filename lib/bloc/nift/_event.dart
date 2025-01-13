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
  final int beneficiaryCnic; // Added for beneficiary_cnic
  final String beneficiaryNickName; // Added for beneficiary_nick_name
  final double amount; // Same as amount in JSON
  final String payeeName; // Added for payee_name
  final String chequeDate; // Same as cheque_date in JSON
  final int micrIssuerBank; // Added for micr_issuer_bank
  final int micrIssuerBranch; // Added for micr_issuer_branch
  final String micrIssuerAccountNumber; // Added for micr_issuer_account_number
  final int micrChequeNumber; // Added for micr_cheque_number
  final String ocrIssuerAccountTitle; // Added for ocr_issuer_account_title
  final String ocrIssuerAccountNumber; // Added for ocr_issuer_account_number
  final String ocrChequeNumber; // Added for ocr_cheque_number
  final String icrChequeDate; // Added for icr_cheque_date
  final double icrAmount; // Added for icr_amount
  final String icrPayeeTitle; // Added for icr_payee_title
  final String icrAmountWords; // Added for icr_amount_words
  final String micr; // Added for micr
  final int mfa; // Same as mfa in JSON
  final String chequeFrontImg; // Same as chequeFrontImg in JSON
  final String chequeBackImg; // Same as chequeBackImg in JSON

  const DepositCheque({
    required this.beneficiaryCnic,
    required this.beneficiaryNickName,
    required this.amount,
    required this.payeeName,
    required this.chequeDate,
    required this.micrIssuerBank,
    required this.micrIssuerBranch,
    required this.micrIssuerAccountNumber,
    required this.micrChequeNumber,
    required this.ocrIssuerAccountTitle,
    required this.ocrIssuerAccountNumber,
    required this.ocrChequeNumber,
    required this.icrChequeDate,
    required this.icrAmount,
    required this.icrPayeeTitle,
    required this.icrAmountWords,
    required this.micr,
    required this.mfa,
    required this.chequeFrontImg,
    required this.chequeBackImg,
  });

  @override
  List<Object?> get props => [
    beneficiaryCnic,
    beneficiaryNickName,
    amount,
    payeeName,
    chequeDate,
    micrIssuerBank,
    micrIssuerBranch,
    micrIssuerAccountNumber,
    micrChequeNumber,
    ocrIssuerAccountTitle,
    ocrIssuerAccountNumber,
    ocrChequeNumber,
    icrChequeDate,
    icrAmount,
    icrPayeeTitle,
    icrAmountWords,
    micr,
    mfa,
    chequeFrontImg,
    chequeBackImg,
  ];
}
