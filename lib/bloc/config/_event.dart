part of '_bloc.dart';

sealed class ConfigEvent extends Equatable {
  const ConfigEvent();

  @override
  List<Object> get props => [];
}

class FetchConfigSetting extends ConfigEvent {
  @override
  List<Object> get props => [];
}

class GenerateToken extends ConfigEvent {
  final String client_id;
  final String client_secret;

  const GenerateToken({required this.client_id, required this.client_secret});

  @override
  List<Object> get props => [client_id, client_secret];
}
