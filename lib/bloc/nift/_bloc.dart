import 'package:bloc/bloc.dart';
import 'package:equatable/equatable.dart';

import '../../repository/NIFT.dart';
import '_state_model.dart';

part '_event.dart';
part '_state.dart';

class NIFTBloc extends Bloc<NIFTEvent, NIFTState> {
  NIFTBloc({
    required NIFTRepository niftRepository,
  })  : _niftRepository = niftRepository,
        super(NIFTInitial()) {
    on<NIFTAuthenticate>(_onNIFTAuthenticate);
    on<DepositCheque>(_onDepositCheque);
  }

  final NIFTRepository _niftRepository;

  Future<void> _onNIFTAuthenticate(
      NIFTAuthenticate event, Emitter<NIFTState> emit) async {
    try {
      emit(NIFTAuthenticatedLoading(niftStateModel: state.niftStateModel));

      await _niftRepository.NIFTAuthenticate(
          client_id: event.client_id ?? "",
          client_secret: event.client_secret ?? "",
          branch_code: event.branch_code ?? "",
          cnic: event.cnic ?? "");

      emit(NIFTAuthenticatedLoaded(niftStateModel: state.niftStateModel));
    } catch (e) {
      print("Error authenticating NIFT: $e");
      emit(NIFTAuthenticatedFailed(niftStateModel: state.niftStateModel));
    }
  }

  Future<void> _onDepositCheque(
      DepositCheque event, Emitter<NIFTState> emit) async {
    try {
      emit(NIFTDepositChequeLoading(niftStateModel: state.niftStateModel));

      await _niftRepository.NIFTDepositCheque(
          beneficiaryCnic: event.beneficiaryCnic,
          beneficiaryNickName: event.beneficiaryNickName,
          amount: event.amount,
          payeeName: event.payeeName,
          chequeDate: event.chequeDate,
          micrIssuerBank: event.micrIssuerBank,
          micrIssuerBranch: event.micrIssuerBranch,
          micrIssuerAccountNumber: event.micrIssuerAccountNumber,
          micrChequeNumber: event.micrChequeNumber,
          ocrIssuerAccountTitle: event.ocrIssuerAccountTitle,
          ocrIssuerAccountNumber: event.ocrIssuerAccountNumber,
          ocrChequeNumber: event.ocrChequeNumber,
          icrChequeDate: event.icrChequeDate,
          icrAmount: event.icrAmount,
          icrPayeeTitle: event.icrPayeeTitle,
          icrAmountWords: event.icrAmountWords,
          micr: event.micr,
          mfa: event.mfa,
          chequeFrontImg: event.chequeFrontImg,
          chequeBackImg: event.chequeBackImg);

      emit(NIFTDepositChequeLoaded(niftStateModel: state.niftStateModel));
    } catch (e) {
      print("Error depositing cheque: $e");
      emit(NIFTDepositChequeFailed(niftStateModel: state.niftStateModel));
    }
  }

}
