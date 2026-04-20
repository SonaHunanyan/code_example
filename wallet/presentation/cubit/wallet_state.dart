import 'package:famville_app/core/domain/entities/activity.dart';
import 'package:famville_app/core/domain/entities/meta.dart';
import 'package:famville_app/features/wallet/domain/model/wallet_account/wallet_account.dart';

class WalletState {
  const WalletState({
    required this.myCreatedInternalEvents,
    required this.meta,
    this.walletAccount,
  });

  final WalletAccount? walletAccount;
  final List<Activity> myCreatedInternalEvents;
  final Meta meta;
}

class WalletStateInitial extends WalletState {
  const WalletStateInitial()
      : super(walletAccount: const WalletAccount(), myCreatedInternalEvents: const [], meta: const Meta());
}

class WalletStateData extends WalletState {
  const WalletStateData({required super.walletAccount, required super.myCreatedInternalEvents, required super.meta});
}

class WalletStateLoading extends WalletState {
  const WalletStateLoading({required super.walletAccount, required super.myCreatedInternalEvents, required super.meta});
}

class WalletStateProcessing extends WalletState {
  const WalletStateProcessing(
      {required super.walletAccount, required super.myCreatedInternalEvents, required super.meta});
}
