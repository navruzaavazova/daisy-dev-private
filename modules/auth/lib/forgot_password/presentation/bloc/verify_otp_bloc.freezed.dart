// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'verify_otp_bloc.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// dart format off
T _$identity<T>(T value) => value;

/// @nodoc
mixin _$VerifyOtpState {
  Failure? get error;
  List<String>? get errorDetail;
  Statuses get status;
  bool? get otpValid;
  String? get otpValue;

  /// Create a copy of VerifyOtpState
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  @pragma('vm:prefer-inline')
  $VerifyOtpStateCopyWith<VerifyOtpState> get copyWith =>
      _$VerifyOtpStateCopyWithImpl<VerifyOtpState>(
          this as VerifyOtpState, _$identity);

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is VerifyOtpState &&
            (identical(other.error, error) || other.error == error) &&
            const DeepCollectionEquality()
                .equals(other.errorDetail, errorDetail) &&
            (identical(other.status, status) || other.status == status) &&
            (identical(other.otpValid, otpValid) ||
                other.otpValid == otpValid) &&
            (identical(other.otpValue, otpValue) ||
                other.otpValue == otpValue));
  }

  @override
  int get hashCode => Object.hash(
      runtimeType,
      error,
      const DeepCollectionEquality().hash(errorDetail),
      status,
      otpValid,
      otpValue);

  @override
  String toString() {
    return 'VerifyOtpState(error: $error, errorDetail: $errorDetail, status: $status, otpValid: $otpValid, otpValue: $otpValue)';
  }
}

/// @nodoc
abstract mixin class $VerifyOtpStateCopyWith<$Res> {
  factory $VerifyOtpStateCopyWith(
          VerifyOtpState value, $Res Function(VerifyOtpState) _then) =
      _$VerifyOtpStateCopyWithImpl;
  @useResult
  $Res call(
      {Failure? error,
      List<String>? errorDetail,
      Statuses status,
      bool? otpValid,
      String? otpValue});
}

/// @nodoc
class _$VerifyOtpStateCopyWithImpl<$Res>
    implements $VerifyOtpStateCopyWith<$Res> {
  _$VerifyOtpStateCopyWithImpl(this._self, this._then);

  final VerifyOtpState _self;
  final $Res Function(VerifyOtpState) _then;

  /// Create a copy of VerifyOtpState
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? error = freezed,
    Object? errorDetail = freezed,
    Object? status = null,
    Object? otpValid = freezed,
    Object? otpValue = freezed,
  }) {
    return _then(_self.copyWith(
      error: freezed == error
          ? _self.error
          : error // ignore: cast_nullable_to_non_nullable
              as Failure?,
      errorDetail: freezed == errorDetail
          ? _self.errorDetail
          : errorDetail // ignore: cast_nullable_to_non_nullable
              as List<String>?,
      status: null == status
          ? _self.status
          : status // ignore: cast_nullable_to_non_nullable
              as Statuses,
      otpValid: freezed == otpValid
          ? _self.otpValid
          : otpValid // ignore: cast_nullable_to_non_nullable
              as bool?,
      otpValue: freezed == otpValue
          ? _self.otpValue
          : otpValue // ignore: cast_nullable_to_non_nullable
              as String?,
    ));
  }
}

