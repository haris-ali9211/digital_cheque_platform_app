class Config {
  EnvironmentVariables? environmentVariables;

  Config({this.environmentVariables});

  factory Config.fromJson(Map<String, dynamic> json) {
    return Config(
      environmentVariables: json['environment_variables'] != null
          ? EnvironmentVariables.fromJson(json['environment_variables'])
          : null,
    );
  }

  Map<String, dynamic> toJson() {
    return {
      if (environmentVariables != null)
        'environment_variables': environmentVariables!.toJson(),
    };
  }
}

class EnvironmentVariables {
  String? imageCompression;

  EnvironmentVariables({this.imageCompression});

  factory EnvironmentVariables.fromJson(Map<String, dynamic> json) {
    return EnvironmentVariables(
      imageCompression: json['IMAGE_COMPRESSION'],
    );
  }

  Map<String, dynamic> toJson() {
    return {
      if (imageCompression != null) 'IMAGE_COMPRESSION': imageCompression,
    };
  }
}

