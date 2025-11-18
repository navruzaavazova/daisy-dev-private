// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'apple_health_bloc.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// dart format off
T _$identity<T>(T value) => value;

/// @nodoc
mixin _$AppleHealthState {
  Failure? get error;
  bool? get permissionGranted;
  Statuses get status;

  /// Create a copy of AppleHealthState
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  @pragma('vm:prefer-inline')
  $AppleHealthStateCopyWith<AppleHealthState> get copyWith =>
      _$AppleHealthStateCopyWithImpl<AppleHealthState>(
          this as AppleHealthState, _$identity);

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is AppleHealthState &&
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
    return 'AppleHealthState(error: $error, permissionGranted: $permissionGranted, status: $status)';
  }
}

/// @nodoc
abstract mixin class $AppleHealthStateCopyWith<$Res> {
  factory $AppleHealthStateCopyWith(
          AppleHealthState value, $Res Function(AppleHealthState) _then) =
      _$AppleHealthStateCopyWithImpl;
  @useResult
  $Res call({Failure? error, bool? permissionGranted, Statuses status});
}

/// @nodoc
class _$AppleHealthStateCopyWithImpl<$Res>
    implements $AppleHealthStateCopyWith<$Res> {
  _$AppleHealthStateCopyWithImpl(this._self, this._then);

  final AppleHealthState _self;
  final $Res Function(AppleHealthState) _then;

  /// Create a copy of AppleHealthState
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

/// Adds pattern-matching-related methods to [AppleHealthState].
extension AppleHealthStatePatterns on AppleHealthState {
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
    TResult Function(_AppleHealthState value)? $default, {
    required TResult orElse(),
  }) {
    final _that = this;
    switch (_that) {
      case _AppleHealthState() when $default != null:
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
    TResult Function(_AppleHealthState value) $default,
  ) {
    final _that = this;
    switch (_that) {
      case _AppleHealthState():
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
    TResult? Function(_AppleHealthState value)? $default,
  ) {
    final _that = this;
    switch (_that) {
      case _AppleHealthState() when $default != null:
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
      case _AppleHealthState() when $default != null:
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
      case _AppleHealthState():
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
      case _AppleHealthState() when $default != null:
        return $default(_that.error, _that.permissionGranted, _that.status);
      case _:
        return null;
    }
  }
}

/// @nodoc

class _AppleHealthState extends AppleHealthState {
  const _AppleHealthState(
      {this.error, this.permissionGranted, this.status = Statuses.initial})
      : super._();

  @override
  final Failure? error;
  @override
  final bool? permissionGranted;
  @override
  @JsonKey()
  final Statuses status;

  /// Create a copy of AppleHealthState
  /// with the given fields replaced by the non-null parameter values.
  @override
  @JsonKey(includeFromJson: false, includeToJson: false)
  @pragma('vm:prefer-inline')
  _$AppleHealthStateCopyWith<_AppleHealthState> get copyWith =>
      __$AppleHealthStateCopyWithImpl<_AppleHealthState>(this, _$identity);

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _AppleHealthState &&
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
    return 'AppleHealthState(error: $error, permissionGranted: $permissionGranted, status: $status)';
  }
}

/// @nodoc
abstract mixin class _$AppleHealthStateCopyWith<$Res>
    implements $AppleHealthStateCopyWith<$Res> {
  factory _$AppleHealthStateCopyWith(
          _AppleHealthState value, $Res Function(_AppleHealthState) _then) =
      __$AppleHealthStateCopyWithImpl;
  @override
  @useResult
  $Res call({Failure? error, bool? permissionGranted, Statuses status});
}

/// @nodoc
class __$AppleHealthStateCopyWithImpl<$Res>
    implements _$AppleHealthStateCopyWith<$Res> {
  __$AppleHealthStateCopyWithImpl(this._self, this._then);

  final _AppleHealthState _self;
  final $Res Function(_AppleHealthState) _then;

  /// Create a copy of AppleHealthState
  /// with the given fields replaced by the non-null parameter values.
  @override
  @pragma('vm:prefer-inline')
  $Res call({
    Object? error = freezed,
    Object? permissionGranted = freezed,
    Object? status = null,
  }) {
    return _then(_AppleHealthState(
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
