part of '_bloc.dart';

sealed class NIFTState extends Equatable {
  final NIFTStateModel niftStateModel;

  const NIFTState({required this.niftStateModel});

  @override
  List<Object> get props => [niftStateModel];
}

class NIFTInitial extends NIFTState {
  NIFTInitial() : super(niftStateModel: NIFTStateModel());
}

// NIFT Authentication
class NIFTAuthenticatedLoading extends NIFTState {
  final NIFTStateModel niftStateModel;

  NIFTAuthenticatedLoading({required this.niftStateModel})
      : super(niftStateModel: niftStateModel);
}


class NIFTAuthenticatedLoaded extends NIFTState {
  final NIFTStateModel niftStateModel;

  NIFTAuthenticatedLoaded({required this.niftStateModel})
      : super(niftStateModel: niftStateModel);
}

class NIFTAuthenticatedFailed extends NIFTState {
  final NIFTStateModel niftStateModel;

  NIFTAuthenticatedFailed({required this.niftStateModel})
      : super(niftStateModel: niftStateModel);
}

// Deposit Cheque
class NIFTDepositChequeLoading extends NIFTState {
  final NIFTStateModel niftStateModel;

  NIFTDepositChequeLoading({required this.niftStateModel})
      : super(niftStateModel: niftStateModel);
}

class NIFTDepositChequeLoaded extends NIFTState {
  final NIFTStateModel niftStateModel;

  NIFTDepositChequeLoaded({required this.niftStateModel})
      : super(niftStateModel: niftStateModel);
}

class NIFTDepositChequeFailed extends NIFTState {
  final NIFTStateModel niftStateModel;

  NIFTDepositChequeFailed({required this.niftStateModel})
      : super(niftStateModel: niftStateModel);
}