/// Adds pattern-matching-related methods to [VerifyOtpState].
extension VerifyOtpStatePatterns on VerifyOtpState {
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
    TResult Function(_VerifyOtpState value)? $default, {
    required TResult orElse(),
  }) {
    final _that = this;
    switch (_that) {
      case _VerifyOtpState() when $default != null:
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
    TResult Function(_VerifyOtpState value) $default,
  ) {
    final _that = this;
    switch (_that) {
      case _VerifyOtpState():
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
    TResult? Function(_VerifyOtpState value)? $default,
  ) {
    final _that = this;
    switch (_that) {
      case _VerifyOtpState() when $default != null:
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
    TResult Function(Failure? error, List<String>? errorDetail, Statuses status,
            bool? otpValid, String? otpValue)?
        $default, {
    required TResult orElse(),
  }) {
    final _that = this;
    switch (_that) {
      case _VerifyOtpState() when $default != null:
        return $default(_that.error, _that.errorDetail, _that.status,
            _that.otpValid, _that.otpValue);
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
    TResult Function(Failure? error, List<String>? errorDetail, Statuses status,
            bool? otpValid, String? otpValue)
        $default,
  ) {
    final _that = this;
    switch (_that) {
      case _VerifyOtpState():
        return $default(_that.error, _that.errorDetail, _that.status,
            _that.otpValid, _that.otpValue);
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
    TResult? Function(Failure? error, List<String>? errorDetail,
            Statuses status, bool? otpValid, String? otpValue)?
        $default,
  ) {
    final _that = this;
    switch (_that) {
      case _VerifyOtpState() when $default != null:
        return $default(_that.error, _that.errorDetail, _that.status,
            _that.otpValid, _that.otpValue);
      case _:
        return null;
    }
  }
}

/// @nodoc

class _VerifyOtpState extends VerifyOtpState {
  const _VerifyOtpState(
      {this.error,
      final List<String>? errorDetail,
      this.status = Statuses.initial,
      this.otpValid,
      this.otpValue})
      : _errorDetail = errorDetail,
        super._();

  @override
  final Failure? error;
  final List<String>? _errorDetail;
  @override
  List<String>? get errorDetail {
    final value = _errorDetail;
    if (value == null) return null;
    if (_errorDetail is EqualUnmodifiableListView) return _errorDetail;
    // ignore: implicit_dynamic_type
    return EqualUnmodifiableListView(value);
  }

  @override
  @JsonKey()
  final Statuses status;
  @override
  final bool? otpValid;
  @override
  final String? otpValue;

  /// Create a copy of VerifyOtpState
  /// with the given fields replaced by the non-null parameter values.
  @override
  @JsonKey(includeFromJson: false, includeToJson: false)
  @pragma('vm:prefer-inline')
  _$VerifyOtpStateCopyWith<_VerifyOtpState> get copyWith =>
      __$VerifyOtpStateCopyWithImpl<_VerifyOtpState>(this, _$identity);

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _VerifyOtpState &&
            (identical(other.error, error) || other.error == error) &&
            const DeepCollectionEquality()
                .equals(other._errorDetail, _errorDetail) &&
            (identical(other.status, status) || other.status == status) &&
            (identical(other.otpValid, otpValid) ||
                other.otpValid == otpValid) &&
            (identical(other.otpValue, otpValue) ||
                other.otpValue == otpValue));
  }

  @override
  int get hashCode => Object.hash(
      runtimeType,
      error,
      const DeepCollectionEquality().hash(_errorDetail),
      status,
      otpValid,
      otpValue);

  @override
  String toString() {
    return 'VerifyOtpState(error: $error, errorDetail: $errorDetail, status: $status, otpValid: $otpValid, otpValue: $otpValue)';
  }
}

/// @nodoc
abstract mixin class _$VerifyOtpStateCopyWith<$Res>
    implements $VerifyOtpStateCopyWith<$Res> {
  factory _$VerifyOtpStateCopyWith(
          _VerifyOtpState value, $Res Function(_VerifyOtpState) _then) =
      __$VerifyOtpStateCopyWithImpl;
  @override
  @useResult
  $Res call(
      {Failure? error,
      List<String>? errorDetail,
      Statuses status,
      bool? otpValid,
      String? otpValue});
}

/// @nodoc
class __$VerifyOtpStateCopyWithImpl<$Res>
    implements _$VerifyOtpStateCopyWith<$Res> {
  __$VerifyOtpStateCopyWithImpl(this._self, this._then);

  final _VerifyOtpState _self;
  final $Res Function(_VerifyOtpState) _then;

  /// Create a copy of VerifyOtpState
  /// with the given fields replaced by the non-null parameter values.
  @override
  @pragma('vm:prefer-inline')
  $Res call({
    Object? error = freezed,
    Object? errorDetail = freezed,
    Object? status = null,
    Object? otpValid = freezed,
    Object? otpValue = freezed,
  }) {
    return _then(_VerifyOtpState(
      error: freezed == error
          ? _self.error
          : error // ignore: cast_nullable_to_non_nullable
              as Failure?,
      errorDetail: freezed == errorDetail
          ? _self._errorDetail
          : errorDetail // ignore: cast_nullable_to_non_nullable
              as List<String>?,
      status: null == status
          ? _self.status
          : status // ignore: cast_nullable_to_non_nullable
              as Statuses,
      otpValid: freezed == otpValid
          ? _self.otpValid
          : otpValid // ignore: cast_nullable_to_non_nullable
              as bool?,
      otpValue: freezed == otpValue
          ? _self.otpValue
          : otpValue // ignore: cast_nullable_to_non_nullable
              as String?,
    ));
  }
}

// dart format on
