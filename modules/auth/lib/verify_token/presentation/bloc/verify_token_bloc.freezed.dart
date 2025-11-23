// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'verify_token_bloc.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// dart format off
T _$identity<T>(T value) => value;

/// @nodoc
mixin _$VerifyTokenState {
  Failure? get error;
  String? get details;
  String? get token;
  Statuses get status;

  /// Create a copy of VerifyTokenState
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  @pragma('vm:prefer-inline')
  $VerifyTokenStateCopyWith<VerifyTokenState> get copyWith =>
      _$VerifyTokenStateCopyWithImpl<VerifyTokenState>(
          this as VerifyTokenState, _$identity);

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is VerifyTokenState &&
            (identical(other.error, error) || other.error == error) &&
            (identical(other.details, details) || other.details == details) &&
            (identical(other.token, token) || other.token == token) &&
            (identical(other.status, status) || other.status == status));
  }

  @override
  int get hashCode => Object.hash(runtimeType, error, details, token, status);

  @override
  String toString() {
    return 'VerifyTokenState(error: $error, details: $details, token: $token, status: $status)';
  }
}

/// @nodoc
abstract mixin class $VerifyTokenStateCopyWith<$Res> {
  factory $VerifyTokenStateCopyWith(
          VerifyTokenState value, $Res Function(VerifyTokenState) _then) =
      _$VerifyTokenStateCopyWithImpl;
  @useResult
  $Res call({Failure? error, String? details, String? token, Statuses status});
}

/// @nodoc
class _$VerifyTokenStateCopyWithImpl<$Res>
    implements $VerifyTokenStateCopyWith<$Res> {
  _$VerifyTokenStateCopyWithImpl(this._self, this._then);

  final VerifyTokenState _self;
  final $Res Function(VerifyTokenState) _then;

  /// Create a copy of VerifyTokenState
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? error = freezed,
    Object? details = freezed,
    Object? token = freezed,
    Object? status = null,
  }) {
    return _then(_self.copyWith(
      error: freezed == error
          ? _self.error
          : error // ignore: cast_nullable_to_non_nullable
              as Failure?,
      details: freezed == details
          ? _self.details
          : details // ignore: cast_nullable_to_non_nullable
              as String?,
      token: freezed == token
          ? _self.token
          : token // ignore: cast_nullable_to_non_nullable
              as String?,
      status: null == status
          ? _self.status
          : status // ignore: cast_nullable_to_non_nullable
              as Statuses,
    ));
  }
}

/// Adds pattern-matching-related methods to [VerifyTokenState].
extension VerifyTokenStatePatterns on VerifyTokenState {
  /// A variant of `map` that fallback to returning `orElse`.
  ///
  /// It is equivalent to doing:
  /// ```dart
  /// switch (sealedClass) {
  ///   case final Subclass value:
  ///     return ...;
  ///   case _:
  ///     return orElse();
  /// }
  /// ```

  @optionalTypeArgs
  TResult maybeMap<TResult extends Object?>(
    TResult Function(_VerifyTokenState value)? $default, {
    required TResult orElse(),
  }) {
    final _that = this;
    switch (_that) {
      case _VerifyTokenState() when $default != null:
        return $default(_that);
      case _:
        return orElse();
    }
  }

  /// A `switch`-like method, using callbacks.
  ///
  /// Callbacks receives the raw object, upcasted.
  /// It is equivalent to doing:
  /// ```dart
  /// switch (sealedClass) {
  ///   case final Subclass value:
  ///     return ...;
  ///   case final Subclass2 value:
  ///     return ...;
  /// }
  /// ```

  @optionalTypeArgs
  TResult map<TResult extends Object?>(
    TResult Function(_VerifyTokenState value) $default,
  ) {
    final _that = this;
    switch (_that) {
      case _VerifyTokenState():
        return $default(_that);
      case _:
        throw StateError('Unexpected subclass');
    }
  }

  /// A variant of `map` that fallback to returning `null`.
  ///
  /// It is equivalent to doing:
  /// ```dart
  /// switch (sealedClass) {
  ///   case final Subclass value:
  ///     return ...;
  ///   case _:
  ///     return null;
  /// }
  /// ```

  @optionalTypeArgs
  TResult? mapOrNull<TResult extends Object?>(
    TResult? Function(_VerifyTokenState value)? $default,
  ) {
    final _that = this;
    switch (_that) {
      case _VerifyTokenState() when $default != null:
        return $default(_that);
      case _:
        return null;
    }
  }

  /// A variant of `when` that fallback to an `orElse` callback.
  ///
  /// It is equivalent to doing:
  /// ```dart
  /// switch (sealedClass) {
  ///   case Subclass(:final field):
  ///     return ...;
  ///   case _:
  ///     return orElse();
  /// }
  /// ```

