// coverage:ignore-file
// GENERATED CODE - DO NOT MODIFY BY HAND
// ignore_for_file: type=lint
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'wallet_connection_result.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

T _$identity<T>(T value) => value;

final _privateConstructorUsedError = UnsupportedError(
    'It seems like you constructed your class using `MyClass._()`. This constructor is only meant to be used by freezed and you are not supposed to need it nor use it.\nPlease check the documentation here for more information: https://github.com/rrousselGit/freezed#adding-getters-and-methods-to-our-models');

WalletConnectionResult _$WalletConnectionResultFromJson(
    Map<String, dynamic> json) {
  return _WalletConnectionResult.fromJson(json);
}

/// @nodoc
mixin _$WalletConnectionResult {
  String? get url => throw _privateConstructorUsedError;
  @JsonKey(name: 'expires_at')
  int? get expiresAt => throw _privateConstructorUsedError;

  /// Serializes this WalletConnectionResult to a JSON map.
  Map<String, dynamic> toJson() => throw _privateConstructorUsedError;

  /// Create a copy of WalletConnectionResult
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  $WalletConnectionResultCopyWith<WalletConnectionResult> get copyWith =>
      throw _privateConstructorUsedError;
}

/// @nodoc
abstract class $WalletConnectionResultCopyWith<$Res> {
  factory $WalletConnectionResultCopyWith(WalletConnectionResult value,
          $Res Function(WalletConnectionResult) then) =
      _$WalletConnectionResultCopyWithImpl<$Res, WalletConnectionResult>;
  @useResult
  $Res call({String? url, @JsonKey(name: 'expires_at') int? expiresAt});
}

/// @nodoc
class _$WalletConnectionResultCopyWithImpl<$Res,
        $Val extends WalletConnectionResult>
    implements $WalletConnectionResultCopyWith<$Res> {
  _$WalletConnectionResultCopyWithImpl(this._value, this._then);

  // ignore: unused_field
  final $Val _value;
  // ignore: unused_field
  final $Res Function($Val) _then;

  /// Create a copy of WalletConnectionResult
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? url = freezed,
    Object? expiresAt = freezed,
  }) {
    return _then(_value.copyWith(
      url: freezed == url
          ? _value.url
          : url // ignore: cast_nullable_to_non_nullable
              as String?,
      expiresAt: freezed == expiresAt
          ? _value.expiresAt
          : expiresAt // ignore: cast_nullable_to_non_nullable
              as int?,
    ) as $Val);
  }
}

/// @nodoc
abstract class _$$WalletConnectionResultImplCopyWith<$Res>
    implements $WalletConnectionResultCopyWith<$Res> {
  factory _$$WalletConnectionResultImplCopyWith(
          _$WalletConnectionResultImpl value,
          $Res Function(_$WalletConnectionResultImpl) then) =
      __$$WalletConnectionResultImplCopyWithImpl<$Res>;
  @override
  @useResult
  $Res call({String? url, @JsonKey(name: 'expires_at') int? expiresAt});
}

/// @nodoc
class __$$WalletConnectionResultImplCopyWithImpl<$Res>
    extends _$WalletConnectionResultCopyWithImpl<$Res,
        _$WalletConnectionResultImpl>
    implements _$$WalletConnectionResultImplCopyWith<$Res> {
  __$$WalletConnectionResultImplCopyWithImpl(
      _$WalletConnectionResultImpl _value,
      $Res Function(_$WalletConnectionResultImpl) _then)
      : super(_value, _then);

  /// Create a copy of WalletConnectionResult
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? url = freezed,
    Object? expiresAt = freezed,
  }) {
    return _then(_$WalletConnectionResultImpl(
      url: freezed == url
          ? _value.url
          : url // ignore: cast_nullable_to_non_nullable
              as String?,
      expiresAt: freezed == expiresAt
          ? _value.expiresAt
          : expiresAt // ignore: cast_nullable_to_non_nullable
              as int?,
    ));
  }
}

/// @nodoc
@JsonSerializable()
class _$WalletConnectionResultImpl implements _WalletConnectionResult {
  const _$WalletConnectionResultImpl(
      {this.url, @JsonKey(name: 'expires_at') this.expiresAt});

  factory _$WalletConnectionResultImpl.fromJson(Map<String, dynamic> json) =>
      _$$WalletConnectionResultImplFromJson(json);

  @override
  final String? url;
  @override
  @JsonKey(name: 'expires_at')
  final int? expiresAt;

  @override
  String toString() {
    return 'WalletConnectionResult(url: $url, expiresAt: $expiresAt)';
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _$WalletConnectionResultImpl &&
            (identical(other.url, url) || other.url == url) &&
            (identical(other.expiresAt, expiresAt) ||
                other.expiresAt == expiresAt));
  }

  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  int get hashCode => Object.hash(runtimeType, url, expiresAt);

  /// Create a copy of WalletConnectionResult
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  @pragma('vm:prefer-inline')
  _$$WalletConnectionResultImplCopyWith<_$WalletConnectionResultImpl>
      get copyWith => __$$WalletConnectionResultImplCopyWithImpl<
          _$WalletConnectionResultImpl>(this, _$identity);

  @override
  Map<String, dynamic> toJson() {
    return _$$WalletConnectionResultImplToJson(
      this,
    );
  }
}

abstract class _WalletConnectionResult implements WalletConnectionResult {
  const factory _WalletConnectionResult(
          {final String? url,
          @JsonKey(name: 'expires_at') final int? expiresAt}) =
      _$WalletConnectionResultImpl;

  factory _WalletConnectionResult.fromJson(Map<String, dynamic> json) =
      _$WalletConnectionResultImpl.fromJson;

  @override
  String? get url;
  @override
  @JsonKey(name: 'expires_at')
  int? get expiresAt;

  /// Create a copy of WalletConnectionResult
  /// with the given fields replaced by the non-null parameter values.
  @override
  @JsonKey(includeFromJson: false, includeToJson: false)
  _$$WalletConnectionResultImplCopyWith<_$WalletConnectionResultImpl>
      get copyWith => throw _privateConstructorUsedError;
}
