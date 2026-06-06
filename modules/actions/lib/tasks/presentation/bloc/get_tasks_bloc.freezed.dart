// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'get_tasks_bloc.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// dart format off
T _$identity<T>(T value) => value;

/// @nodoc
mixin _$GetTasksState {
  Statuses get status;
  TasksListModel? get tasks;
  Failure?
      get error; // Bumped whenever a complete/delete mutation succeeds, so the host can
// refetch dependent data (e.g. the week stats bars) without coupling this
// bloc to the stats cubit.
  int get statsDirtyTick;

  /// Create a copy of GetTasksState
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  @pragma('vm:prefer-inline')
  $GetTasksStateCopyWith<GetTasksState> get copyWith =>
      _$GetTasksStateCopyWithImpl<GetTasksState>(
          this as GetTasksState, _$identity);

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is GetTasksState &&
            (identical(other.status, status) || other.status == status) &&
            (identical(other.tasks, tasks) || other.tasks == tasks) &&
            (identical(other.error, error) || other.error == error) &&
            (identical(other.statsDirtyTick, statsDirtyTick) ||
                other.statsDirtyTick == statsDirtyTick));
  }

  @override
  int get hashCode =>
      Object.hash(runtimeType, status, tasks, error, statsDirtyTick);

  @override
  String toString() {
    return 'GetTasksState(status: $status, tasks: $tasks, error: $error, statsDirtyTick: $statsDirtyTick)';
  }
}

/// @nodoc
abstract mixin class $GetTasksStateCopyWith<$Res> {
  factory $GetTasksStateCopyWith(
          GetTasksState value, $Res Function(GetTasksState) _then) =
      _$GetTasksStateCopyWithImpl;
  @useResult
  $Res call(
      {Statuses status,
      TasksListModel? tasks,
      Failure? error,
      int statsDirtyTick});
}

/// @nodoc
class _$GetTasksStateCopyWithImpl<$Res>
    implements $GetTasksStateCopyWith<$Res> {
  _$GetTasksStateCopyWithImpl(this._self, this._then);

  final GetTasksState _self;
  final $Res Function(GetTasksState) _then;

  /// Create a copy of GetTasksState
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? status = null,
    Object? tasks = freezed,
    Object? error = freezed,
    Object? statsDirtyTick = null,
  }) {
    return _then(_self.copyWith(
      status: null == status
          ? _self.status
          : status // ignore: cast_nullable_to_non_nullable
              as Statuses,
      tasks: freezed == tasks
          ? _self.tasks
          : tasks // ignore: cast_nullable_to_non_nullable
              as TasksListModel?,
      error: freezed == error
          ? _self.error
          : error // ignore: cast_nullable_to_non_nullable
              as Failure?,
      statsDirtyTick: null == statsDirtyTick
          ? _self.statsDirtyTick
          : statsDirtyTick // ignore: cast_nullable_to_non_nullable
              as int,
    ));
  }
}

