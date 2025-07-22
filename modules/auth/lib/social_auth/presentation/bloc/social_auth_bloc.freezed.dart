// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'social_auth_bloc.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// dart format off
T _$identity<T>(T value) => value;

/// @nodoc
mixin _$SocialAuthState {
  Failure? get error;
  Statuses get signInStatus;
  Statuses get googleSignInStatus;
  Statuses get googleIdTokenStatus;
  Statuses get appleStatus;
  Statuses get appleDataStatus;

  /// Create a copy of SocialAuthState
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  @pragma('vm:prefer-inline')
  $SocialAuthStateCopyWith<SocialAuthState> get copyWith =>
      _$SocialAuthStateCopyWithImpl<SocialAuthState>(
          this as SocialAuthState, _$identity);

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is SocialAuthState &&
            (identical(other.error, error) || other.error == error) &&
            (identical(other.signInStatus, signInStatus) ||
                other.signInStatus == signInStatus) &&
            (identical(other.googleSignInStatus, googleSignInStatus) ||
                other.googleSignInStatus == googleSignInStatus) &&
            (identical(other.googleIdTokenStatus, googleIdTokenStatus) ||
                other.googleIdTokenStatus == googleIdTokenStatus) &&
            (identical(other.appleStatus, appleStatus) ||
                other.appleStatus == appleStatus) &&
            (identical(other.appleDataStatus, appleDataStatus) ||
                other.appleDataStatus == appleDataStatus));
  }

  @override
  int get hashCode => Object.hash(runtimeType, error, signInStatus,
      googleSignInStatus, googleIdTokenStatus, appleStatus, appleDataStatus);

  @override
  String toString() {
    return 'SocialAuthState(error: $error, signInStatus: $signInStatus, googleSignInStatus: $googleSignInStatus, googleIdTokenStatus: $googleIdTokenStatus, appleStatus: $appleStatus, appleDataStatus: $appleDataStatus)';
  }
}

/// @nodoc
abstract mixin class $SocialAuthStateCopyWith<$Res> {
  factory $SocialAuthStateCopyWith(
          SocialAuthState value, $Res Function(SocialAuthState) _then) =
      _$SocialAuthStateCopyWithImpl;
  @useResult
  $Res call(
      {Failure? error,
      Statuses signInStatus,
      Statuses googleSignInStatus,
      Statuses googleIdTokenStatus,
      Statuses appleStatus,
      Statuses appleDataStatus});
}

/// @nodoc
class _$SocialAuthStateCopyWithImpl<$Res>
    implements $SocialAuthStateCopyWith<$Res> {
  _$SocialAuthStateCopyWithImpl(this._self, this._then);

  final SocialAuthState _self;
  final $Res Function(SocialAuthState) _then;

  /// Create a copy of SocialAuthState
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? error = freezed,
    Object? signInStatus = null,
    Object? googleSignInStatus = null,
    Object? googleIdTokenStatus = null,
    Object? appleStatus = null,
    Object? appleDataStatus = null,
  }) {
    return _then(_self.copyWith(
      error: freezed == error
          ? _self.error
          : error // ignore: cast_nullable_to_non_nullable
              as Failure?,
      signInStatus: null == signInStatus
          ? _self.signInStatus
          : signInStatus // ignore: cast_nullable_to_non_nullable
              as Statuses,
      googleSignInStatus: null == googleSignInStatus
          ? _self.googleSignInStatus
          : googleSignInStatus // ignore: cast_nullable_to_non_nullable
              as Statuses,
      googleIdTokenStatus: null == googleIdTokenStatus
          ? _self.googleIdTokenStatus
          : googleIdTokenStatus // ignore: cast_nullable_to_non_nullable
              as Statuses,
      appleStatus: null == appleStatus
          ? _self.appleStatus
          : appleStatus // ignore: cast_nullable_to_non_nullable
              as Statuses,
      appleDataStatus: null == appleDataStatus
          ? _self.appleDataStatus
          : appleDataStatus // ignore: cast_nullable_to_non_nullable
              as Statuses,
    ));
  }
}

