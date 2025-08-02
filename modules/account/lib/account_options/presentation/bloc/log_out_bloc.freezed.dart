// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'log_out_bloc.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// dart format off
T _$identity<T>(T value) => value;

/// @nodoc
mixin _$LogOutState {
  Failure? get error;
  Statuses get status;

  /// Create a copy of LogOutState
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  @pragma('vm:prefer-inline')
  $LogOutStateCopyWith<LogOutState> get copyWith =>
      _$LogOutStateCopyWithImpl<LogOutState>(this as LogOutState, _$identity);

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is LogOutState &&
            (identical(other.error, error) || other.error == error) &&
            (identical(other.status, status) || other.status == status));
  }

  @override
  int get hashCode => Object.hash(runtimeType, error, status);

  @override
  String toString() {
    return 'LogOutState(error: $error, status: $status)';
  }
}

/// @nodoc
abstract mixin class $LogOutStateCopyWith<$Res> {
  factory $LogOutStateCopyWith(
          LogOutState value, $Res Function(LogOutState) _then) =
      _$LogOutStateCopyWithImpl;
  @useResult
  $Res call({Failure? error, Statuses status});
}

/// @nodoc
class _$LogOutStateCopyWithImpl<$Res> implements $LogOutStateCopyWith<$Res> {
  _$LogOutStateCopyWithImpl(this._self, this._then);

  final LogOutState _self;
  final $Res Function(LogOutState) _then;

  /// Create a copy of LogOutState
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? error = freezed,
    Object? status = null,
  }) {
    return _then(_self.copyWith(
      error: freezed == error
          ? _self.error
          : error // ignore: cast_nullable_to_non_nullable
              as Failure?,
      status: null == status
          ? _self.status
          : status // ignore: cast_nullable_to_non_nullable
              as Statuses,
    ));
  }
}

/// Adds pattern-matching-related methods to [LogOutState].
extension LogOutStatePatterns on LogOutState {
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
    TResult Function(_LogOutState value)? $default, {
    required TResult orElse(),
  }) {
    final _that = this;
    switch (_that) {
      case _LogOutState() when $default != null:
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
    TResult Function(_LogOutState value) $default,
  ) {
    final _that = this;
    switch (_that) {
      case _LogOutState():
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
    TResult? Function(_LogOutState value)? $default,
  ) {
    final _that = this;
    switch (_that) {
      case _LogOutState() when $default != null:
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
    TResult Function(Failure? error, Statuses status)? $default, {
    required TResult orElse(),
  }) {
    final _that = this;
    switch (_that) {
      case _LogOutState() when $default != null:
        return $default(_that.error, _that.status);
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
    TResult Function(Failure? error, Statuses status) $default,
  ) {
    final _that = this;
    switch (_that) {
      case _LogOutState():
        return $default(_that.error, _that.status);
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
    TResult? Function(Failure? error, Statuses status)? $default,
  ) {
    final _that = this;
    switch (_that) {
      case _LogOutState() when $default != null:
        return $default(_that.error, _that.status);
      case _:
        return null;
    }
  }
}

/// @nodoc

class _LogOutState extends LogOutState {
  const _LogOutState({this.error, this.status = Statuses.initial}) : super._();

  @override
  final Failure? error;
  @override
  @JsonKey()
  final Statuses status;

  /// Create a copy of LogOutState
  /// with the given fields replaced by the non-null parameter values.
  @override
  @JsonKey(includeFromJson: false, includeToJson: false)
  @pragma('vm:prefer-inline')
  _$LogOutStateCopyWith<_LogOutState> get copyWith =>
      __$LogOutStateCopyWithImpl<_LogOutState>(this, _$identity);

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _LogOutState &&
            (identical(other.error, error) || other.error == error) &&
            (identical(other.status, status) || other.status == status));
  }

  @override
  int get hashCode => Object.hash(runtimeType, error, status);

  @override
  String toString() {
    return 'LogOutState(error: $error, status: $status)';
  }
}

/// @nodoc
abstract mixin class _$LogOutStateCopyWith<$Res>
    implements $LogOutStateCopyWith<$Res> {
  factory _$LogOutStateCopyWith(
          _LogOutState value, $Res Function(_LogOutState) _then) =
      __$LogOutStateCopyWithImpl;
  @override
  @useResult
  $Res call({Failure? error, Statuses status});
}

/// @nodoc
class __$LogOutStateCopyWithImpl<$Res> implements _$LogOutStateCopyWith<$Res> {
  __$LogOutStateCopyWithImpl(this._self, this._then);

  final _LogOutState _self;
  final $Res Function(_LogOutState) _then;

  /// Create a copy of LogOutState
  /// with the given fields replaced by the non-null parameter values.
  @override
  @pragma('vm:prefer-inline')
  $Res call({
    Object? error = freezed,
    Object? status = null,
  }) {
    return _then(_LogOutState(
      error: freezed == error
          ? _self.error
          : error // ignore: cast_nullable_to_non_nullable
              as Failure?,
      status: null == status
          ? _self.status
          : status // ignore: cast_nullable_to_non_nullable
              as Statuses,
    ));
  }
}

// dart format on