  @optionalTypeArgs
  TResult maybeWhen<TResult extends Object?>(
    TResult Function(
            Failure? error, String? details, String? token, Statuses status)?
        $default, {
    required TResult orElse(),
  }) {
    final _that = this;
    switch (_that) {
      case _VerifyTokenState() when $default != null:
        return $default(_that.error, _that.details, _that.token, _that.status);
      case _:
        return orElse();
    }
  }

  /// A `switch`-like method, using callbacks.
  ///
  /// As opposed to `map`, this offers destructuring.
  /// It is equivalent to doing:
  /// ```dart
  /// switch (sealedClass) {
  ///   case Subclass(:final field):
  ///     return ...;
  ///   case Subclass2(:final field2):
  ///     return ...;
  /// }
  /// ```

  @optionalTypeArgs
  TResult when<TResult extends Object?>(
    TResult Function(
            Failure? error, String? details, String? token, Statuses status)
        $default,
  ) {
    final _that = this;
    switch (_that) {
      case _VerifyTokenState():
        return $default(_that.error, _that.details, _that.token, _that.status);
      case _:
        throw StateError('Unexpected subclass');
    }
  }

  /// A variant of `when` that fallback to returning `null`
  ///
  /// It is equivalent to doing:
  /// ```dart
  /// switch (sealedClass) {
  ///   case Subclass(:final field):
  ///     return ...;
  ///   case _:
  ///     return null;
  /// }
  /// ```

  @optionalTypeArgs
  TResult? whenOrNull<TResult extends Object?>(
    TResult? Function(
            Failure? error, String? details, String? token, Statuses status)?
        $default,
  ) {
    final _that = this;
    switch (_that) {
      case _VerifyTokenState() when $default != null:
        return $default(_that.error, _that.details, _that.token, _that.status);
      case _:
        return null;
    }
  }
}

/// @nodoc

class _VerifyTokenState extends VerifyTokenState {
  const _VerifyTokenState(
      {this.error, this.details, this.token, this.status = Statuses.initial})
      : super._();

  @override
  final Failure? error;
  @override
  final String? details;
  @override
  final String? token;
  @override
  @JsonKey()
  final Statuses status;

  /// Create a copy of VerifyTokenState
  /// with the given fields replaced by the non-null parameter values.
  @override
  @JsonKey(includeFromJson: false, includeToJson: false)
  @pragma('vm:prefer-inline')
  _$VerifyTokenStateCopyWith<_VerifyTokenState> get copyWith =>
      __$VerifyTokenStateCopyWithImpl<_VerifyTokenState>(this, _$identity);

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _VerifyTokenState &&
            (identical(other.error, error) || other.error == error) &&
            (identical(other.details, details) || other.details == details) &&
            (identical(other.token, token) || other.token == token) &&
            (identical(other.status, status) || other.status == status));
  }

  @override
  int get hashCode => Object.hash(runtimeType, error, details, token, status);

  @override
  String toString() {
    return 'VerifyTokenState(error: $error, details: $details, token: $token, status: $status)';
  }
}

/// @nodoc
abstract mixin class _$VerifyTokenStateCopyWith<$Res>
    implements $VerifyTokenStateCopyWith<$Res> {
  factory _$VerifyTokenStateCopyWith(
          _VerifyTokenState value, $Res Function(_VerifyTokenState) _then) =
      __$VerifyTokenStateCopyWithImpl;
  @override
  @useResult
  $Res call({Failure? error, String? details, String? token, Statuses status});
}

/// @nodoc
class __$VerifyTokenStateCopyWithImpl<$Res>
    implements _$VerifyTokenStateCopyWith<$Res> {
  __$VerifyTokenStateCopyWithImpl(this._self, this._then);

  final _VerifyTokenState _self;
  final $Res Function(_VerifyTokenState) _then;

  /// Create a copy of VerifyTokenState
  /// with the given fields replaced by the non-null parameter values.
  @override
  @pragma('vm:prefer-inline')
  $Res call({
    Object? error = freezed,
    Object? details = freezed,
    Object? token = freezed,
    Object? status = null,
  }) {
    return _then(_VerifyTokenState(
      error: freezed == error
          ? _self.error
          : error // ignore: cast_nullable_to_non_nullable
              as Failure?,
      details: freezed == details
          ? _self.details
          : details // ignore: cast_nullable_to_non_nullable
              as String?,
      token: freezed == token
          ? _self.token
          : token // ignore: cast_nullable_to_non_nullable
              as String?,
      status: null == status
          ? _self.status
          : status // ignore: cast_nullable_to_non_nullable
              as Statuses,
    ));
  }
}

// dart format on
