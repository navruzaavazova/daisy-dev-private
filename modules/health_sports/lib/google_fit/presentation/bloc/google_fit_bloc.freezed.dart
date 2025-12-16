// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'google_fit_bloc.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// dart format off
T _$identity<T>(T value) => value;

/// @nodoc
mixin _$GoogleFitState {
  Failure? get error;
  bool? get permissionGranted;
  Statuses get status;

  /// Create a copy of GoogleFitState
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  @pragma('vm:prefer-inline')
  $GoogleFitStateCopyWith<GoogleFitState> get copyWith =>
      _$GoogleFitStateCopyWithImpl<GoogleFitState>(
          this as GoogleFitState, _$identity);

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is GoogleFitState &&
            (identical(other.error, error) || other.error == error) &&
            (identical(other.permissionGranted, permissionGranted) ||
                other.permissionGranted == permissionGranted) &&
            (identical(other.status, status) || other.status == status));
  }

  @override
  int get hashCode =>
      Object.hash(runtimeType, error, permissionGranted, status);

  @override
  String toString() {
    return 'GoogleFitState(error: $error, permissionGranted: $permissionGranted, status: $status)';
  }
}

/// @nodoc
abstract mixin class $GoogleFitStateCopyWith<$Res> {
  factory $GoogleFitStateCopyWith(
          GoogleFitState value, $Res Function(GoogleFitState) _then) =
      _$GoogleFitStateCopyWithImpl;
  @useResult
  $Res call({Failure? error, bool? permissionGranted, Statuses status});
}

/// @nodoc
class _$GoogleFitStateCopyWithImpl<$Res>
    implements $GoogleFitStateCopyWith<$Res> {
  _$GoogleFitStateCopyWithImpl(this._self, this._then);

  final GoogleFitState _self;
  final $Res Function(GoogleFitState) _then;

  /// Create a copy of GoogleFitState
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? error = freezed,
    Object? permissionGranted = freezed,
    Object? status = null,
  }) {
    return _then(_self.copyWith(
      error: freezed == error
          ? _self.error
          : error // ignore: cast_nullable_to_non_nullable
              as Failure?,
      permissionGranted: freezed == permissionGranted
          ? _self.permissionGranted
          : permissionGranted // ignore: cast_nullable_to_non_nullable
              as bool?,
      status: null == status
          ? _self.status
          : status // ignore: cast_nullable_to_non_nullable
              as Statuses,
    ));
  }
}

/// Adds pattern-matching-related methods to [GoogleFitState].
extension GoogleFitStatePatterns on GoogleFitState {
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
    TResult Function(_GoogleFitState value)? $default, {
    required TResult orElse(),
  }) {
    final _that = this;
    switch (_that) {
      case _GoogleFitState() when $default != null:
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
    TResult Function(_GoogleFitState value) $default,
  ) {
    final _that = this;
    switch (_that) {
      case _GoogleFitState():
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
    TResult? Function(_GoogleFitState value)? $default,
  ) {
    final _that = this;
    switch (_that) {
      case _GoogleFitState() when $default != null:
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
    TResult Function(Failure? error, bool? permissionGranted, Statuses status)?
        $default, {
    required TResult orElse(),
  }) {
    final _that = this;
    switch (_that) {
      case _GoogleFitState() when $default != null:
        return $default(_that.error, _that.permissionGranted, _that.status);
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
    TResult Function(Failure? error, bool? permissionGranted, Statuses status)
        $default,
  ) {
    final _that = this;
    switch (_that) {
      case _GoogleFitState():
        return $default(_that.error, _that.permissionGranted, _that.status);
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
    TResult? Function(Failure? error, bool? permissionGranted, Statuses status)?
        $default,
  ) {
    final _that = this;
    switch (_that) {
      case _GoogleFitState() when $default != null:
        return $default(_that.error, _that.permissionGranted, _that.status);
      case _:
        return null;
    }
  }
}

/// @nodoc

class _GoogleFitState extends GoogleFitState {
  const _GoogleFitState(
      {this.error, this.permissionGranted, this.status = Statuses.initial})
      : super._();

  @override
  final Failure? error;
  @override
  final bool? permissionGranted;
  @override
  @JsonKey()
  final Statuses status;

  /// Create a copy of GoogleFitState
  /// with the given fields replaced by the non-null parameter values.
  @override
  @JsonKey(includeFromJson: false, includeToJson: false)
  @pragma('vm:prefer-inline')
  _$GoogleFitStateCopyWith<_GoogleFitState> get copyWith =>
      __$GoogleFitStateCopyWithImpl<_GoogleFitState>(this, _$identity);

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _GoogleFitState &&
            (identical(other.error, error) || other.error == error) &&
            (identical(other.permissionGranted, permissionGranted) ||
                other.permissionGranted == permissionGranted) &&
            (identical(other.status, status) || other.status == status));
  }

  @override
  int get hashCode =>
      Object.hash(runtimeType, error, permissionGranted, status);

  @override
  String toString() {
    return 'GoogleFitState(error: $error, permissionGranted: $permissionGranted, status: $status)';
  }
}

/// @nodoc
abstract mixin class _$GoogleFitStateCopyWith<$Res>
    implements $GoogleFitStateCopyWith<$Res> {
  factory _$GoogleFitStateCopyWith(
          _GoogleFitState value, $Res Function(_GoogleFitState) _then) =
      __$GoogleFitStateCopyWithImpl;
  @override
  @useResult
  $Res call({Failure? error, bool? permissionGranted, Statuses status});
}

/// @nodoc
class __$GoogleFitStateCopyWithImpl<$Res>
    implements _$GoogleFitStateCopyWith<$Res> {
  __$GoogleFitStateCopyWithImpl(this._self, this._then);

  final _GoogleFitState _self;
  final $Res Function(_GoogleFitState) _then;

  /// Create a copy of GoogleFitState
  /// with the given fields replaced by the non-null parameter values.
  @override
  @pragma('vm:prefer-inline')
  $Res call({
    Object? error = freezed,
    Object? permissionGranted = freezed,
    Object? status = null,
  }) {
    return _then(_GoogleFitState(
      error: freezed == error
          ? _self.error
          : error // ignore: cast_nullable_to_non_nullable
              as Failure?,
      permissionGranted: freezed == permissionGranted
          ? _self.permissionGranted
          : permissionGranted // ignore: cast_nullable_to_non_nullable
              as bool?,
      status: null == status
          ? _self.status
          : status // ignore: cast_nullable_to_non_nullable
              as Statuses,
    ));
  }
}

// dart format on
