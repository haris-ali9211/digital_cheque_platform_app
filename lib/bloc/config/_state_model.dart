import 'package:equatable/equatable.dart';

import '../../model/config.dart';

class ConfigStateModel extends Equatable {
  const ConfigStateModel({this.errorMessage, this.configSetting});

  final String? errorMessage;
  final Config? configSetting;

  ConfigStateModel copyWith({
    String? errorMessage,
    Config? configSetting
  }) {
    return ConfigStateModel(
      errorMessage: errorMessage ?? this.errorMessage,
      configSetting: configSetting ?? this.configSetting
    );
  }

  @override
  List<Object?> get props => [errorMessage, configSetting];
}
