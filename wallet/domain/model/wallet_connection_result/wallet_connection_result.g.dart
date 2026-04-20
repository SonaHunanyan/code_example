// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'wallet_connection_result.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

_$WalletConnectionResultImpl _$$WalletConnectionResultImplFromJson(
        Map<String, dynamic> json) =>
    _$WalletConnectionResultImpl(
      url: json['url'] as String?,
      expiresAt: (json['expires_at'] as num?)?.toInt(),
    );

Map<String, dynamic> _$$WalletConnectionResultImplToJson(
        _$WalletConnectionResultImpl instance) =>
    <String, dynamic>{
      'url': instance.url,
      'expires_at': instance.expiresAt,
    };
