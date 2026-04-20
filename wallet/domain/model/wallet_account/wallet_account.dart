import 'package:freezed_annotation/freezed_annotation.dart';

part 'wallet_account.freezed.dart';
part 'wallet_account.g.dart';

@freezed
class WalletAccount with _$WalletAccount {
  const factory WalletAccount({
    String? uuid,
    @JsonKey(name: 'user_uuid') String? userUuid,
    @JsonKey(name: 'stripe_account_id') String? stripeAccountId,
    @JsonKey(name: 'charges_enabled') bool? chargesEnabled,
    @JsonKey(name: 'payouts_enabled') bool? payoutsEnabled,
    @JsonKey(name: 'details_submitted') bool? detailsSubmitted,
    String? country,
    String? currency,
    @JsonKey(name: 'created_at') DateTime? createdAt,
    @JsonKey(name: 'updated_at') DateTime? updatedAt,
    WalletAccountBalance? balance,
    @JsonKey(name: 'can_accept_payments') bool? canAcceptPayments,
  }) = _WalletAccount;
  factory WalletAccount.fromJson(Map<String, dynamic> json) => _$WalletAccountFromJson(json);
}

@freezed
class WalletAccountBalance with _$WalletAccountBalance {
  const factory WalletAccountBalance({
    double? available,
    double? pending,
    String? currency,
  }) = _WalletAccountBalance;
  factory WalletAccountBalance.fromJson(Map<String, dynamic> json) => _$WalletAccountBalanceFromJson(json);
}
