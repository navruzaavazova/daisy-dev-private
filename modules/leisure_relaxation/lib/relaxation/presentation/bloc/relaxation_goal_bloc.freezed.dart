// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'relaxation_goal_bloc.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// dart format off
T _$identity<T>(T value) => value;

/// @nodoc
mixin _$RelaxationGoalState {
  Statuses get status;
  RelaxationGoalModel? get goal;
  String? get message;
  Failure? get error;

  /// Create a copy of RelaxationGoalState
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  @pragma('vm:prefer-inline')
  $RelaxationGoalStateCopyWith<RelaxationGoalState> get copyWith =>
      _$RelaxationGoalStateCopyWithImpl<RelaxationGoalState>(this as RelaxationGoalState, _$identity);

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is RelaxationGoalState &&
            (identical(other.status, status) || other.status == status) &&
            (identical(other.goal, goal) || other.goal == goal) &&
            (identical(other.message, message) || other.message == message) &&
            (identical(other.error, error) || other.error == error));
  }

  @override
  int get hashCode => Object.hash(runtimeType, status, goal, message, error);

  @override
  String toString() {
    return 'RelaxationGoalState(status: $status, goal: $goal, message: $message, error: $error)';
  }
}

/// @nodoc
abstract mixin class $RelaxationGoalStateCopyWith<$Res> {
  factory $RelaxationGoalStateCopyWith(RelaxationGoalState value, $Res Function(RelaxationGoalState) _then) =
      _$RelaxationGoalStateCopyWithImpl;
  @useResult
  $Res call({Statuses status, RelaxationGoalModel? goal, String? message, Failure? error});
}

/// @nodoc
class _$RelaxationGoalStateCopyWithImpl<$Res> implements $RelaxationGoalStateCopyWith<$Res> {
  _$RelaxationGoalStateCopyWithImpl(this._self, this._then);

  final RelaxationGoalState _self;
  final $Res Function(RelaxationGoalState) _then;

  /// Create a copy of RelaxationGoalState
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? status = null,
    Object? goal = freezed,
    Object? message = freezed,
    Object? error = freezed,
  }) {
    return _then(_self.copyWith(
      status: null == status
          ? _self.status
          : status // ignore: cast_nullable_to_non_nullable
              as Statuses,
      goal: freezed == goal
          ? _self.goal
          : goal // ignore: cast_nullable_to_non_nullable
              as RelaxationGoalModel?,
      message: freezed == message
          ? _self.message
          : message // ignore: cast_nullable_to_non_nullable
              as String?,
      error: freezed == error
          ? _self.error
          : error // ignore: cast_nullable_to_non_nullable
              as Failure?,
    ));
  }
}

/// Adds pattern-matching-related methods to [RelaxationGoalState].
extension RelaxationGoalStatePatterns on RelaxationGoalState {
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
    TResult Function(_RelaxationGoalState value)? $default, {
    required TResult orElse(),
  }) {
    final _that = this;
    switch (_that) {
      case _RelaxationGoalState() when $default != null:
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
    TResult Function(_RelaxationGoalState value) $default,
  ) {
    final _that = this;
    switch (_that) {
      case _RelaxationGoalState():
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
    TResult? Function(_RelaxationGoalState value)? $default,
  ) {
    final _that = this;
    switch (_that) {
      case _RelaxationGoalState() when $default != null:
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
    TResult Function(Statuses status, RelaxationGoalModel? goal, String? message, Failure? error)? $default, {
    required TResult orElse(),
  }) {
    final _that = this;
    switch (_that) {
      case _RelaxationGoalState() when $default != null:
        return $default(_that.status, _that.goal, _that.message, _that.error);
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
    TResult Function(Statuses status, RelaxationGoalModel? goal, String? message, Failure? error) $default,
  ) {
    final _that = this;
    switch (_that) {
      case _RelaxationGoalState():
        return $default(_that.status, _that.goal, _that.message, _that.error);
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
    TResult? Function(Statuses status, RelaxationGoalModel? goal, String? message, Failure? error)? $default,
  ) {
    final _that = this;
    switch (_that) {
      case _RelaxationGoalState() when $default != null:
        return $default(_that.status, _that.goal, _that.message, _that.error);
      case _:
        return null;
    }
  }
}

/// @nodoc

class _RelaxationGoalState extends RelaxationGoalState {
  const _RelaxationGoalState({this.status = Statuses.initial, this.goal, this.message, this.error}) : super._();

  @override
  @JsonKey()
  final Statuses status;
  @override
  final RelaxationGoalModel? goal;
  @override
  final String? message;
  @override
  final Failure? error;

  /// Create a copy of RelaxationGoalState
  /// with the given fields replaced by the non-null parameter values.
  @override
  @JsonKey(includeFromJson: false, includeToJson: false)
  @pragma('vm:prefer-inline')
  _$RelaxationGoalStateCopyWith<_RelaxationGoalState> get copyWith =>
      __$RelaxationGoalStateCopyWithImpl<_RelaxationGoalState>(this, _$identity);

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _RelaxationGoalState &&
            (identical(other.status, status) || other.status == status) &&
            (identical(other.goal, goal) || other.goal == goal) &&
            (identical(other.message, message) || other.message == message) &&
            (identical(other.error, error) || other.error == error));
  }

  @override
  int get hashCode => Object.hash(runtimeType, status, goal, message, error);

  @override
  String toString() {
    return 'RelaxationGoalState(status: $status, goal: $goal, message: $message, error: $error)';
  }
}

/// @nodoc
abstract mixin class _$RelaxationGoalStateCopyWith<$Res> implements $RelaxationGoalStateCopyWith<$Res> {
  factory _$RelaxationGoalStateCopyWith(_RelaxationGoalState value, $Res Function(_RelaxationGoalState) _then) =
      __$RelaxationGoalStateCopyWithImpl;
  @override
  @useResult
  $Res call({Statuses status, RelaxationGoalModel? goal, String? message, Failure? error});
}

/// @nodoc
class __$RelaxationGoalStateCopyWithImpl<$Res> implements _$RelaxationGoalStateCopyWith<$Res> {
  __$RelaxationGoalStateCopyWithImpl(this._self, this._then);

  final _RelaxationGoalState _self;
  final $Res Function(_RelaxationGoalState) _then;

  /// Create a copy of RelaxationGoalState
  /// with the given fields replaced by the non-null parameter values.
  @override
  @pragma('vm:prefer-inline')
  $Res call({
    Object? status = null,
    Object? goal = freezed,
    Object? message = freezed,
    Object? error = freezed,
  }) {
    return _then(_RelaxationGoalState(
      status: null == status
          ? _self.status
          : status // ignore: cast_nullable_to_non_nullable
              as Statuses,
      goal: freezed == goal
          ? _self.goal
          : goal // ignore: cast_nullable_to_non_nullable
              as RelaxationGoalModel?,
      message: freezed == message
          ? _self.message
          : message // ignore: cast_nullable_to_non_nullable
              as String?,
      error: freezed == error
          ? _self.error
          : error // ignore: cast_nullable_to_non_nullable
              as Failure?,
    ));
  }
}

// dart format on
