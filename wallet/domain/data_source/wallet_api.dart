import 'package:famville_app/features/wallet/domain/model/wallet_account/wallet_account.dart';
import 'package:famville_app/features/wallet/domain/model/wallet_connection_result/wallet_connection_result.dart';

abstract interface class IWalletApi {
  Future<WalletAccount> getWalletAccount();
  Future<WalletConnectionResult> connect();
}
