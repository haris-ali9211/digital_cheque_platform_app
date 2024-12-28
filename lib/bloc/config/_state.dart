part of '_bloc.dart';

sealed class ConfigState extends Equatable {
  final ConfigStateModel configStateModel;

  const ConfigState({required this.configStateModel});

  @override
  List<Object> get props => [configStateModel];
}

// initial state
class ConfigInitial extends ConfigState {
  ConfigInitial() : super(configStateModel: ConfigStateModel());
}

// Fetch Config Setting
class FetchConfigSettingStateLoading extends ConfigState {
  final ConfigStateModel configStateModel;

  FetchConfigSettingStateLoading({required this.configStateModel})
      : super(configStateModel: configStateModel);
}

class FetchConfigSettingStateLoaded extends ConfigState {
  final ConfigStateModel configStateModel;

  FetchConfigSettingStateLoaded({required this.configStateModel})
      : super(configStateModel: configStateModel);
}

class FetchConfigSettingStateFailed extends ConfigState {
  final ConfigStateModel configStateModel;

  FetchConfigSettingStateFailed({required this.configStateModel})
      : super(configStateModel: configStateModel);
}

// Generate Token
class GenerateTokenStateLoading extends ConfigState {
  final ConfigStateModel configStateModel;

  GenerateTokenStateLoading({required this.configStateModel})
      : super(configStateModel: configStateModel);
}

class GenerateTokenStateLoaded extends ConfigState {
  final ConfigStateModel configStateModel;

  GenerateTokenStateLoaded({required this.configStateModel})
      : super(configStateModel: configStateModel);
}

class GenerateTokenStateFailed extends ConfigState {
  final ConfigStateModel configStateModel;

  GenerateTokenStateFailed({required this.configStateModel})
      : super(configStateModel: configStateModel);
}