/// Adds pattern-matching-related methods to [GetTasksState].
extension GetTasksStatePatterns on GetTasksState {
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
    TResult Function(_GetTasksState value)? $default, {
    required TResult orElse(),
  }) {
    final _that = this;
    switch (_that) {
      case _GetTasksState() when $default != null:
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
    TResult Function(_GetTasksState value) $default,
  ) {
    final _that = this;
    switch (_that) {
      case _GetTasksState():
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
    TResult? Function(_GetTasksState value)? $default,
  ) {
    final _that = this;
    switch (_that) {
      case _GetTasksState() when $default != null:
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
    TResult Function(Statuses status, TasksListModel? tasks, Failure? error,
            int statsDirtyTick)?
        $default, {
    required TResult orElse(),
  }) {
    final _that = this;
    switch (_that) {
      case _GetTasksState() when $default != null:
        return $default(
            _that.status, _that.tasks, _that.error, _that.statsDirtyTick);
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
    TResult Function(Statuses status, TasksListModel? tasks, Failure? error,
            int statsDirtyTick)
        $default,
  ) {
    final _that = this;
    switch (_that) {
      case _GetTasksState():
        return $default(
            _that.status, _that.tasks, _that.error, _that.statsDirtyTick);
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
    TResult? Function(Statuses status, TasksListModel? tasks, Failure? error,
            int statsDirtyTick)?
        $default,
  ) {
    final _that = this;
    switch (_that) {
      case _GetTasksState() when $default != null:
        return $default(
            _that.status, _that.tasks, _that.error, _that.statsDirtyTick);
      case _:
        return null;
    }
  }
}

/// @nodoc

class _GetTasksState extends GetTasksState {
  const _GetTasksState(
      {this.status = Statuses.initial,
      this.tasks,
      this.error,
      this.statsDirtyTick = 0})
      : super._();

  @override
  @JsonKey()
  final Statuses status;
  @override
  final TasksListModel? tasks;
  @override
  final Failure? error;
// Bumped whenever a complete/delete mutation succeeds, so the host can
// refetch dependent data (e.g. the week stats bars) without coupling this
// bloc to the stats cubit.
  @override
  @JsonKey()
  final int statsDirtyTick;

  /// Create a copy of GetTasksState
  /// with the given fields replaced by the non-null parameter values.
  @override
  @JsonKey(includeFromJson: false, includeToJson: false)
  @pragma('vm:prefer-inline')
  _$GetTasksStateCopyWith<_GetTasksState> get copyWith =>
      __$GetTasksStateCopyWithImpl<_GetTasksState>(this, _$identity);

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _GetTasksState &&
            (identical(other.status, status) || other.status == status) &&
            (identical(other.tasks, tasks) || other.tasks == tasks) &&
            (identical(other.error, error) || other.error == error) &&
            (identical(other.statsDirtyTick, statsDirtyTick) ||
                other.statsDirtyTick == statsDirtyTick));
  }

  @override
  int get hashCode =>
      Object.hash(runtimeType, status, tasks, error, statsDirtyTick);

  @override
  String toString() {
    return 'GetTasksState(status: $status, tasks: $tasks, error: $error, statsDirtyTick: $statsDirtyTick)';
  }
}

/// @nodoc
abstract mixin class _$GetTasksStateCopyWith<$Res>
    implements $GetTasksStateCopyWith<$Res> {
  factory _$GetTasksStateCopyWith(
          _GetTasksState value, $Res Function(_GetTasksState) _then) =
      __$GetTasksStateCopyWithImpl;
  @override
  @useResult
  $Res call(
      {Statuses status,
      TasksListModel? tasks,
      Failure? error,
      int statsDirtyTick});
}

/// @nodoc
class __$GetTasksStateCopyWithImpl<$Res>
    implements _$GetTasksStateCopyWith<$Res> {
  __$GetTasksStateCopyWithImpl(this._self, this._then);

  final _GetTasksState _self;
  final $Res Function(_GetTasksState) _then;

  /// Create a copy of GetTasksState
  /// with the given fields replaced by the non-null parameter values.
  @override
  @pragma('vm:prefer-inline')
  $Res call({
    Object? status = null,
    Object? tasks = freezed,
    Object? error = freezed,
    Object? statsDirtyTick = null,
  }) {
    return _then(_GetTasksState(
      status: null == status
          ? _self.status
          : status // ignore: cast_nullable_to_non_nullable
              as Statuses,
      tasks: freezed == tasks
          ? _self.tasks
          : tasks // ignore: cast_nullable_to_non_nullable
              as TasksListModel?,
      error: freezed == error
          ? _self.error
          : error // ignore: cast_nullable_to_non_nullable
              as Failure?,
      statsDirtyTick: null == statsDirtyTick
          ? _self.statsDirtyTick
          : statsDirtyTick // ignore: cast_nullable_to_non_nullable
              as int,
    ));
  }
}

// dart format on
