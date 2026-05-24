import 'package:equatable/equatable.dart';
import 'package:mezanya/features/wallets/domain/entities/wallet_entity.dart';
import 'package:mezanya/features/wallets/domain/entities/wallet_transfer_entity.dart';

abstract class WalletState extends Equatable {
  const WalletState();

  @override
  List<Object?> get props => [];
}

class WalletInitial extends WalletState {
  const WalletInitial();
}

class WalletLoading extends WalletState {
  const WalletLoading();
}

class WalletLoaded extends WalletState {
  const WalletLoaded({
    required this.wallets,
    required this.transfers,
  });

  final List<WalletEntity> wallets;
  final List<WalletTransferEntity> transfers;

  @override
  List<Object?> get props => [wallets, transfers];
}

class WalletError extends WalletState {
  const WalletError(this.message);

  final String message;

  @override
  List<Object?> get props => [message];
}
