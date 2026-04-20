// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'wallet_account.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

_$WalletAccountImpl _$$WalletAccountImplFromJson(Map<String, dynamic> json) =>
    _$WalletAccountImpl(
      uuid: json['uuid'] as String?,
      userUuid: json['user_uuid'] as String?,
      stripeAccountId: json['stripe_account_id'] as String?,
      chargesEnabled: json['charges_enabled'] as bool?,
      payoutsEnabled: json['payouts_enabled'] as bool?,
      detailsSubmitted: json['details_submitted'] as bool?,
      country: json['country'] as String?,
      currency: json['currency'] as String?,
      createdAt: json['created_at'] == null
          ? null
          : DateTime.parse(json['created_at'] as String),
      updatedAt: json['updated_at'] == null
          ? null
          : DateTime.parse(json['updated_at'] as String),
      balance: json['balance'] == null
          ? null
          : WalletAccountBalance.fromJson(
              json['balance'] as Map<String, dynamic>),
      canAcceptPayments: json['can_accept_payments'] as bool?,
    );

Map<String, dynamic> _$$WalletAccountImplToJson(_$WalletAccountImpl instance) =>
    <String, dynamic>{
      'uuid': instance.uuid,
      'user_uuid': instance.userUuid,
      'stripe_account_id': instance.stripeAccountId,
      'charges_enabled': instance.chargesEnabled,
      'payouts_enabled': instance.payoutsEnabled,
      'details_submitted': instance.detailsSubmitted,
      'country': instance.country,
      'currency': instance.currency,
      'created_at': instance.createdAt?.toIso8601String(),
      'updated_at': instance.updatedAt?.toIso8601String(),
      'balance': instance.balance,
      'can_accept_payments': instance.canAcceptPayments,
    };

_$WalletAccountBalanceImpl _$$WalletAccountBalanceImplFromJson(
        Map<String, dynamic> json) =>
    _$WalletAccountBalanceImpl(
      available: (json['available'] as num?)?.toDouble(),
      pending: (json['pending'] as num?)?.toDouble(),
      currency: json['currency'] as String?,
    );

Map<String, dynamic> _$$WalletAccountBalanceImplToJson(
        _$WalletAccountBalanceImpl instance) =>
    <String, dynamic>{
      'available': instance.available,
      'pending': instance.pending,
      'currency': instance.currency,
    };
