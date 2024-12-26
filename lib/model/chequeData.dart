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
  final String ibanNumber;
  final String chequeNumber;
  final String payeeName;
  final String amountNumeric;
  final String amountWritten;
  final String accountHolderName;
  final String bankName;
  final String branchName;
  final String branchCode;
  final String bankAddress;
  final bool stampPresence;
  final int stampCount;
  final bool signaturePresence;
  final int signatureCount;

  ChequeDetailsParseWithGPT({
    required this.micrCode,
    required this.date,
    required this.ibanNumber,
    required this.chequeNumber,
    required this.payeeName,
    required this.amountNumeric,
    required this.amountWritten,
    required this.accountHolderName,
    required this.bankName,
    required this.branchName,
    required this.branchCode,
    required this.bankAddress,
    required this.stampPresence,
    required this.stampCount,
    required this.signaturePresence,
    required this.signatureCount,
  });

  // Factory constructor to create an instance from JSON
  factory ChequeDetailsParseWithGPT.fromJson(Map<String, dynamic> json) {
    return ChequeDetailsParseWithGPT(
      micrCode: json['MICR_Code'] as String? ?? '',
      date: json['Date'] as String? ?? '',
      ibanNumber: json['IBAN_Number'] as String? ?? '',
      chequeNumber: json['Cheque_Number'] as String? ?? '',
      payeeName: json['Payee_Name'] as String? ?? '',
      amountNumeric: json['Amount']?['Amount_Numeric'] as String? ?? '',
      amountWritten: json['Amount']?['Amount_Written'] as String? ?? '',
      accountHolderName: json['Account_Holder_Name'] as String? ?? '',
      bankName: json['Bank_Name'] as String? ?? '',
      branchName: json['Bank_Details']?['Branch_Name'] as String? ?? '',
      branchCode: json['Bank_Details']?['Branch_Code'] as String? ?? '',
      bankAddress: json['Bank_Details']?['Bank_Address'] as String? ?? '',
      stampPresence: (json['Stamp_Presence'] as String? ?? 'FALSE').toUpperCase() == 'TRUE',
      stampCount: json['Stamp_Count'] as int? ?? 0,
      signaturePresence: (json['Signature_Presence'] as String? ?? 'FALSE').toUpperCase() == 'TRUE',
      signatureCount: json['Signature_Count'] as int? ?? 0,
    );
  }

  // Method to convert the instance back to JSON
  Map<String, dynamic> toJson() {
    return {
      'MICR_Code': micrCode,
      'Date': date,
      'IBAN_Number': ibanNumber,
      'Cheque_Number': chequeNumber,
      'Payee_Name': payeeName,
      'Amount': {
        'Amount_Numeric': amountNumeric,
        'Amount_Written': amountWritten,
      },
      'Account_Holder_Name': accountHolderName,
      'Bank_Name': bankName,
      'Bank_Details': {
        'Branch_Name': branchName,
        'Branch_Code': branchCode,
        'Bank_Address': bankAddress,
      },
      'Stamp_Presence': stampPresence ? 'TRUE' : 'FALSE',
      'Stamp_Count': stampCount,
      'Signature_Presence': signaturePresence ? 'TRUE' : 'FALSE',
      'Signature_Count': signatureCount,
    };
  }
}


class Config {
  EnvironmentVariables? environmentVariables;

  Config({this.environmentVariables});

  factory Config.fromJson(Map<String, dynamic> json) {
    return Config(
      environmentVariables: json['environment_variables'] != null
          ? EnvironmentVariables.fromJson(json['environment_variables'])
          : null,
    );
  }

  Map<String, dynamic> toJson() {
    return {
      if (environmentVariables != null)
        'environment_variables': environmentVariables!.toJson(),
    };
  }
}

class EnvironmentVariables {
  String? imageCompression;

  EnvironmentVariables({this.imageCompression});

  factory EnvironmentVariables.fromJson(Map<String, dynamic> json) {
    return EnvironmentVariables(
      imageCompression: json['IMAGE_COMPRESSION'],
    );
  }

  Map<String, dynamic> toJson() {
    return {
      if (imageCompression != null) 'IMAGE_COMPRESSION': imageCompression,
    };
  }
}



