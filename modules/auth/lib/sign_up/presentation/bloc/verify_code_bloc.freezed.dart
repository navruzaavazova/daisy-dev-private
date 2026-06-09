// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'verify_code_bloc.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// dart format off
T _$identity<T>(T value) => value;

/// @nodoc
mixin _$VerifyCodeState {
  Statuses get verifyCodeStatus;
  Statuses get resendCodeStatus;
  Statuses get autoSignInStatus;
  Failure? get error;
  String? get errorMessage;
  bool? get otpValid;

  /// Create a copy of VerifyCodeState
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  @pragma('vm:prefer-inline')
  $VerifyCodeStateCopyWith<VerifyCodeState> get copyWith =>
      _$VerifyCodeStateCopyWithImpl<VerifyCodeState>(
          this as VerifyCodeState, _$identity);

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is VerifyCodeState &&
            (identical(other.verifyCodeStatus, verifyCodeStatus) ||
                other.verifyCodeStatus == verifyCodeStatus) &&
            (identical(other.resendCodeStatus, resendCodeStatus) ||
                other.resendCodeStatus == resendCodeStatus) &&
            (identical(other.autoSignInStatus, autoSignInStatus) ||
                other.autoSignInStatus == autoSignInStatus) &&
            (identical(other.error, error) || other.error == error) &&
            (identical(other.errorMessage, errorMessage) ||
                other.errorMessage == errorMessage) &&
            (identical(other.otpValid, otpValid) ||
                other.otpValid == otpValid));
  }

  @override
  int get hashCode => Object.hash(runtimeType, verifyCodeStatus,
      resendCodeStatus, autoSignInStatus, error, errorMessage, otpValid);

  @override
  String toString() {
    return 'VerifyCodeState(verifyCodeStatus: $verifyCodeStatus, resendCodeStatus: $resendCodeStatus, autoSignInStatus: $autoSignInStatus, error: $error, errorMessage: $errorMessage, otpValid: $otpValid)';
  }
}

/// @nodoc
abstract mixin class $VerifyCodeStateCopyWith<$Res> {
  factory $VerifyCodeStateCopyWith(
          VerifyCodeState value, $Res Function(VerifyCodeState) _then) =
      _$VerifyCodeStateCopyWithImpl;
  @useResult
  $Res call(
      {Statuses verifyCodeStatus,
      Statuses resendCodeStatus,
      Statuses autoSignInStatus,
      Failure? error,
      String? errorMessage,
      bool? otpValid});
}

/// @nodoc
class _$VerifyCodeStateCopyWithImpl<$Res>
    implements $VerifyCodeStateCopyWith<$Res> {
  _$VerifyCodeStateCopyWithImpl(this._self, this._then);

  final VerifyCodeState _self;
  final $Res Function(VerifyCodeState) _then;

  /// Create a copy of VerifyCodeState
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? verifyCodeStatus = null,
    Object? resendCodeStatus = null,
    Object? autoSignInStatus = null,
    Object? error = freezed,
    Object? errorMessage = freezed,
    Object? otpValid = freezed,
  }) {
    return _then(_self.copyWith(
      verifyCodeStatus: null == verifyCodeStatus
          ? _self.verifyCodeStatus
          : verifyCodeStatus // ignore: cast_nullable_to_non_nullable
              as Statuses,
      resendCodeStatus: null == resendCodeStatus
          ? _self.resendCodeStatus
          : resendCodeStatus // ignore: cast_nullable_to_non_nullable
              as Statuses,
      autoSignInStatus: null == autoSignInStatus
          ? _self.autoSignInStatus
          : autoSignInStatus // ignore: cast_nullable_to_non_nullable
              as Statuses,
      error: freezed == error
          ? _self.error
          : error // ignore: cast_nullable_to_non_nullable
              as Failure?,
      errorMessage: freezed == errorMessage
          ? _self.errorMessage
          : errorMessage // ignore: cast_nullable_to_non_nullable
              as String?,
      otpValid: freezed == otpValid
          ? _self.otpValid
          : otpValid // ignore: cast_nullable_to_non_nullable
              as bool?,
    ));
  }
}

