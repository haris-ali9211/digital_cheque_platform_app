part of '_bloc.dart';

sealed class ProcessChequeEvent extends Equatable {
  const ProcessChequeEvent();

  @override
  List<Object> get props => [];
}

class ProcessCheque extends ProcessChequeEvent {
  final File? file;

  const ProcessCheque({this.file});

  @override
  List<Object> get props => [file!];
}

class FetchConfigSetting extends ProcessChequeEvent {
  @override
  List<Object> get props => [];
}

class SelectAccount extends ProcessChequeEvent {
  final int? accountIndex;

  const SelectAccount({this.accountIndex});

  @override
  List<Object> get props => [accountIndex!];
}
