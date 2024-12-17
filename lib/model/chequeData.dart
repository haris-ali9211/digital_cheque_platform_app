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
