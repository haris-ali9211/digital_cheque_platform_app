class ChequeData {
  final ChequeMicr chequeMicr;
  final ChequeAmountNumbers chequeAmountNumbers;

  ChequeData({required this.chequeMicr, required this.chequeAmountNumbers});

  factory ChequeData.fromJson(Map<String, dynamic> json) {
    return ChequeData(
      chequeMicr: ChequeMicr.fromJson(json['cheque_micr']),
      chequeAmountNumbers: ChequeAmountNumbers.fromJson(json['cheque_amount_numbers']),
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'cheque_micr': chequeMicr.toJson(),
      'cheque_amount_numbers': chequeAmountNumbers.toJson(),
    };
  }
}

class ChequeMicr {
  final String region;
  final String extractedText;

  ChequeMicr({required this.region, required this.extractedText});

  factory ChequeMicr.fromJson(Map<String, dynamic> json) {
    return ChequeMicr(
      region: json['region'],
      extractedText: json['extracted_text'],
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'region': region,
      'extracted_text': extractedText,
    };
  }
}

class ChequeAmountNumbers {
  final String region;
  final String extractedText;

  ChequeAmountNumbers({required this.region, required this.extractedText});

  factory ChequeAmountNumbers.fromJson(Map<String, dynamic> json) {
    return ChequeAmountNumbers(
      region: json['region'],
      extractedText: json['extracted_text'],
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'region': region,
      'extracted_text': extractedText,
    };
  }
}

class ChequeDetailsParseWithGPT {
  final String micrCode;
  final String date;
  final String iban;
  final String chequeNumber;
  final String payeeName;
  final String amountNumeric;
  final String amountWritten;
  final String accountHolderName;
  final String stamp;
  final String signature;

  ChequeDetailsParseWithGPT({
    required this.micrCode,
    required this.date,
    required this.iban,
    required this.chequeNumber,
    required this.payeeName,
    required this.amountNumeric,
    required this.amountWritten,
    required this.accountHolderName,
    required this.stamp,
    required this.signature,
  });

  // Factory constructor to create an instance from JSON
  factory ChequeDetailsParseWithGPT.fromJson(Map<String, dynamic> json) {
    return ChequeDetailsParseWithGPT(
      micrCode: json['MICR_Code'] as String,
      date: json['Date'] as String,
      iban: json['IBAN'] as String,
      chequeNumber: json['Cheque_Number'] as String,
      payeeName: json['Payee_Name'] as String,
      amountNumeric: json['Amount_Numeric'] as String,
      amountWritten: json['Amount_Written'] as String,
      accountHolderName: json['Account_Holder_Name'] as String,
      stamp: json['Stamp'] as String,
      signature: json['Signature'] as String,
    );
  }

  // Method to convert the instance back to JSON
  Map<String, dynamic> toJson() {
    return {
      'MICR_Code': micrCode,
      'Date': date,
      'IBAN': iban,
      'Cheque_Number': chequeNumber,
      'Payee_Name': payeeName,
      'Amount_Numeric': amountNumeric,
      'Amount_Written': amountWritten,
      'Account_Holder_Name': accountHolderName,
      'Stamp': stamp,
      'Signature': signature,
    };
  }
}

