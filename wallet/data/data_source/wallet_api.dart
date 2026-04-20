import 'package:famville_app/common/consts/api_constants.dart';
import 'package:famville_app/common/consts/app_consts.dart';
import 'package:famville_app/features/wallet/domain/data_source/wallet_api.dart';
import 'package:famville_app/features/wallet/domain/model/wallet_account/wallet_account.dart';
import 'package:famville_app/features/wallet/domain/model/wallet_connection_result/wallet_connection_result.dart';
import 'package:famville_app/services/api_service.dart';

class WalletApi implements IWalletApi {
  const WalletApi({required RestClient restClient}) : _restClient = restClient;
  final RestClient _restClient;

  @override
  Future<WalletAccount> getWalletAccount() async {
    final response = await _restClient.dio().get(ApiConstants.walletAccount);
    return WalletAccount.fromJson(response.data['data']);
  }

  @override
  Future<WalletConnectionResult> connect() async {
    final response = await _restClient.dio().post(
      ApiConstants.walletConnect,
      data: {
        'returnUrl': AppConst.walletDeepLinkUrl,
      },
    );
    return WalletConnectionResult.fromJson(response.data['data']);
  }
}
