// coverage:ignore-file
// GENERATED CODE - DO NOT MODIFY BY HAND
// ignore_for_file: type=lint
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'wallet_account.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

T _$identity<T>(T value) => value;

final _privateConstructorUsedError = UnsupportedError(
    'It seems like you constructed your class using `MyClass._()`. This constructor is only meant to be used by freezed and you are not supposed to need it nor use it.\nPlease check the documentation here for more information: https://github.com/rrousselGit/freezed#adding-getters-and-methods-to-our-models');

WalletAccount _$WalletAccountFromJson(Map<String, dynamic> json) {
  return _WalletAccount.fromJson(json);
}

/// @nodoc
mixin _$WalletAccount {
  String? get uuid => throw _privateConstructorUsedError;
  @JsonKey(name: 'user_uuid')
  String? get userUuid => throw _privateConstructorUsedError;
  @JsonKey(name: 'stripe_account_id')
  String? get stripeAccountId => throw _privateConstructorUsedError;
  @JsonKey(name: 'charges_enabled')
  bool? get chargesEnabled => throw _privateConstructorUsedError;
  @JsonKey(name: 'payouts_enabled')
  bool? get payoutsEnabled => throw _privateConstructorUsedError;
  @JsonKey(name: 'details_submitted')
  bool? get detailsSubmitted => throw _privateConstructorUsedError;
  String? get country => throw _privateConstructorUsedError;
  String? get currency => throw _privateConstructorUsedError;
  @JsonKey(name: 'created_at')
  DateTime? get createdAt => throw _privateConstructorUsedError;
  @JsonKey(name: 'updated_at')
  DateTime? get updatedAt => throw _privateConstructorUsedError;
  WalletAccountBalance? get balance => throw _privateConstructorUsedError;
  @JsonKey(name: 'can_accept_payments')
  bool? get canAcceptPayments => throw _privateConstructorUsedError;

  /// Serializes this WalletAccount to a JSON map.
  Map<String, dynamic> toJson() => throw _privateConstructorUsedError;

  /// Create a copy of WalletAccount
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  $WalletAccountCopyWith<WalletAccount> get copyWith =>
      throw _privateConstructorUsedError;
}

/// @nodoc
abstract class $WalletAccountCopyWith<$Res> {
  factory $WalletAccountCopyWith(
          WalletAccount value, $Res Function(WalletAccount) then) =
      _$WalletAccountCopyWithImpl<$Res, WalletAccount>;
  @useResult
  $Res call(
      {String? uuid,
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
      @JsonKey(name: 'can_accept_payments') bool? canAcceptPayments});

  $WalletAccountBalanceCopyWith<$Res>? get balance;
}

/// @nodoc
class _$WalletAccountCopyWithImpl<$Res, $Val extends WalletAccount>
    implements $WalletAccountCopyWith<$Res> {
  _$WalletAccountCopyWithImpl(this._value, this._then);

  // ignore: unused_field
  final $Val _value;
  // ignore: unused_field
  final $Res Function($Val) _then;

  /// Create a copy of WalletAccount
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? uuid = freezed,
    Object? userUuid = freezed,
    Object? stripeAccountId = freezed,
    Object? chargesEnabled = freezed,
    Object? payoutsEnabled = freezed,
    Object? detailsSubmitted = freezed,
    Object? country = freezed,
    Object? currency = freezed,
    Object? createdAt = freezed,
    Object? updatedAt = freezed,
    Object? balance = freezed,
    Object? canAcceptPayments = freezed,
  }) {
    return _then(_value.copyWith(
      uuid: freezed == uuid
          ? _value.uuid
          : uuid // ignore: cast_nullable_to_non_nullable
              as String?,
      userUuid: freezed == userUuid
          ? _value.userUuid
          : userUuid // ignore: cast_nullable_to_non_nullable
              as String?,
      stripeAccountId: freezed == stripeAccountId
          ? _value.stripeAccountId
          : stripeAccountId // ignore: cast_nullable_to_non_nullable
              as String?,
      chargesEnabled: freezed == chargesEnabled
          ? _value.chargesEnabled
          : chargesEnabled // ignore: cast_nullable_to_non_nullable
              as bool?,
      payoutsEnabled: freezed == payoutsEnabled
          ? _value.payoutsEnabled
          : payoutsEnabled // ignore: cast_nullable_to_non_nullable
              as bool?,
      detailsSubmitted: freezed == detailsSubmitted
          ? _value.detailsSubmitted
          : detailsSubmitted // ignore: cast_nullable_to_non_nullable
              as bool?,
      country: freezed == country
          ? _value.country
          : country // ignore: cast_nullable_to_non_nullable
              as String?,
      currency: freezed == currency
          ? _value.currency
          : currency // ignore: cast_nullable_to_non_nullable
              as String?,
      createdAt: freezed == createdAt
          ? _value.createdAt
          : createdAt // ignore: cast_nullable_to_non_nullable
              as DateTime?,
      updatedAt: freezed == updatedAt
          ? _value.updatedAt
          : updatedAt // ignore: cast_nullable_to_non_nullable
              as DateTime?,
      balance: freezed == balance
          ? _value.balance
          : balance // ignore: cast_nullable_to_non_nullable
              as WalletAccountBalance?,
      canAcceptPayments: freezed == canAcceptPayments
          ? _value.canAcceptPayments
          : canAcceptPayments // ignore: cast_nullable_to_non_nullable
              as bool?,
    ) as $Val);
  }

  /// Create a copy of WalletAccount
  /// with the given fields replaced by the non-null parameter values.
  @override
  @pragma('vm:prefer-inline')
  $WalletAccountBalanceCopyWith<$Res>? get balance {
    if (_value.balance == null) {
      return null;
    }

    return $WalletAccountBalanceCopyWith<$Res>(_value.balance!, (value) {
      return _then(_value.copyWith(balance: value) as $Val);
    });
  }
}

