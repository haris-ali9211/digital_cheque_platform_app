import 'package:equatable/equatable.dart';

import '../../model/chequeData.dart';

class ProcessChequeStateModel extends Equatable {
  const ProcessChequeStateModel({
    this.errorMessage,
    this.selectedAccount,
    this.chequeDetailsParseWithGPT,
  });

  final String? errorMessage;
  final int? selectedAccount;
  final ChequeDetailsParseWithGPT? chequeDetailsParseWithGPT;

  ProcessChequeStateModel copyWith({
    int? selectedAccount,
    String? errorMessage,
    ChequeDetailsParseWithGPT? chequeDetailsParseWithGPT
  }) {
    return ProcessChequeStateModel(
      selectedAccount: selectedAccount ?? this.selectedAccount,
      errorMessage: errorMessage ?? this.errorMessage,
      chequeDetailsParseWithGPT: chequeDetailsParseWithGPT ?? this.chequeDetailsParseWithGPT
    );
  }

  @override
  List<Object?> get props => [errorMessage, selectedAccount, chequeDetailsParseWithGPT];
}