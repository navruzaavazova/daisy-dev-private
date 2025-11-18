// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'google_auth_bloc.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// dart format off
T _$identity<T>(T value) => value;

/// @nodoc
mixin _$GoogleAuthState {
  Failure? get error;
  bool? get isAuthorized;
  Statuses get status;

  /// Create a copy of GoogleAuthState
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  @pragma('vm:prefer-inline')
  $GoogleAuthStateCopyWith<GoogleAuthState> get copyWith =>
      _$GoogleAuthStateCopyWithImpl<GoogleAuthState>(
          this as GoogleAuthState, _$identity);

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is GoogleAuthState &&
            (identical(other.error, error) || other.error == error) &&
            (identical(other.isAuthorized, isAuthorized) ||
                other.isAuthorized == isAuthorized) &&
            (identical(other.status, status) || other.status == status));
  }

  @override
  int get hashCode => Object.hash(runtimeType, error, isAuthorized, status);

  @override
  String toString() {
    return 'GoogleAuthState(error: $error, isAuthorized: $isAuthorized, status: $status)';
  }
}

/// @nodoc
abstract mixin class $GoogleAuthStateCopyWith<$Res> {
  factory $GoogleAuthStateCopyWith(
          GoogleAuthState value, $Res Function(GoogleAuthState) _then) =
      _$GoogleAuthStateCopyWithImpl;
  @useResult
  $Res call({Failure? error, bool? isAuthorized, Statuses status});
}

/// @nodoc
class _$GoogleAuthStateCopyWithImpl<$Res>
    implements $GoogleAuthStateCopyWith<$Res> {
  _$GoogleAuthStateCopyWithImpl(this._self, this._then);

  final GoogleAuthState _self;
  final $Res Function(GoogleAuthState) _then;

  /// Create a copy of GoogleAuthState
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? error = freezed,
    Object? isAuthorized = freezed,
    Object? status = null,
  }) {
    return _then(_self.copyWith(
      error: freezed == error
          ? _self.error
          : error // ignore: cast_nullable_to_non_nullable
              as Failure?,
      isAuthorized: freezed == isAuthorized
          ? _self.isAuthorized
          : isAuthorized // ignore: cast_nullable_to_non_nullable
              as bool?,
      status: null == status
          ? _self.status
          : status // ignore: cast_nullable_to_non_nullable
              as Statuses,
    ));
  }
}

/// Adds pattern-matching-related methods to [GoogleAuthState].
extension GoogleAuthStatePatterns on GoogleAuthState {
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
    TResult Function(_GoogleAuthState value)? $default, {
    required TResult orElse(),
  }) {
    final _that = this;
    switch (_that) {
      case _GoogleAuthState() when $default != null:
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
    TResult Function(_GoogleAuthState value) $default,
  ) {
    final _that = this;
    switch (_that) {
      case _GoogleAuthState():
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
    TResult? Function(_GoogleAuthState value)? $default,
  ) {
    final _that = this;
    switch (_that) {
      case _GoogleAuthState() when $default != null:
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
    TResult Function(Failure? error, bool? isAuthorized, Statuses status)?
        $default, {
    required TResult orElse(),
  }) {
    final _that = this;
    switch (_that) {
      case _GoogleAuthState() when $default != null:
        return $default(_that.error, _that.isAuthorized, _that.status);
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
    TResult Function(Failure? error, bool? isAuthorized, Statuses status)
        $default,
  ) {
    final _that = this;
    switch (_that) {
      case _GoogleAuthState():
        return $default(_that.error, _that.isAuthorized, _that.status);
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
    TResult? Function(Failure? error, bool? isAuthorized, Statuses status)?
        $default,
  ) {
    final _that = this;
    switch (_that) {
      case _GoogleAuthState() when $default != null:
        return $default(_that.error, _that.isAuthorized, _that.status);
      case _:
        return null;
    }
  }
}

/// @nodoc

class _GoogleAuthState extends GoogleAuthState {
  const _GoogleAuthState(
      {this.error, this.isAuthorized, this.status = Statuses.initial})
      : super._();

  @override
  final Failure? error;
  @override
  final bool? isAuthorized;
  @override
  @JsonKey()
  final Statuses status;

  /// Create a copy of GoogleAuthState
  /// with the given fields replaced by the non-null parameter values.
  @override
  @JsonKey(includeFromJson: false, includeToJson: false)
  @pragma('vm:prefer-inline')
  _$GoogleAuthStateCopyWith<_GoogleAuthState> get copyWith =>
      __$GoogleAuthStateCopyWithImpl<_GoogleAuthState>(this, _$identity);

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _GoogleAuthState &&
            (identical(other.error, error) || other.error == error) &&
            (identical(other.isAuthorized, isAuthorized) ||
                other.isAuthorized == isAuthorized) &&
            (identical(other.status, status) || other.status == status));
  }

  @override
  int get hashCode => Object.hash(runtimeType, error, isAuthorized, status);

  @override
  String toString() {
    return 'GoogleAuthState(error: $error, isAuthorized: $isAuthorized, status: $status)';
  }
}

/// @nodoc
abstract mixin class _$GoogleAuthStateCopyWith<$Res>
    implements $GoogleAuthStateCopyWith<$Res> {
  factory _$GoogleAuthStateCopyWith(
          _GoogleAuthState value, $Res Function(_GoogleAuthState) _then) =
      __$GoogleAuthStateCopyWithImpl;
  @override
  @useResult
  $Res call({Failure? error, bool? isAuthorized, Statuses status});
}

/// @nodoc
class __$GoogleAuthStateCopyWithImpl<$Res>
    implements _$GoogleAuthStateCopyWith<$Res> {
  __$GoogleAuthStateCopyWithImpl(this._self, this._then);

  final _GoogleAuthState _self;
  final $Res Function(_GoogleAuthState) _then;

  /// Create a copy of GoogleAuthState
  /// with the given fields replaced by the non-null parameter values.
  @override
  @pragma('vm:prefer-inline')
  $Res call({
    Object? error = freezed,
    Object? isAuthorized = freezed,
    Object? status = null,
  }) {
    return _then(_GoogleAuthState(
      error: freezed == error
          ? _self.error
          : error // ignore: cast_nullable_to_non_nullable
              as Failure?,
      isAuthorized: freezed == isAuthorized
          ? _self.isAuthorized
          : isAuthorized // ignore: cast_nullable_to_non_nullable
              as bool?,
      status: null == status
          ? _self.status
          : status // ignore: cast_nullable_to_non_nullable
              as Statuses,
    ));
  }
}

// dart format on
