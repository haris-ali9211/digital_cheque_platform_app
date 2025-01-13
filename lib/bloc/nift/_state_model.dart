import 'package:equatable/equatable.dart';

class NIFTStateModel extends Equatable {
  const NIFTStateModel({
    this.errorMessage,
  });

  final String? errorMessage;

  NIFTStateModel copyWith({
    String? errorMessage,
  }) {
    return NIFTStateModel(
      errorMessage: errorMessage ?? this.errorMessage,
    );
  }

  @override
  List<Object?> get props => [errorMessage];
}
