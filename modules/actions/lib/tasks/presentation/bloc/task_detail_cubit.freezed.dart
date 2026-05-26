// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'task_detail_cubit.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// dart format off
T _$identity<T>(T value) => value;

/// @nodoc
mixin _$TaskDetailState {
  TaskModel get task;
  TaskDetailView get view;
  bool get submitting;
  Failure? get error;

  /// Create a copy of TaskDetailState
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  @pragma('vm:prefer-inline')
  $TaskDetailStateCopyWith<TaskDetailState> get copyWith =>
      _$TaskDetailStateCopyWithImpl<TaskDetailState>(
          this as TaskDetailState, _$identity);

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is TaskDetailState &&
            (identical(other.task, task) || other.task == task) &&
            (identical(other.view, view) || other.view == view) &&
            (identical(other.submitting, submitting) ||
                other.submitting == submitting) &&
            (identical(other.error, error) || other.error == error));
  }

  @override
  int get hashCode => Object.hash(runtimeType, task, view, submitting, error);

  @override
  String toString() {
    return 'TaskDetailState(task: $task, view: $view, submitting: $submitting, error: $error)';
  }
}

/// @nodoc
abstract mixin class $TaskDetailStateCopyWith<$Res> {
  factory $TaskDetailStateCopyWith(
          TaskDetailState value, $Res Function(TaskDetailState) _then) =
      _$TaskDetailStateCopyWithImpl;
  @useResult
  $Res call(
      {TaskModel task, TaskDetailView view, bool submitting, Failure? error});
}

/// @nodoc
class _$TaskDetailStateCopyWithImpl<$Res>
    implements $TaskDetailStateCopyWith<$Res> {
  _$TaskDetailStateCopyWithImpl(this._self, this._then);

  final TaskDetailState _self;
  final $Res Function(TaskDetailState) _then;

  /// Create a copy of TaskDetailState
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? task = null,
    Object? view = null,
    Object? submitting = null,
    Object? error = freezed,
  }) {
    return _then(_self.copyWith(
      task: null == task
          ? _self.task
          : task // ignore: cast_nullable_to_non_nullable
              as TaskModel,
      view: null == view
          ? _self.view
          : view // ignore: cast_nullable_to_non_nullable
              as TaskDetailView,
      submitting: null == submitting
          ? _self.submitting
          : submitting // ignore: cast_nullable_to_non_nullable
              as bool,
      error: freezed == error
          ? _self.error
          : error // ignore: cast_nullable_to_non_nullable
              as Failure?,
    ));
  }
}

/// Adds pattern-matching-related methods to [TaskDetailState].
extension TaskDetailStatePatterns on TaskDetailState {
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
    TResult Function(_TaskDetailState value)? $default, {
    required TResult orElse(),
  }) {
    final _that = this;
    switch (_that) {
      case _TaskDetailState() when $default != null:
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
    TResult Function(_TaskDetailState value) $default,
  ) {
    final _that = this;
    switch (_that) {
      case _TaskDetailState():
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
    TResult? Function(_TaskDetailState value)? $default,
  ) {
    final _that = this;
    switch (_that) {
      case _TaskDetailState() when $default != null:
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
    TResult Function(TaskModel task, TaskDetailView view, bool submitting,
            Failure? error)?
        $default, {
    required TResult orElse(),
  }) {
    final _that = this;
    switch (_that) {
      case _TaskDetailState() when $default != null:
        return $default(_that.task, _that.view, _that.submitting, _that.error);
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
    TResult Function(TaskModel task, TaskDetailView view, bool submitting,
            Failure? error)
        $default,
  ) {
    final _that = this;
    switch (_that) {
      case _TaskDetailState():
        return $default(_that.task, _that.view, _that.submitting, _that.error);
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
    TResult? Function(TaskModel task, TaskDetailView view, bool submitting,
            Failure? error)?
        $default,
  ) {
    final _that = this;
    switch (_that) {
      case _TaskDetailState() when $default != null:
        return $default(_that.task, _that.view, _that.submitting, _that.error);
      case _:
        return null;
    }
  }
}

/// @nodoc

class _TaskDetailState extends TaskDetailState {
  const _TaskDetailState(
      {required this.task,
      this.view = TaskDetailView.detail,
      this.submitting = false,
      this.error})
      : super._();

  @override
  final TaskModel task;
  @override
  @JsonKey()
  final TaskDetailView view;
  @override
  @JsonKey()
  final bool submitting;
  @override
  final Failure? error;

  /// Create a copy of TaskDetailState
  /// with the given fields replaced by the non-null parameter values.
  @override
  @JsonKey(includeFromJson: false, includeToJson: false)
  @pragma('vm:prefer-inline')
  _$TaskDetailStateCopyWith<_TaskDetailState> get copyWith =>
      __$TaskDetailStateCopyWithImpl<_TaskDetailState>(this, _$identity);

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _TaskDetailState &&
            (identical(other.task, task) || other.task == task) &&
            (identical(other.view, view) || other.view == view) &&
            (identical(other.submitting, submitting) ||
                other.submitting == submitting) &&
            (identical(other.error, error) || other.error == error));
  }

  @override
  int get hashCode => Object.hash(runtimeType, task, view, submitting, error);

  @override
  String toString() {
    return 'TaskDetailState(task: $task, view: $view, submitting: $submitting, error: $error)';
  }
}

/// @nodoc
abstract mixin class _$TaskDetailStateCopyWith<$Res>
    implements $TaskDetailStateCopyWith<$Res> {
  factory _$TaskDetailStateCopyWith(
          _TaskDetailState value, $Res Function(_TaskDetailState) _then) =
      __$TaskDetailStateCopyWithImpl;
  @override
  @useResult
  $Res call(
      {TaskModel task, TaskDetailView view, bool submitting, Failure? error});
}

/// @nodoc
class __$TaskDetailStateCopyWithImpl<$Res>
    implements _$TaskDetailStateCopyWith<$Res> {
  __$TaskDetailStateCopyWithImpl(this._self, this._then);

  final _TaskDetailState _self;
  final $Res Function(_TaskDetailState) _then;

  /// Create a copy of TaskDetailState
  /// with the given fields replaced by the non-null parameter values.
  @override
  @pragma('vm:prefer-inline')
  $Res call({
    Object? task = null,
    Object? view = null,
    Object? submitting = null,
    Object? error = freezed,
  }) {
    return _then(_TaskDetailState(
      task: null == task
          ? _self.task
          : task // ignore: cast_nullable_to_non_nullable
              as TaskModel,
      view: null == view
          ? _self.view
          : view // ignore: cast_nullable_to_non_nullable
              as TaskDetailView,
      submitting: null == submitting
          ? _self.submitting
          : submitting // ignore: cast_nullable_to_non_nullable
              as bool,
      error: freezed == error
          ? _self.error
          : error // ignore: cast_nullable_to_non_nullable
              as Failure?,
    ));
  }
}

// dart format on
