import 'package:equatable/equatable.dart';

import '../../model/chequeData.dart';

class ProcessChequeStateModel extends Equatable {
  const ProcessChequeStateModel({
    this.chequeData,
    this.errorMessage,
    this.selectedAccount,
  });

  final ChequeData? chequeData;
  final String? errorMessage;
  final int? selectedAccount;

  ProcessChequeStateModel copyWith({
    ChequeData? chequeData,
    int? selectedAccount,
    String? errorMessage,
  }) {
    return ProcessChequeStateModel(
      chequeData: chequeData ?? this.chequeData,
      selectedAccount: selectedAccount ?? this.selectedAccount,
      errorMessage: errorMessage ?? this.errorMessage,
    );
  }

  @override
  List<Object?> get props => [chequeData, errorMessage, selectedAccount];
}