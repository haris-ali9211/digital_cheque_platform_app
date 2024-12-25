part of '_bloc.dart';

sealed class ProcessChequeEvent extends Equatable {
  const ProcessChequeEvent();

  @override
  List<Object> get props => [];
}

class ProcessCheque extends ProcessChequeEvent {
  final File? file;
  // final String? url;

  const ProcessCheque({this.file});
  // const ProcessCheque({this.url});

  @override
  List<Object> get props => [file!];
  // List<Object> get props => [url!];
}

class SelectAccount extends ProcessChequeEvent {
  final int? accountIndex;

  const SelectAccount({this.accountIndex});

  @override
  List<Object> get props => [accountIndex!];
}