/// @nodoc
abstract class _$$WalletAccountImplCopyWith<$Res>
    implements $WalletAccountCopyWith<$Res> {
  factory _$$WalletAccountImplCopyWith(
          _$WalletAccountImpl value, $Res Function(_$WalletAccountImpl) then) =
      __$$WalletAccountImplCopyWithImpl<$Res>;
  @override
  @useResult
  $Res call(
      {String? uuid,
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
      @JsonKey(name: 'can_accept_payments') bool? canAcceptPayments});

  @override
  $WalletAccountBalanceCopyWith<$Res>? get balance;
}

/// @nodoc
class __$$WalletAccountImplCopyWithImpl<$Res>
    extends _$WalletAccountCopyWithImpl<$Res, _$WalletAccountImpl>
    implements _$$WalletAccountImplCopyWith<$Res> {
  __$$WalletAccountImplCopyWithImpl(
      _$WalletAccountImpl _value, $Res Function(_$WalletAccountImpl) _then)
      : super(_value, _then);

  /// Create a copy of WalletAccount
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? uuid = freezed,
    Object? userUuid = freezed,
    Object? stripeAccountId = freezed,
    Object? chargesEnabled = freezed,
    Object? payoutsEnabled = freezed,
    Object? detailsSubmitted = freezed,
    Object? country = freezed,
    Object? currency = freezed,
    Object? createdAt = freezed,
    Object? updatedAt = freezed,
    Object? balance = freezed,
    Object? canAcceptPayments = freezed,
  }) {
    return _then(_$WalletAccountImpl(
      uuid: freezed == uuid
          ? _value.uuid
          : uuid // ignore: cast_nullable_to_non_nullable
              as String?,
      userUuid: freezed == userUuid
          ? _value.userUuid
          : userUuid // ignore: cast_nullable_to_non_nullable
              as String?,
      stripeAccountId: freezed == stripeAccountId
          ? _value.stripeAccountId
          : stripeAccountId // ignore: cast_nullable_to_non_nullable
              as String?,
      chargesEnabled: freezed == chargesEnabled
          ? _value.chargesEnabled
          : chargesEnabled // ignore: cast_nullable_to_non_nullable
              as bool?,
      payoutsEnabled: freezed == payoutsEnabled
          ? _value.payoutsEnabled
          : payoutsEnabled // ignore: cast_nullable_to_non_nullable
              as bool?,
      detailsSubmitted: freezed == detailsSubmitted
          ? _value.detailsSubmitted
          : detailsSubmitted // ignore: cast_nullable_to_non_nullable
              as bool?,
      country: freezed == country
          ? _value.country
          : country // ignore: cast_nullable_to_non_nullable
              as String?,
      currency: freezed == currency
          ? _value.currency
          : currency // ignore: cast_nullable_to_non_nullable
              as String?,
      createdAt: freezed == createdAt
          ? _value.createdAt
          : createdAt // ignore: cast_nullable_to_non_nullable
              as DateTime?,
      updatedAt: freezed == updatedAt
          ? _value.updatedAt
          : updatedAt // ignore: cast_nullable_to_non_nullable
              as DateTime?,
      balance: freezed == balance
          ? _value.balance
          : balance // ignore: cast_nullable_to_non_nullable
              as WalletAccountBalance?,
      canAcceptPayments: freezed == canAcceptPayments
          ? _value.canAcceptPayments
          : canAcceptPayments // ignore: cast_nullable_to_non_nullable
              as bool?,
    ));
  }
}

