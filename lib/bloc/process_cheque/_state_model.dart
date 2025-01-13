import 'package:equatable/equatable.dart';

import '../../model/chequeData.dart';

class ProcessChequeStateModel extends Equatable {
  const ProcessChequeStateModel({
    this.errorMessage,
    this.selectedAccount,
    this.chequeDetailsParseWithGPT,
      this.extractedMicrCode});

  final String? errorMessage;
  final int? selectedAccount;
  final ChequeDetailsParseWithGPT? chequeDetailsParseWithGPT;
  final String? extractedMicrCode;

  ProcessChequeStateModel copyWith({
    int? selectedAccount,
    String? errorMessage,
    ChequeDetailsParseWithGPT? chequeDetailsParseWithGPT,
    String? extractedMicrCode,
  }) {
    return ProcessChequeStateModel(
      selectedAccount: selectedAccount ?? this.selectedAccount,
      errorMessage: errorMessage ?? this.errorMessage,
        chequeDetailsParseWithGPT:
            chequeDetailsParseWithGPT ?? this.chequeDetailsParseWithGPT,
        extractedMicrCode: extractedMicrCode ?? this.extractedMicrCode);
  }

  @override
  List<Object?> get props => [errorMessage, selectedAccount, chequeDetailsParseWithGPT, extractedMicrCode];
}