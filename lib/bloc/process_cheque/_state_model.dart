import 'package:equatable/equatable.dart';

import '../../model/chequeData.dart';

class ProcessChequeStateModel extends Equatable {
  const ProcessChequeStateModel({
    this.chequeData,
    this.errorMessage,
  });

  final ChequeData? chequeData;
  final String? errorMessage;

  ProcessChequeStateModel copyWith({
    ChequeData? chequeData,
    String? errorMessage,
  }) {
    return ProcessChequeStateModel(
      chequeData: chequeData ?? this.chequeData,
      errorMessage: errorMessage ?? this.errorMessage,
    );
  }

  @override
  List<Object?> get props => [chequeData, errorMessage];
}