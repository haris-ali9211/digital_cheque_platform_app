part of '_bloc.dart';

sealed class ProcessChequeState extends Equatable {
  final ProcessChequeStateModel processChequeStateModel;

  const ProcessChequeState({required this.processChequeStateModel});

  @override
  List<Object> get props => [
        processChequeStateModel,
      ];
}

// initial state
class ProcessChequeInitial extends ProcessChequeState {
  ProcessChequeInitial()
      : super(processChequeStateModel: ProcessChequeStateModel());
}

// process cheque
class ProcessChequeStateLoading extends ProcessChequeState {
  final ProcessChequeStateModel processChequeStateModel;

  ProcessChequeStateLoading({required this.processChequeStateModel})
      : super(processChequeStateModel: processChequeStateModel);
}

class ProcessChequeStateLoaded extends ProcessChequeState {
  final ProcessChequeStateModel processChequeStateModel;

  ProcessChequeStateLoaded({required this.processChequeStateModel})
      : super(processChequeStateModel: processChequeStateModel);
}

class ProcessChequeStateFailed extends ProcessChequeState {
  final ProcessChequeStateModel processChequeStateModel;

  ProcessChequeStateFailed({required this.processChequeStateModel})
      : super(processChequeStateModel: processChequeStateModel);
}

// Select account state
class SelectAccountStateLoading extends ProcessChequeState {
  final ProcessChequeStateModel processChequeStateModel;

  SelectAccountStateLoading({required this.processChequeStateModel})
      : super(processChequeStateModel: processChequeStateModel);
}

class SelectAccountStateLoaded extends ProcessChequeState {
  final ProcessChequeStateModel processChequeStateModel;

  SelectAccountStateLoaded({required this.processChequeStateModel})
      : super(processChequeStateModel: processChequeStateModel);
}

class ExtractMicrCodeLoading extends ProcessChequeState {
  final ProcessChequeStateModel processChequeStateModel;

  ExtractMicrCodeLoading({required this.processChequeStateModel})
      : super(processChequeStateModel: processChequeStateModel);
}

class ExtractMicrCodeLoaded extends ProcessChequeState {
  final ProcessChequeStateModel processChequeStateModel;

  ExtractMicrCodeLoaded({required this.processChequeStateModel})
      : super(processChequeStateModel: processChequeStateModel);
}

class ExtractMicrCodeFailed extends ProcessChequeState {
  final ProcessChequeStateModel processChequeStateModel;

  ExtractMicrCodeFailed({required this.processChequeStateModel})
      : super(processChequeStateModel: processChequeStateModel);
}