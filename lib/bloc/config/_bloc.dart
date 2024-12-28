import 'package:bloc/bloc.dart';
import 'package:equatable/equatable.dart';

import '../../repository/config.dart';
import '_state_model.dart';

part '_event.dart';

part '_state.dart';

class ConfigBloc extends Bloc<ConfigEvent, ConfigState> {
  ConfigBloc({
    required ConfigRepository configRepository,
  })  : _configRepository = configRepository,
        super(ConfigInitial()) {
    on<FetchConfigSetting>(_onFetchConfigSetting);
    on<GenerateToken>(_onGenerateToken);
  }

  final ConfigRepository _configRepository;

  Future<void> _onGenerateToken(
      GenerateToken event, Emitter<ConfigState> emit) async {
    try {
      emit(GenerateTokenStateLoading(configStateModel: state.configStateModel));

      final token = await _configRepository.generateToken(
          client_id: event.client_id, client_secret: event.client_secret);

      emit(GenerateTokenStateLoaded(configStateModel: state.configStateModel));

    } catch (e) {
      print("Error generating token: $e");
      emit(GenerateTokenStateFailed(configStateModel: state.configStateModel));
    }
  }

  Future<void> _onFetchConfigSetting(
      FetchConfigSetting event, Emitter<ConfigState> emit) async {
    try {
      emit(FetchConfigSettingStateLoading(
          configStateModel: state.configStateModel));
      final configSetting = await _configRepository.getConfigSetting();
      emit(FetchConfigSettingStateLoaded(
          configStateModel:
              state.configStateModel.copyWith(configSetting: configSetting)));
    } catch (e) {
      print("Error fetching config setting: $e");
      emit(FetchConfigSettingStateFailed(
          configStateModel: state.configStateModel));
    }
  }
}