/// Adds pattern-matching-related methods to [SocialAuthState].
extension SocialAuthStatePatterns on SocialAuthState {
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
    TResult Function(_SocialAuthState value)? $default, {
    required TResult orElse(),
  }) {
    final _that = this;
    switch (_that) {
      case _SocialAuthState() when $default != null:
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
    TResult Function(_SocialAuthState value) $default,
  ) {
    final _that = this;
    switch (_that) {
      case _SocialAuthState():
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
    TResult? Function(_SocialAuthState value)? $default,
  ) {
    final _that = this;
    switch (_that) {
      case _SocialAuthState() when $default != null:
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
            Failure? error,
            Statuses signInStatus,
            Statuses googleSignInStatus,
            Statuses googleIdTokenStatus,
            Statuses appleStatus,
            Statuses appleDataStatus)?
        $default, {
    required TResult orElse(),
  }) {
    final _that = this;
    switch (_that) {
      case _SocialAuthState() when $default != null:
        return $default(
            _that.error,
            _that.signInStatus,
            _that.googleSignInStatus,
            _that.googleIdTokenStatus,
            _that.appleStatus,
            _that.appleDataStatus);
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
            Failure? error,
            Statuses signInStatus,
            Statuses googleSignInStatus,
            Statuses googleIdTokenStatus,
            Statuses appleStatus,
            Statuses appleDataStatus)
        $default,
  ) {
    final _that = this;
    switch (_that) {
      case _SocialAuthState():
        return $default(
            _that.error,
            _that.signInStatus,
            _that.googleSignInStatus,
            _that.googleIdTokenStatus,
            _that.appleStatus,
            _that.appleDataStatus);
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
            Failure? error,
            Statuses signInStatus,
            Statuses googleSignInStatus,
            Statuses googleIdTokenStatus,
            Statuses appleStatus,
            Statuses appleDataStatus)?
        $default,
  ) {
    final _that = this;
    switch (_that) {
      case _SocialAuthState() when $default != null:
        return $default(
            _that.error,
            _that.signInStatus,
            _that.googleSignInStatus,
            _that.googleIdTokenStatus,
            _that.appleStatus,
            _that.appleDataStatus);
      case _:
        return null;
    }
  }
}

/// @nodoc

class _SocialAuthState extends SocialAuthState {
  const _SocialAuthState(
      {this.error,
      this.signInStatus = Statuses.initial,
      this.googleSignInStatus = Statuses.initial,
      this.googleIdTokenStatus = Statuses.initial,
      this.appleStatus = Statuses.initial,
      this.appleDataStatus = Statuses.initial})
      : super._();

  @override
  final Failure? error;
  @override
  @JsonKey()
  final Statuses signInStatus;
  @override
  @JsonKey()
  final Statuses googleSignInStatus;
  @override
  @JsonKey()
  final Statuses googleIdTokenStatus;
  @override
  @JsonKey()
  final Statuses appleStatus;
  @override
  @JsonKey()
  final Statuses appleDataStatus;

  /// Create a copy of SocialAuthState
  /// with the given fields replaced by the non-null parameter values.
  @override
  @JsonKey(includeFromJson: false, includeToJson: false)
  @pragma('vm:prefer-inline')
  _$SocialAuthStateCopyWith<_SocialAuthState> get copyWith =>
      __$SocialAuthStateCopyWithImpl<_SocialAuthState>(this, _$identity);

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _SocialAuthState &&
            (identical(other.error, error) || other.error == error) &&
            (identical(other.signInStatus, signInStatus) ||
                other.signInStatus == signInStatus) &&
            (identical(other.googleSignInStatus, googleSignInStatus) ||
                other.googleSignInStatus == googleSignInStatus) &&
            (identical(other.googleIdTokenStatus, googleIdTokenStatus) ||
                other.googleIdTokenStatus == googleIdTokenStatus) &&
            (identical(other.appleStatus, appleStatus) ||
                other.appleStatus == appleStatus) &&
            (identical(other.appleDataStatus, appleDataStatus) ||
                other.appleDataStatus == appleDataStatus));
  }

  @override
  int get hashCode => Object.hash(runtimeType, error, signInStatus,
      googleSignInStatus, googleIdTokenStatus, appleStatus, appleDataStatus);

  @override
  String toString() {
    return 'SocialAuthState(error: $error, signInStatus: $signInStatus, googleSignInStatus: $googleSignInStatus, googleIdTokenStatus: $googleIdTokenStatus, appleStatus: $appleStatus, appleDataStatus: $appleDataStatus)';
  }
}

/// @nodoc
abstract mixin class _$SocialAuthStateCopyWith<$Res>
    implements $SocialAuthStateCopyWith<$Res> {
  factory _$SocialAuthStateCopyWith(
          _SocialAuthState value, $Res Function(_SocialAuthState) _then) =
      __$SocialAuthStateCopyWithImpl;
  @override
  @useResult
  $Res call(
      {Failure? error,
      Statuses signInStatus,
      Statuses googleSignInStatus,
      Statuses googleIdTokenStatus,
      Statuses appleStatus,
      Statuses appleDataStatus});
}

/// @nodoc
class __$SocialAuthStateCopyWithImpl<$Res>
    implements _$SocialAuthStateCopyWith<$Res> {
  __$SocialAuthStateCopyWithImpl(this._self, this._then);

  final _SocialAuthState _self;
  final $Res Function(_SocialAuthState) _then;

  /// Create a copy of SocialAuthState
  /// with the given fields replaced by the non-null parameter values.
  @override
  @pragma('vm:prefer-inline')
  $Res call({
    Object? error = freezed,
    Object? signInStatus = null,
    Object? googleSignInStatus = null,
    Object? googleIdTokenStatus = null,
    Object? appleStatus = null,
    Object? appleDataStatus = null,
  }) {
    return _then(_SocialAuthState(
      error: freezed == error
          ? _self.error
          : error // ignore: cast_nullable_to_non_nullable
              as Failure?,
      signInStatus: null == signInStatus
          ? _self.signInStatus
          : signInStatus // ignore: cast_nullable_to_non_nullable
              as Statuses,
      googleSignInStatus: null == googleSignInStatus
          ? _self.googleSignInStatus
          : googleSignInStatus // ignore: cast_nullable_to_non_nullable
              as Statuses,
      googleIdTokenStatus: null == googleIdTokenStatus
          ? _self.googleIdTokenStatus
          : googleIdTokenStatus // ignore: cast_nullable_to_non_nullable
              as Statuses,
      appleStatus: null == appleStatus
          ? _self.appleStatus
          : appleStatus // ignore: cast_nullable_to_non_nullable
              as Statuses,
      appleDataStatus: null == appleDataStatus
          ? _self.appleDataStatus
          : appleDataStatus // ignore: cast_nullable_to_non_nullable
              as Statuses,
    ));
  }
}

// dart format on
