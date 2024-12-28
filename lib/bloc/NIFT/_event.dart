part of '_bloc.dart';

sealed class NIFTEvent extends Equatable {
  const NIFTEvent();

  @override
  List<Object?> get props => [];
}

class NIFTAuthenticate extends NIFTEvent {
  final String client_id;
  final String client_secret;
  final String branch_code;
  final String cnic;

  const NIFTAuthenticate(
      this.client_id, this.client_secret, this.branch_code, this.cnic);

  @override
  List<Object?> get props => [client_id, client_secret, branch_code, cnic];
}