/// @nodoc
@JsonSerializable()
class _$WalletAccountImpl implements _WalletAccount {
  const _$WalletAccountImpl(
      {this.uuid,
      @JsonKey(name: 'user_uuid') this.userUuid,
      @JsonKey(name: 'stripe_account_id') this.stripeAccountId,
      @JsonKey(name: 'charges_enabled') this.chargesEnabled,
      @JsonKey(name: 'payouts_enabled') this.payoutsEnabled,
      @JsonKey(name: 'details_submitted') this.detailsSubmitted,
      this.country,
      this.currency,
      @JsonKey(name: 'created_at') this.createdAt,
      @JsonKey(name: 'updated_at') this.updatedAt,
      this.balance,
      @JsonKey(name: 'can_accept_payments') this.canAcceptPayments});

  factory _$WalletAccountImpl.fromJson(Map<String, dynamic> json) =>
      _$$WalletAccountImplFromJson(json);

  @override
  final String? uuid;
  @override
  @JsonKey(name: 'user_uuid')
  final String? userUuid;
  @override
  @JsonKey(name: 'stripe_account_id')
  final String? stripeAccountId;
  @override
  @JsonKey(name: 'charges_enabled')
  final bool? chargesEnabled;
  @override
  @JsonKey(name: 'payouts_enabled')
  final bool? payoutsEnabled;
  @override
  @JsonKey(name: 'details_submitted')
  final bool? detailsSubmitted;
  @override
  final String? country;
  @override
  final String? currency;
  @override
  @JsonKey(name: 'created_at')
  final DateTime? createdAt;
  @override
  @JsonKey(name: 'updated_at')
  final DateTime? updatedAt;
  @override
  final WalletAccountBalance? balance;
  @override
  @JsonKey(name: 'can_accept_payments')
  final bool? canAcceptPayments;

  @override
  String toString() {
    return 'WalletAccount(uuid: $uuid, userUuid: $userUuid, stripeAccountId: $stripeAccountId, chargesEnabled: $chargesEnabled, payoutsEnabled: $payoutsEnabled, detailsSubmitted: $detailsSubmitted, country: $country, currency: $currency, createdAt: $createdAt, updatedAt: $updatedAt, balance: $balance, canAcceptPayments: $canAcceptPayments)';
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _$WalletAccountImpl &&
            (identical(other.uuid, uuid) || other.uuid == uuid) &&
            (identical(other.userUuid, userUuid) ||
                other.userUuid == userUuid) &&
            (identical(other.stripeAccountId, stripeAccountId) ||
                other.stripeAccountId == stripeAccountId) &&
            (identical(other.chargesEnabled, chargesEnabled) ||
                other.chargesEnabled == chargesEnabled) &&
            (identical(other.payoutsEnabled, payoutsEnabled) ||
                other.payoutsEnabled == payoutsEnabled) &&
            (identical(other.detailsSubmitted, detailsSubmitted) ||
                other.detailsSubmitted == detailsSubmitted) &&
            (identical(other.country, country) || other.country == country) &&
            (identical(other.currency, currency) ||
                other.currency == currency) &&
            (identical(other.createdAt, createdAt) ||
                other.createdAt == createdAt) &&
            (identical(other.updatedAt, updatedAt) ||
                other.updatedAt == updatedAt) &&
            (identical(other.balance, balance) || other.balance == balance) &&
            (identical(other.canAcceptPayments, canAcceptPayments) ||
                other.canAcceptPayments == canAcceptPayments));
  }

  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  int get hashCode => Object.hash(
      runtimeType,
      uuid,
      userUuid,
      stripeAccountId,
      chargesEnabled,
      payoutsEnabled,
      detailsSubmitted,
      country,
      currency,
      createdAt,
      updatedAt,
      balance,
      canAcceptPayments);

  /// Create a copy of WalletAccount
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  @pragma('vm:prefer-inline')
  _$$WalletAccountImplCopyWith<_$WalletAccountImpl> get copyWith =>
      __$$WalletAccountImplCopyWithImpl<_$WalletAccountImpl>(this, _$identity);

  @override
  Map<String, dynamic> toJson() {
    return _$$WalletAccountImplToJson(
      this,
    );
  }
}

