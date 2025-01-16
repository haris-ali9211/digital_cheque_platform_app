import 'package:equatable/equatable.dart';

import '../../model/chequeData.dart';


class ProcessChequeStateModel extends Equatable {
  const ProcessChequeStateModel({
    this.errorMessage,
    this.selectedAccount,
    this.chequeDetailsParseWithGPT,
    this.extractedMicrCode,
    this.micrCodeProcessingStatus = ExtractMicrCodeStatus.initial,
  });

  final String? errorMessage;
  final int? selectedAccount;
  final ChequeDetailsParseWithGPT? chequeDetailsParseWithGPT;
  final String? extractedMicrCode;
  final ExtractMicrCodeStatus micrCodeProcessingStatus;

  ProcessChequeStateModel copyWith({
    int? selectedAccount,
    String? errorMessage,
    ChequeDetailsParseWithGPT? chequeDetailsParseWithGPT,
    String? extractedMicrCode,
    ExtractMicrCodeStatus? micrCodeProcessingStatus,
  }) {
    return ProcessChequeStateModel(
      selectedAccount: selectedAccount ?? this.selectedAccount,
      errorMessage: errorMessage ?? this.errorMessage,
        chequeDetailsParseWithGPT:
            chequeDetailsParseWithGPT ?? this.chequeDetailsParseWithGPT,
      extractedMicrCode: extractedMicrCode ?? this.extractedMicrCode,
      micrCodeProcessingStatus:
          micrCodeProcessingStatus ?? this.micrCodeProcessingStatus,
    );
  }

  @override
  List<Object?> get props => [
        errorMessage,
        selectedAccount,
        chequeDetailsParseWithGPT,
        extractedMicrCode,
        micrCodeProcessingStatus
      ];
}