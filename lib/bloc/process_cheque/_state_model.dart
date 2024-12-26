import 'package:equatable/equatable.dart';

import '../../model/chequeData.dart';

class ProcessChequeStateModel extends Equatable {
  const ProcessChequeStateModel({
    this.chequeData,
    this.errorMessage,
    this.selectedAccount,
    this.chequeDetailsParseWithGPT,
    this.configSetting,
  });

  final ChequeData? chequeData;
  final String? errorMessage;
  final int? selectedAccount;
  final Config? configSetting;
  final ChequeDetailsParseWithGPT? chequeDetailsParseWithGPT;

  ProcessChequeStateModel copyWith({
    ChequeData? chequeData,
    int? selectedAccount,
    String? errorMessage,
    Config? configSetting,
    ChequeDetailsParseWithGPT? chequeDetailsParseWithGPT
  }) {
    return ProcessChequeStateModel(
      chequeData: chequeData ?? this.chequeData,
      selectedAccount: selectedAccount ?? this.selectedAccount,
      errorMessage: errorMessage ?? this.errorMessage,
      configSetting: configSetting ?? this.configSetting,
      chequeDetailsParseWithGPT: chequeDetailsParseWithGPT ?? this.chequeDetailsParseWithGPT
    );
  }

  @override
  List<Object?> get props => [chequeData, errorMessage, selectedAccount, chequeDetailsParseWithGPT, configSetting];
}