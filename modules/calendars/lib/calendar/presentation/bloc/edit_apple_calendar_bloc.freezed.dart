// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'edit_apple_calendar_bloc.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// dart format off
T _$identity<T>(T value) => value;

/// @nodoc
mixin _$EditAppleCalendarState {
  Statuses get editStatus;
  Statuses get deleteStatus;
  String? get eventResult;
  Failure? get error;

  /// Create a copy of EditAppleCalendarState
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  @pragma('vm:prefer-inline')
  $EditAppleCalendarStateCopyWith<EditAppleCalendarState> get copyWith =>
      _$EditAppleCalendarStateCopyWithImpl<EditAppleCalendarState>(
          this as EditAppleCalendarState, _$identity);

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is EditAppleCalendarState &&
            (identical(other.editStatus, editStatus) ||
                other.editStatus == editStatus) &&
            (identical(other.deleteStatus, deleteStatus) ||
                other.deleteStatus == deleteStatus) &&
            (identical(other.eventResult, eventResult) ||
                other.eventResult == eventResult) &&
            (identical(other.error, error) || other.error == error));
  }

  @override
  int get hashCode =>
      Object.hash(runtimeType, editStatus, deleteStatus, eventResult, error);

  @override
  String toString() {
    return 'EditAppleCalendarState(editStatus: $editStatus, deleteStatus: $deleteStatus, eventResult: $eventResult, error: $error)';
  }
}

/// @nodoc
abstract mixin class $EditAppleCalendarStateCopyWith<$Res> {
  factory $EditAppleCalendarStateCopyWith(EditAppleCalendarState value,
          $Res Function(EditAppleCalendarState) _then) =
      _$EditAppleCalendarStateCopyWithImpl;
  @useResult
  $Res call(
      {Statuses editStatus,
      Statuses deleteStatus,
      String? eventResult,
      Failure? error});
}

/// @nodoc
class _$EditAppleCalendarStateCopyWithImpl<$Res>
    implements $EditAppleCalendarStateCopyWith<$Res> {
  _$EditAppleCalendarStateCopyWithImpl(this._self, this._then);

  final EditAppleCalendarState _self;
  final $Res Function(EditAppleCalendarState) _then;

  /// Create a copy of EditAppleCalendarState
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? editStatus = null,
    Object? deleteStatus = null,
    Object? eventResult = freezed,
    Object? error = freezed,
  }) {
    return _then(_self.copyWith(
      editStatus: null == editStatus
          ? _self.editStatus
          : editStatus // ignore: cast_nullable_to_non_nullable
              as Statuses,
      deleteStatus: null == deleteStatus
          ? _self.deleteStatus
          : deleteStatus // ignore: cast_nullable_to_non_nullable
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

/// Adds pattern-matching-related methods to [EditAppleCalendarState].
extension EditAppleCalendarStatePatterns on EditAppleCalendarState {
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
    TResult Function(_EditAppleCalendarState value)? $default, {
    required TResult orElse(),
  }) {
    final _that = this;
    switch (_that) {
      case _EditAppleCalendarState() when $default != null:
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
    TResult Function(_EditAppleCalendarState value) $default,
  ) {
    final _that = this;
    switch (_that) {
      case _EditAppleCalendarState():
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
    TResult? Function(_EditAppleCalendarState value)? $default,
  ) {
    final _that = this;
    switch (_that) {
      case _EditAppleCalendarState() when $default != null:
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
    TResult Function(Statuses editStatus, Statuses deleteStatus,
            String? eventResult, Failure? error)?
        $default, {
    required TResult orElse(),
  }) {
    final _that = this;
    switch (_that) {
      case _EditAppleCalendarState() when $default != null:
        return $default(_that.editStatus, _that.deleteStatus, _that.eventResult,
            _that.error);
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
    TResult Function(Statuses editStatus, Statuses deleteStatus,
            String? eventResult, Failure? error)
        $default,
  ) {
    final _that = this;
    switch (_that) {
      case _EditAppleCalendarState():
        return $default(_that.editStatus, _that.deleteStatus, _that.eventResult,
            _that.error);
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
    TResult? Function(Statuses editStatus, Statuses deleteStatus,
            String? eventResult, Failure? error)?
        $default,
  ) {
    final _that = this;
    switch (_that) {
      case _EditAppleCalendarState() when $default != null:
        return $default(_that.editStatus, _that.deleteStatus, _that.eventResult,
            _that.error);
      case _:
        return null;
    }
  }
}

/// @nodoc

class _EditAppleCalendarState extends EditAppleCalendarState {
  const _EditAppleCalendarState(
      {this.editStatus = Statuses.initial,
      this.deleteStatus = Statuses.initial,
      this.eventResult,
      this.error})
      : super._();

  @override
  @JsonKey()
  final Statuses editStatus;
  @override
  @JsonKey()
  final Statuses deleteStatus;
  @override
  final String? eventResult;
  @override
  final Failure? error;

  /// Create a copy of EditAppleCalendarState
  /// with the given fields replaced by the non-null parameter values.
  @override
  @JsonKey(includeFromJson: false, includeToJson: false)
  @pragma('vm:prefer-inline')
  _$EditAppleCalendarStateCopyWith<_EditAppleCalendarState> get copyWith =>
      __$EditAppleCalendarStateCopyWithImpl<_EditAppleCalendarState>(
          this, _$identity);

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _EditAppleCalendarState &&
            (identical(other.editStatus, editStatus) ||
                other.editStatus == editStatus) &&
            (identical(other.deleteStatus, deleteStatus) ||
                other.deleteStatus == deleteStatus) &&
            (identical(other.eventResult, eventResult) ||
                other.eventResult == eventResult) &&
            (identical(other.error, error) || other.error == error));
  }

  @override
  int get hashCode =>
      Object.hash(runtimeType, editStatus, deleteStatus, eventResult, error);

  @override
  String toString() {
    return 'EditAppleCalendarState(editStatus: $editStatus, deleteStatus: $deleteStatus, eventResult: $eventResult, error: $error)';
  }
}

/// @nodoc
abstract mixin class _$EditAppleCalendarStateCopyWith<$Res>
    implements $EditAppleCalendarStateCopyWith<$Res> {
  factory _$EditAppleCalendarStateCopyWith(_EditAppleCalendarState value,
          $Res Function(_EditAppleCalendarState) _then) =
      __$EditAppleCalendarStateCopyWithImpl;
  @override
  @useResult
  $Res call(
      {Statuses editStatus,
      Statuses deleteStatus,
      String? eventResult,
      Failure? error});
}

/// @nodoc
class __$EditAppleCalendarStateCopyWithImpl<$Res>
    implements _$EditAppleCalendarStateCopyWith<$Res> {
  __$EditAppleCalendarStateCopyWithImpl(this._self, this._then);

  final _EditAppleCalendarState _self;
  final $Res Function(_EditAppleCalendarState) _then;

  /// Create a copy of EditAppleCalendarState
  /// with the given fields replaced by the non-null parameter values.
  @override
  @pragma('vm:prefer-inline')
  $Res call({
    Object? editStatus = null,
    Object? deleteStatus = null,
    Object? eventResult = freezed,
    Object? error = freezed,
  }) {
    return _then(_EditAppleCalendarState(
      editStatus: null == editStatus
          ? _self.editStatus
          : editStatus // ignore: cast_nullable_to_non_nullable
              as Statuses,
      deleteStatus: null == deleteStatus
          ? _self.deleteStatus
          : deleteStatus // ignore: cast_nullable_to_non_nullable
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