abstract class _WalletAccount implements WalletAccount {
  const factory _WalletAccount(
      {final String? uuid,
      @JsonKey(name: 'user_uuid') final String? userUuid,
      @JsonKey(name: 'stripe_account_id') final String? stripeAccountId,
      @JsonKey(name: 'charges_enabled') final bool? chargesEnabled,
      @JsonKey(name: 'payouts_enabled') final bool? payoutsEnabled,
      @JsonKey(name: 'details_submitted') final bool? detailsSubmitted,
      final String? country,
      final String? currency,
      @JsonKey(name: 'created_at') final DateTime? createdAt,
      @JsonKey(name: 'updated_at') final DateTime? updatedAt,
      final WalletAccountBalance? balance,
      @JsonKey(name: 'can_accept_payments')
      final bool? canAcceptPayments}) = _$WalletAccountImpl;

  factory _WalletAccount.fromJson(Map<String, dynamic> json) =
      _$WalletAccountImpl.fromJson;

  @override
  String? get uuid;
  @override
  @JsonKey(name: 'user_uuid')
  String? get userUuid;
  @override
  @JsonKey(name: 'stripe_account_id')
  String? get stripeAccountId;
  @override
  @JsonKey(name: 'charges_enabled')
  bool? get chargesEnabled;
  @override
  @JsonKey(name: 'payouts_enabled')
  bool? get payoutsEnabled;
  @override
  @JsonKey(name: 'details_submitted')
  bool? get detailsSubmitted;
  @override
  String? get country;
  @override
  String? get currency;
  @override
  @JsonKey(name: 'created_at')
  DateTime? get createdAt;
  @override
  @JsonKey(name: 'updated_at')
  DateTime? get updatedAt;
  @override
  WalletAccountBalance? get balance;
  @override
  @JsonKey(name: 'can_accept_payments')
  bool? get canAcceptPayments;

  /// Create a copy of WalletAccount
  /// with the given fields replaced by the non-null parameter values.
  @override
  @JsonKey(includeFromJson: false, includeToJson: false)
  _$$WalletAccountImplCopyWith<_$WalletAccountImpl> get copyWith =>
      throw _privateConstructorUsedError;
}

WalletAccountBalance _$WalletAccountBalanceFromJson(Map<String, dynamic> json) {
  return _WalletAccountBalance.fromJson(json);
}

/// @nodoc
mixin _$WalletAccountBalance {
  double? get available => throw _privateConstructorUsedError;
  double? get pending => throw _privateConstructorUsedError;
  String? get currency => throw _privateConstructorUsedError;

  /// Serializes this WalletAccountBalance to a JSON map.
  Map<String, dynamic> toJson() => throw _privateConstructorUsedError;

  /// Create a copy of WalletAccountBalance
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  $WalletAccountBalanceCopyWith<WalletAccountBalance> get copyWith =>
      throw _privateConstructorUsedError;
}

/// @nodoc
abstract class $WalletAccountBalanceCopyWith<$Res> {
  factory $WalletAccountBalanceCopyWith(WalletAccountBalance value,
          $Res Function(WalletAccountBalance) then) =
      _$WalletAccountBalanceCopyWithImpl<$Res, WalletAccountBalance>;
  @useResult
  $Res call({double? available, double? pending, String? currency});
}

