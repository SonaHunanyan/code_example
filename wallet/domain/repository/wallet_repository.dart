import 'package:famville_app/core/domain/entities/activity.dart';
import 'package:famville_app/core/domain/entities/api_list_result.dart';
import 'package:famville_app/events/domain/event_model.dart';
import 'package:famville_app/features/wallet/domain/model/wallet_account/wallet_account.dart';
import 'package:famville_app/features/wallet/domain/model/wallet_connection_result/wallet_connection_result.dart';
import 'package:famville_app/features/wallet/domain/model/wallet_result/wallet_result.dart';

abstract interface class IWalletRepository {
  Future<WalletResult<WalletAccount>> getWalletAccount();
  Future<WalletResult<WalletConnectionResult>> connect();
  Future<WalletResult<ApiListResult<Activity>>> getMyCreatedInternalEvents({
    required EventsPagination pagination,
  });
}
