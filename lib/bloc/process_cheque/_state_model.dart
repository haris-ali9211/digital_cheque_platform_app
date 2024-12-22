import 'package:equatable/equatable.dart';

import '../../model/chequeData.dart';

class ProcessChequeStateModel extends Equatable {
  const ProcessChequeStateModel({
    this.chequeData,
    this.errorMessage,
    this.selectedAccount,
    this.chequeDetailsParseWithGPT,
  });

  final ChequeData? chequeData;
  final String? errorMessage;
  final int? selectedAccount;
  final ChequeDetailsParseWithGPT? chequeDetailsParseWithGPT;

  ProcessChequeStateModel copyWith({
    ChequeData? chequeData,
    int? selectedAccount,
    String? errorMessage,
    ChequeDetailsParseWithGPT? chequeDetailsParseWithGPT
  }) {
    return ProcessChequeStateModel(
      chequeData: chequeData ?? this.chequeData,
      selectedAccount: selectedAccount ?? this.selectedAccount,
      errorMessage: errorMessage ?? this.errorMessage,
      chequeDetailsParseWithGPT: chequeDetailsParseWithGPT ?? this.chequeDetailsParseWithGPT
    );
  }

  @override
  List<Object?> get props => [chequeData, errorMessage, selectedAccount, chequeDetailsParseWithGPT];
}