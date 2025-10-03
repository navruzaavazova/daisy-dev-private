// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'add_apple_event_bloc.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// dart format off
T _$identity<T>(T value) => value;

/// @nodoc
mixin _$AddAppleEventState {
  Statuses get status;
  String? get eventResult;
  Failure? get error;

  /// Create a copy of AddAppleEventState
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  @pragma('vm:prefer-inline')
  $AddAppleEventStateCopyWith<AddAppleEventState> get copyWith =>
      _$AddAppleEventStateCopyWithImpl<AddAppleEventState>(
          this as AddAppleEventState, _$identity);

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is AddAppleEventState &&
            (identical(other.status, status) || other.status == status) &&
            (identical(other.eventResult, eventResult) ||
                other.eventResult == eventResult) &&
            (identical(other.error, error) || other.error == error));
  }

  @override
  int get hashCode => Object.hash(runtimeType, status, eventResult, error);

  @override
  String toString() {
    return 'AddAppleEventState(status: $status, eventResult: $eventResult, error: $error)';
  }
}

/// @nodoc
abstract mixin class $AddAppleEventStateCopyWith<$Res> {
  factory $AddAppleEventStateCopyWith(
          AddAppleEventState value, $Res Function(AddAppleEventState) _then) =
      _$AddAppleEventStateCopyWithImpl;
  @useResult
  $Res call({Statuses status, String? eventResult, Failure? error});
}

/// @nodoc
class _$AddAppleEventStateCopyWithImpl<$Res>
    implements $AddAppleEventStateCopyWith<$Res> {
  _$AddAppleEventStateCopyWithImpl(this._self, this._then);

  final AddAppleEventState _self;
  final $Res Function(AddAppleEventState) _then;

  /// Create a copy of AddAppleEventState
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? status = null,
    Object? eventResult = freezed,
    Object? error = freezed,
  }) {
    return _then(_self.copyWith(
      status: null == status
          ? _self.status
          : status // ignore: cast_nullable_to_non_nullable
              as Statuses,
      eventResult: freezed == eventResult
          ? _self.eventResult
          : eventResult // ignore: cast_nullable_to_non_nullable
              as String?,
      error: freezed == error
          ? _self.error
          : error // ignore: cast_nullable_to_non_nullable
              as Failure?,
    ));
  }
}

/// Adds pattern-matching-related methods to [AddAppleEventState].
extension AddAppleEventStatePatterns on AddAppleEventState {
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
    TResult Function(_AddAppleEventState value)? $default, {
    required TResult orElse(),
  }) {
    final _that = this;
    switch (_that) {
      case _AddAppleEventState() when $default != null:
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
    TResult Function(_AddAppleEventState value) $default,
  ) {
    final _that = this;
    switch (_that) {
      case _AddAppleEventState():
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
    TResult? Function(_AddAppleEventState value)? $default,
  ) {
    final _that = this;
    switch (_that) {
      case _AddAppleEventState() when $default != null:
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
    TResult Function(Statuses status, String? eventResult, Failure? error)?
        $default, {
    required TResult orElse(),
  }) {
    final _that = this;
    switch (_that) {
      case _AddAppleEventState() when $default != null:
        return $default(_that.status, _that.eventResult, _that.error);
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
    TResult Function(Statuses status, String? eventResult, Failure? error)
        $default,
  ) {
    final _that = this;
    switch (_that) {
      case _AddAppleEventState():
        return $default(_that.status, _that.eventResult, _that.error);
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
    TResult? Function(Statuses status, String? eventResult, Failure? error)?
        $default,
  ) {
    final _that = this;
    switch (_that) {
      case _AddAppleEventState() when $default != null:
        return $default(_that.status, _that.eventResult, _that.error);
      case _:
        return null;
    }
  }
}

/// @nodoc

class _AddAppleEventState extends AddAppleEventState {
  const _AddAppleEventState(
      {this.status = Statuses.initial, this.eventResult, this.error})
      : super._();

  @override
  @JsonKey()
  final Statuses status;
  @override
  final String? eventResult;
  @override
  final Failure? error;

  /// Create a copy of AddAppleEventState
  /// with the given fields replaced by the non-null parameter values.
  @override
  @JsonKey(includeFromJson: false, includeToJson: false)
  @pragma('vm:prefer-inline')
  _$AddAppleEventStateCopyWith<_AddAppleEventState> get copyWith =>
      __$AddAppleEventStateCopyWithImpl<_AddAppleEventState>(this, _$identity);

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _AddAppleEventState &&
            (identical(other.status, status) || other.status == status) &&
            (identical(other.eventResult, eventResult) ||
                other.eventResult == eventResult) &&
            (identical(other.error, error) || other.error == error));
  }

  @override
  int get hashCode => Object.hash(runtimeType, status, eventResult, error);

  @override
  String toString() {
    return 'AddAppleEventState(status: $status, eventResult: $eventResult, error: $error)';
  }
}

/// @nodoc
abstract mixin class _$AddAppleEventStateCopyWith<$Res>
    implements $AddAppleEventStateCopyWith<$Res> {
  factory _$AddAppleEventStateCopyWith(
          _AddAppleEventState value, $Res Function(_AddAppleEventState) _then) =
      __$AddAppleEventStateCopyWithImpl;
  @override
  @useResult
  $Res call({Statuses status, String? eventResult, Failure? error});
}

/// @nodoc
class __$AddAppleEventStateCopyWithImpl<$Res>
    implements _$AddAppleEventStateCopyWith<$Res> {
  __$AddAppleEventStateCopyWithImpl(this._self, this._then);

  final _AddAppleEventState _self;
  final $Res Function(_AddAppleEventState) _then;

  /// Create a copy of AddAppleEventState
  /// with the given fields replaced by the non-null parameter values.
  @override
  @pragma('vm:prefer-inline')
  $Res call({
    Object? status = null,
    Object? eventResult = freezed,
    Object? error = freezed,
  }) {
    return _then(_AddAppleEventState(
      status: null == status
          ? _self.status
          : status // ignore: cast_nullable_to_non_nullable
              as Statuses,
      eventResult: freezed == eventResult
          ? _self.eventResult
          : eventResult // ignore: cast_nullable_to_non_nullable
              as String?,
      error: freezed == error
          ? _self.error
          : error // ignore: cast_nullable_to_non_nullable
              as Failure?,
    ));
  }
}

// dart format on
