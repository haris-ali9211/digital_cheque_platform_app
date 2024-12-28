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
    // on<NIFTAuthenticate>(_onNIFTAuthenticate);
  }

  final NIFTRepository _niftRepository;
}
