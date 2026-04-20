import 'package:famville_app/core/data/activities_api.dart';
import 'package:famville_app/core/domain/entities/activity.dart';
import 'package:famville_app/core/domain/entities/api_list_result.dart';
import 'package:famville_app/events/domain/event_model.dart';
import 'package:famville_app/features/wallet/domain/data_source/wallet_api.dart';
import 'package:famville_app/features/wallet/domain/model/wallet_account/wallet_account.dart';
import 'package:famville_app/features/wallet/domain/model/wallet_connection_result/wallet_connection_result.dart';
import 'package:famville_app/features/wallet/domain/model/wallet_result/wallet_result.dart';
import 'package:famville_app/features/wallet/domain/repository/wallet_repository.dart';

class WalletRepository implements IWalletRepository {
  const WalletRepository({required IWalletApi walletApi, required ActivitiesApi activitiesApi})
      : _walletApi = walletApi,
        _activitiesApi = activitiesApi;
  final IWalletApi _walletApi;
  final ActivitiesApi _activitiesApi;

  @override
  Future<WalletResult<WalletAccount>> getWalletAccount() async {
    try {
      final response = await _walletApi.getWalletAccount();
      return WalletResultSuccess(data: response);
    } catch (e) {
      return WalletResultError(message: e.toString());
    }
  }

  @override
  Future<WalletResult<WalletConnectionResult>> connect() async {
    try {
      final response = await _walletApi.connect();
      return WalletResultSuccess(data: response);
    } catch (e) {
      return WalletResultError(message: e.toString());
    }
  }

  @override
  Future<WalletResult<ApiListResult<Activity>>> getMyCreatedInternalEvents(
      {required EventsPagination pagination}) async {
    try {
      final response = await _activitiesApi.fetchMyCreatedInternalEvents(pagination: pagination);
      return WalletResultSuccess(data: response);
    } catch (e) {
      return WalletResultError(message: e.toString());
    }
  }
}
