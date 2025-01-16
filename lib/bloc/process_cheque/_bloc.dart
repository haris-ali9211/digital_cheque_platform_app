import 'dart:io';

import 'package:bloc/bloc.dart';
import 'package:equatable/equatable.dart';

import '../../model/chequeData.dart';
import '../../repository/processCheque.dart';
import '../../utils/helper.dart';
import '_state_model.dart';

part '_event.dart';
part '_state.dart';

class ProcessChequeBloc extends Bloc<ProcessChequeEvent, ProcessChequeState> {
  ProcessChequeBloc({
    required ProcessChequeRepository processChequeRepository,
  })  : _processChequeRepository = processChequeRepository,
        super(ProcessChequeInitial()) {
    on<ProcessCheque>(_onProcessCheque);
    on<SelectAccount>(_onSelectAccount);
    on<ExtractedMicrCode>(_onExtractedMicrCode);
  }

  final ProcessChequeRepository _processChequeRepository;

  Future<void> _onExtractedMicrCode(
      ExtractedMicrCode event, Emitter<ProcessChequeState> emit) async {
    try {
      emit(ExtractMicrCodeLoading(
          processChequeStateModel: state.processChequeStateModel.copyWith(
              micrCodeProcessingStatus: ExtractMicrCodeStatus.loading)));

      final micrCode = await _processChequeRepository
          .processChequeAndExtractMicrCode(event.imageUrl ?? "");

      emit(ExtractMicrCodeLoaded(
          processChequeStateModel: state.processChequeStateModel.copyWith(
              extractedMicrCode: micrCode,
              micrCodeProcessingStatus: ExtractMicrCodeStatus.loaded)));
    } catch (e) {
      print("error extracting mixcr code: $e");
      emit(ExtractMicrCodeFailed(
          processChequeStateModel: state.processChequeStateModel.copyWith(
              errorMessage: e.toString(),
              micrCodeProcessingStatus: ExtractMicrCodeStatus.failed)));
    }
  }

  Future<void> _onSelectAccount(
      SelectAccount event, Emitter<ProcessChequeState> emit) async {
    emit(ProcessChequeStateLoaded(
        processChequeStateModel: state.processChequeStateModel
            .copyWith(selectedAccount: event.accountIndex)));
  }

  Future<void> _onProcessCheque(
      ProcessCheque event, Emitter<ProcessChequeState> emit) async {
    try {

      emit(ProcessChequeStateLoading(
          processChequeStateModel: state.processChequeStateModel));

      final uuidString = Helper.generateUniqueId();

      String uniqueFileName = "$uuidString.${DateTime.now()}";
      var url = await Helper.uploadImageToFirebase(
          event.file!, uniqueFileName);

      final chequeData =
          await _processChequeRepository.processChequeWithGPT(url ?? "");

      add(ExtractedMicrCode(url ?? ""));

      emit(ProcessChequeStateLoaded(
          processChequeStateModel:
              state.processChequeStateModel.copyWith(chequeDetailsParseWithGPT: chequeData)));
      
    } catch (e) {
      print("Error processing cheque: $e");
      emit(ProcessChequeStateFailed(
          processChequeStateModel: state.processChequeStateModel.copyWith(
        errorMessage: e.toString(),
      )));
    }
  }
}