/// Adds pattern-matching-related methods to [VerifyCodeState].
extension VerifyCodeStatePatterns on VerifyCodeState {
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
    TResult Function(_VerifyCodeState value)? $default, {
    required TResult orElse(),
  }) {
    final _that = this;
    switch (_that) {
      case _VerifyCodeState() when $default != null:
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
    TResult Function(_VerifyCodeState value) $default,
  ) {
    final _that = this;
    switch (_that) {
      case _VerifyCodeState():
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
    TResult? Function(_VerifyCodeState value)? $default,
  ) {
    final _that = this;
    switch (_that) {
      case _VerifyCodeState() when $default != null:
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
            Statuses verifyCodeStatus,
            Statuses resendCodeStatus,
            Statuses autoSignInStatus,
            Failure? error,
            String? errorMessage,
            bool? otpValid)?
        $default, {
    required TResult orElse(),
  }) {
    final _that = this;
    switch (_that) {
      case _VerifyCodeState() when $default != null:
        return $default(
            _that.verifyCodeStatus,
            _that.resendCodeStatus,
            _that.autoSignInStatus,
            _that.error,
            _that.errorMessage,
            _that.otpValid);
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
            Statuses verifyCodeStatus,
            Statuses resendCodeStatus,
            Statuses autoSignInStatus,
            Failure? error,
            String? errorMessage,
            bool? otpValid)
        $default,
  ) {
    final _that = this;
    switch (_that) {
      case _VerifyCodeState():
        return $default(
            _that.verifyCodeStatus,
            _that.resendCodeStatus,
            _that.autoSignInStatus,
            _that.error,
            _that.errorMessage,
            _that.otpValid);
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
            Statuses verifyCodeStatus,
            Statuses resendCodeStatus,
            Statuses autoSignInStatus,
            Failure? error,
            String? errorMessage,
            bool? otpValid)?
        $default,
  ) {
    final _that = this;
    switch (_that) {
      case _VerifyCodeState() when $default != null:
        return $default(
            _that.verifyCodeStatus,
            _that.resendCodeStatus,
            _that.autoSignInStatus,
            _that.error,
            _that.errorMessage,
            _that.otpValid);
      case _:
        return null;
    }
  }
}

/// @nodoc

class _VerifyCodeState extends VerifyCodeState {
  const _VerifyCodeState(
      {this.verifyCodeStatus = Statuses.initial,
      this.resendCodeStatus = Statuses.initial,
      this.autoSignInStatus = Statuses.initial,
      this.error,
      this.errorMessage,
      this.otpValid})
      : super._();

  @override
  @JsonKey()
  final Statuses verifyCodeStatus;
  @override
  @JsonKey()
  final Statuses resendCodeStatus;
  @override
  @JsonKey()
  final Statuses autoSignInStatus;
  @override
  final Failure? error;
  @override
  final String? errorMessage;
  @override
  final bool? otpValid;

  /// Create a copy of VerifyCodeState
  /// with the given fields replaced by the non-null parameter values.
  @override
  @JsonKey(includeFromJson: false, includeToJson: false)
  @pragma('vm:prefer-inline')
  _$VerifyCodeStateCopyWith<_VerifyCodeState> get copyWith =>
      __$VerifyCodeStateCopyWithImpl<_VerifyCodeState>(this, _$identity);

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _VerifyCodeState &&
            (identical(other.verifyCodeStatus, verifyCodeStatus) ||
                other.verifyCodeStatus == verifyCodeStatus) &&
            (identical(other.resendCodeStatus, resendCodeStatus) ||
                other.resendCodeStatus == resendCodeStatus) &&
            (identical(other.autoSignInStatus, autoSignInStatus) ||
                other.autoSignInStatus == autoSignInStatus) &&
            (identical(other.error, error) || other.error == error) &&
            (identical(other.errorMessage, errorMessage) ||
                other.errorMessage == errorMessage) &&
            (identical(other.otpValid, otpValid) ||
                other.otpValid == otpValid));
  }

  @override
  int get hashCode => Object.hash(runtimeType, verifyCodeStatus,
      resendCodeStatus, autoSignInStatus, error, errorMessage, otpValid);

  @override
  String toString() {
    return 'VerifyCodeState(verifyCodeStatus: $verifyCodeStatus, resendCodeStatus: $resendCodeStatus, autoSignInStatus: $autoSignInStatus, error: $error, errorMessage: $errorMessage, otpValid: $otpValid)';
  }
}

/// @nodoc
abstract mixin class _$VerifyCodeStateCopyWith<$Res>
    implements $VerifyCodeStateCopyWith<$Res> {
  factory _$VerifyCodeStateCopyWith(
          _VerifyCodeState value, $Res Function(_VerifyCodeState) _then) =
      __$VerifyCodeStateCopyWithImpl;
  @override
  @useResult
  $Res call(
      {Statuses verifyCodeStatus,
      Statuses resendCodeStatus,
      Statuses autoSignInStatus,
      Failure? error,
      String? errorMessage,
      bool? otpValid});
}

/// @nodoc
class __$VerifyCodeStateCopyWithImpl<$Res>
    implements _$VerifyCodeStateCopyWith<$Res> {
  __$VerifyCodeStateCopyWithImpl(this._self, this._then);

  final _VerifyCodeState _self;
  final $Res Function(_VerifyCodeState) _then;

  /// Create a copy of VerifyCodeState
  /// with the given fields replaced by the non-null parameter values.
  @override
  @pragma('vm:prefer-inline')
  $Res call({
    Object? verifyCodeStatus = null,
    Object? resendCodeStatus = null,
    Object? autoSignInStatus = null,
    Object? error = freezed,
    Object? errorMessage = freezed,
    Object? otpValid = freezed,
  }) {
    return _then(_VerifyCodeState(
      verifyCodeStatus: null == verifyCodeStatus
          ? _self.verifyCodeStatus
          : verifyCodeStatus // ignore: cast_nullable_to_non_nullable
              as Statuses,
      resendCodeStatus: null == resendCodeStatus
          ? _self.resendCodeStatus
          : resendCodeStatus // ignore: cast_nullable_to_non_nullable
              as Statuses,
      autoSignInStatus: null == autoSignInStatus
          ? _self.autoSignInStatus
          : autoSignInStatus // ignore: cast_nullable_to_non_nullable
              as Statuses,
      error: freezed == error
          ? _self.error
          : error // ignore: cast_nullable_to_non_nullable
              as Failure?,
      errorMessage: freezed == errorMessage
          ? _self.errorMessage
          : errorMessage // ignore: cast_nullable_to_non_nullable
              as String?,
      otpValid: freezed == otpValid
          ? _self.otpValid
          : otpValid // ignore: cast_nullable_to_non_nullable
              as bool?,
    ));
  }
}

// dart format on