/// @nodoc
class _$WalletAccountBalanceCopyWithImpl<$Res,
        $Val extends WalletAccountBalance>
    implements $WalletAccountBalanceCopyWith<$Res> {
  _$WalletAccountBalanceCopyWithImpl(this._value, this._then);

  // ignore: unused_field
  final $Val _value;
  // ignore: unused_field
  final $Res Function($Val) _then;

  /// Create a copy of WalletAccountBalance
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? available = freezed,
    Object? pending = freezed,
    Object? currency = freezed,
  }) {
    return _then(_value.copyWith(
      available: freezed == available
          ? _value.available
          : available // ignore: cast_nullable_to_non_nullable
              as double?,
      pending: freezed == pending
          ? _value.pending
          : pending // ignore: cast_nullable_to_non_nullable
              as double?,
      currency: freezed == currency
          ? _value.currency
          : currency // ignore: cast_nullable_to_non_nullable
              as String?,
    ) as $Val);
  }
}

/// @nodoc
abstract class _$$WalletAccountBalanceImplCopyWith<$Res>
    implements $WalletAccountBalanceCopyWith<$Res> {
  factory _$$WalletAccountBalanceImplCopyWith(_$WalletAccountBalanceImpl value,
          $Res Function(_$WalletAccountBalanceImpl) then) =
      __$$WalletAccountBalanceImplCopyWithImpl<$Res>;
  @override
  @useResult
  $Res call({double? available, double? pending, String? currency});
}

/// @nodoc
class __$$WalletAccountBalanceImplCopyWithImpl<$Res>
    extends _$WalletAccountBalanceCopyWithImpl<$Res, _$WalletAccountBalanceImpl>
    implements _$$WalletAccountBalanceImplCopyWith<$Res> {
  __$$WalletAccountBalanceImplCopyWithImpl(_$WalletAccountBalanceImpl _value,
      $Res Function(_$WalletAccountBalanceImpl) _then)
      : super(_value, _then);

  /// Create a copy of WalletAccountBalance
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? available = freezed,
    Object? pending = freezed,
    Object? currency = freezed,
  }) {
    return _then(_$WalletAccountBalanceImpl(
      available: freezed == available
          ? _value.available
          : available // ignore: cast_nullable_to_non_nullable
              as double?,
      pending: freezed == pending
          ? _value.pending
          : pending // ignore: cast_nullable_to_non_nullable
              as double?,
      currency: freezed == currency
          ? _value.currency
          : currency // ignore: cast_nullable_to_non_nullable
              as String?,
    ));
  }
}

/// @nodoc
@JsonSerializable()
class _$WalletAccountBalanceImpl implements _WalletAccountBalance {
  const _$WalletAccountBalanceImpl(
      {this.available, this.pending, this.currency});

  factory _$WalletAccountBalanceImpl.fromJson(Map<String, dynamic> json) =>
      _$$WalletAccountBalanceImplFromJson(json);

  @override
  final double? available;
  @override
  final double? pending;
  @override
  final String? currency;

  @override
  String toString() {
    return 'WalletAccountBalance(available: $available, pending: $pending, currency: $currency)';
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _$WalletAccountBalanceImpl &&
            (identical(other.available, available) ||
                other.available == available) &&
            (identical(other.pending, pending) || other.pending == pending) &&
            (identical(other.currency, currency) ||
                other.currency == currency));
  }

  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  int get hashCode => Object.hash(runtimeType, available, pending, currency);

  /// Create a copy of WalletAccountBalance
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  @pragma('vm:prefer-inline')
  _$$WalletAccountBalanceImplCopyWith<_$WalletAccountBalanceImpl>
      get copyWith =>
          __$$WalletAccountBalanceImplCopyWithImpl<_$WalletAccountBalanceImpl>(
              this, _$identity);

  @override
  Map<String, dynamic> toJson() {
    return _$$WalletAccountBalanceImplToJson(
      this,
    );
  }
}

abstract class _WalletAccountBalance implements WalletAccountBalance {
  const factory _WalletAccountBalance(
      {final double? available,
      final double? pending,
      final String? currency}) = _$WalletAccountBalanceImpl;

  factory _WalletAccountBalance.fromJson(Map<String, dynamic> json) =
      _$WalletAccountBalanceImpl.fromJson;

  @override
  double? get available;
  @override
  double? get pending;
  @override
  String? get currency;

  /// Create a copy of WalletAccountBalance
  /// with the given fields replaced by the non-null parameter values.
  @override
  @JsonKey(includeFromJson: false, includeToJson: false)
  _$$WalletAccountBalanceImplCopyWith<_$WalletAccountBalanceImpl>
      get copyWith => throw _privateConstructorUsedError;
}
