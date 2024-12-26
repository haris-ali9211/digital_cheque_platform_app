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

// Fetch Config Setting
class FetchConfigSettingStateLoading extends ProcessChequeState {
  final ProcessChequeStateModel processChequeStateModel;

  FetchConfigSettingStateLoading({required this.processChequeStateModel})
      : super(processChequeStateModel: processChequeStateModel);
}

class FetchConfigSettingStateLoaded extends ProcessChequeState {
  final ProcessChequeStateModel processChequeStateModel;

  FetchConfigSettingStateLoaded({required this.processChequeStateModel})
      : super(processChequeStateModel: processChequeStateModel);
}

class FetchConfigSettingStateFailed extends ProcessChequeState {
  final ProcessChequeStateModel processChequeStateModel;

  FetchConfigSettingStateFailed({required this.processChequeStateModel})
      : super(processChequeStateModel: processChequeStateModel);
}