import 'package:freezed_annotation/freezed_annotation.dart';
part 'wallet_connection_result.freezed.dart';
part 'wallet_connection_result.g.dart';

@freezed
class WalletConnectionResult with _$WalletConnectionResult {
  const factory WalletConnectionResult({
    String? url,
    @JsonKey(name: 'expires_at') int? expiresAt,
  }) = _WalletConnectionResult;

  factory WalletConnectionResult.fromJson(Map<String, dynamic> json) => _$WalletConnectionResultFromJson(json);
}
