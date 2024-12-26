import 'dart:io';

import 'package:bloc/bloc.dart';
import 'package:equatable/equatable.dart';
import 'package:uuid/uuid.dart';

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
    on<FetchConfigSetting>(_onFetchConfigSetting);
  }

  final ProcessChequeRepository _processChequeRepository;

  Future<void> _onFetchConfigSetting(
      FetchConfigSetting event, Emitter<ProcessChequeState> emit) async {
    try {
      emit(FetchConfigSettingStateLoading(
          processChequeStateModel: state.processChequeStateModel));
      final configSetting = await _processChequeRepository.getConfigSetting();
      emit(FetchConfigSettingStateLoaded(
          processChequeStateModel: state.processChequeStateModel
              .copyWith(configSetting: configSetting)));
    } catch (e) {
      print("Error fetching config setting: $e");
      emit(FetchConfigSettingStateFailed(
          processChequeStateModel: state.processChequeStateModel));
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

      final uuid = const Uuid();
      String uuidString = uuid.v4();
      String uniqueFileName = "$uuidString.${DateTime.now()}";
      var url = await Helper.uploadImageToFirebase(
          event.file!, uniqueFileName);

      print("url $url");
      final chequeData =
          await _processChequeRepository.processChequeWithGPT(url ?? "");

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
