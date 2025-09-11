// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'edit_remove_event_bloc.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// dart format off
T _$identity<T>(T value) => value;

/// @nodoc
mixin _$EditRemoveEventState {
  Statuses get editStatus;
  EventResponseModel? get eventModel;
  Statuses get deleteStatus;
  DateTime? get startDate;
  DateTime? get endDate;
  Failure? get error;

  /// Create a copy of EditRemoveEventState
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  @pragma('vm:prefer-inline')
  $EditRemoveEventStateCopyWith<EditRemoveEventState> get copyWith =>
      _$EditRemoveEventStateCopyWithImpl<EditRemoveEventState>(
          this as EditRemoveEventState, _$identity);

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is EditRemoveEventState &&
            (identical(other.editStatus, editStatus) ||
                other.editStatus == editStatus) &&
            (identical(other.eventModel, eventModel) ||
                other.eventModel == eventModel) &&
            (identical(other.deleteStatus, deleteStatus) ||
                other.deleteStatus == deleteStatus) &&
            (identical(other.startDate, startDate) ||
                other.startDate == startDate) &&
            (identical(other.endDate, endDate) || other.endDate == endDate) &&
            (identical(other.error, error) || other.error == error));
  }

  @override
  int get hashCode => Object.hash(runtimeType, editStatus, eventModel,
      deleteStatus, startDate, endDate, error);

  @override
  String toString() {
    return 'EditRemoveEventState(editStatus: $editStatus, eventModel: $eventModel, deleteStatus: $deleteStatus, startDate: $startDate, endDate: $endDate, error: $error)';
  }
}

/// @nodoc
abstract mixin class $EditRemoveEventStateCopyWith<$Res> {
  factory $EditRemoveEventStateCopyWith(EditRemoveEventState value,
          $Res Function(EditRemoveEventState) _then) =
      _$EditRemoveEventStateCopyWithImpl;
  @useResult
  $Res call(
      {Statuses editStatus,
      EventResponseModel? eventModel,
      Statuses deleteStatus,
      DateTime? startDate,
      DateTime? endDate,
      Failure? error});
}

/// @nodoc
class _$EditRemoveEventStateCopyWithImpl<$Res>
    implements $EditRemoveEventStateCopyWith<$Res> {
  _$EditRemoveEventStateCopyWithImpl(this._self, this._then);

  final EditRemoveEventState _self;
  final $Res Function(EditRemoveEventState) _then;

  /// Create a copy of EditRemoveEventState
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? editStatus = null,
    Object? eventModel = freezed,
    Object? deleteStatus = null,
    Object? startDate = freezed,
    Object? endDate = freezed,
    Object? error = freezed,
  }) {
    return _then(_self.copyWith(
      editStatus: null == editStatus
          ? _self.editStatus
          : editStatus // ignore: cast_nullable_to_non_nullable
              as Statuses,
      eventModel: freezed == eventModel
          ? _self.eventModel
          : eventModel // ignore: cast_nullable_to_non_nullable
              as EventResponseModel?,
      deleteStatus: null == deleteStatus
          ? _self.deleteStatus
          : deleteStatus // ignore: cast_nullable_to_non_nullable
              as Statuses,
      startDate: freezed == startDate
          ? _self.startDate
          : startDate // ignore: cast_nullable_to_non_nullable
              as DateTime?,
      endDate: freezed == endDate
          ? _self.endDate
          : endDate // ignore: cast_nullable_to_non_nullable
              as DateTime?,
      error: freezed == error
          ? _self.error
          : error // ignore: cast_nullable_to_non_nullable
              as Failure?,
    ));
  }
}

/// Adds pattern-matching-related methods to [EditRemoveEventState].
extension EditRemoveEventStatePatterns on EditRemoveEventState {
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
    TResult Function(_EditRemoveEventState value)? $default, {
    required TResult orElse(),
  }) {
    final _that = this;
    switch (_that) {
      case _EditRemoveEventState() when $default != null:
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
    TResult Function(_EditRemoveEventState value) $default,
  ) {
    final _that = this;
    switch (_that) {
      case _EditRemoveEventState():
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
    TResult? Function(_EditRemoveEventState value)? $default,
  ) {
    final _that = this;
    switch (_that) {
      case _EditRemoveEventState() when $default != null:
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
            Statuses editStatus,
            EventResponseModel? eventModel,
            Statuses deleteStatus,
            DateTime? startDate,
            DateTime? endDate,
            Failure? error)?
        $default, {
    required TResult orElse(),
  }) {
    final _that = this;
    switch (_that) {
      case _EditRemoveEventState() when $default != null:
        return $default(_that.editStatus, _that.eventModel, _that.deleteStatus,
            _that.startDate, _that.endDate, _that.error);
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
            Statuses editStatus,
            EventResponseModel? eventModel,
            Statuses deleteStatus,
            DateTime? startDate,
            DateTime? endDate,
            Failure? error)
        $default,
  ) {
    final _that = this;
    switch (_that) {
      case _EditRemoveEventState():
        return $default(_that.editStatus, _that.eventModel, _that.deleteStatus,
            _that.startDate, _that.endDate, _that.error);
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
            Statuses editStatus,
            EventResponseModel? eventModel,
            Statuses deleteStatus,
            DateTime? startDate,
            DateTime? endDate,
            Failure? error)?
        $default,
  ) {
    final _that = this;
    switch (_that) {
      case _EditRemoveEventState() when $default != null:
        return $default(_that.editStatus, _that.eventModel, _that.deleteStatus,
            _that.startDate, _that.endDate, _that.error);
      case _:
        return null;
    }
  }
}

/// @nodoc

class _EditRemoveEventState extends EditRemoveEventState {
  const _EditRemoveEventState(
      {this.editStatus = Statuses.initial,
      this.eventModel,
      this.deleteStatus = Statuses.initial,
      this.startDate,
      this.endDate,
      this.error})
      : super._();

  @override
  @JsonKey()
  final Statuses editStatus;
  @override
  final EventResponseModel? eventModel;
  @override
  @JsonKey()
  final Statuses deleteStatus;
  @override
  final DateTime? startDate;
  @override
  final DateTime? endDate;
  @override
  final Failure? error;

  /// Create a copy of EditRemoveEventState
  /// with the given fields replaced by the non-null parameter values.
  @override
  @JsonKey(includeFromJson: false, includeToJson: false)
  @pragma('vm:prefer-inline')
  _$EditRemoveEventStateCopyWith<_EditRemoveEventState> get copyWith =>
      __$EditRemoveEventStateCopyWithImpl<_EditRemoveEventState>(
          this, _$identity);

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _EditRemoveEventState &&
            (identical(other.editStatus, editStatus) ||
                other.editStatus == editStatus) &&
            (identical(other.eventModel, eventModel) ||
                other.eventModel == eventModel) &&
            (identical(other.deleteStatus, deleteStatus) ||
                other.deleteStatus == deleteStatus) &&
            (identical(other.startDate, startDate) ||
                other.startDate == startDate) &&
            (identical(other.endDate, endDate) || other.endDate == endDate) &&
            (identical(other.error, error) || other.error == error));
  }

  @override
  int get hashCode => Object.hash(runtimeType, editStatus, eventModel,
      deleteStatus, startDate, endDate, error);

  @override
  String toString() {
    return 'EditRemoveEventState(editStatus: $editStatus, eventModel: $eventModel, deleteStatus: $deleteStatus, startDate: $startDate, endDate: $endDate, error: $error)';
  }
}

/// @nodoc
abstract mixin class _$EditRemoveEventStateCopyWith<$Res>
    implements $EditRemoveEventStateCopyWith<$Res> {
  factory _$EditRemoveEventStateCopyWith(_EditRemoveEventState value,
          $Res Function(_EditRemoveEventState) _then) =
      __$EditRemoveEventStateCopyWithImpl;
  @override
  @useResult
  $Res call(
      {Statuses editStatus,
      EventResponseModel? eventModel,
      Statuses deleteStatus,
      DateTime? startDate,
      DateTime? endDate,
      Failure? error});
}

/// @nodoc
class __$EditRemoveEventStateCopyWithImpl<$Res>
    implements _$EditRemoveEventStateCopyWith<$Res> {
  __$EditRemoveEventStateCopyWithImpl(this._self, this._then);

  final _EditRemoveEventState _self;
  final $Res Function(_EditRemoveEventState) _then;

  /// Create a copy of EditRemoveEventState
  /// with the given fields replaced by the non-null parameter values.
  @override
  @pragma('vm:prefer-inline')
  $Res call({
    Object? editStatus = null,
    Object? eventModel = freezed,
    Object? deleteStatus = null,
    Object? startDate = freezed,
    Object? endDate = freezed,
    Object? error = freezed,
  }) {
    return _then(_EditRemoveEventState(
      editStatus: null == editStatus
          ? _self.editStatus
          : editStatus // ignore: cast_nullable_to_non_nullable
              as Statuses,
      eventModel: freezed == eventModel
          ? _self.eventModel
          : eventModel // ignore: cast_nullable_to_non_nullable
              as EventResponseModel?,
      deleteStatus: null == deleteStatus
          ? _self.deleteStatus
          : deleteStatus // ignore: cast_nullable_to_non_nullable
              as Statuses,
      startDate: freezed == startDate
          ? _self.startDate
          : startDate // ignore: cast_nullable_to_non_nullable
              as DateTime?,
      endDate: freezed == endDate
          ? _self.endDate
          : endDate // ignore: cast_nullable_to_non_nullable
              as DateTime?,
      error: freezed == error
          ? _self.error
          : error // ignore: cast_nullable_to_non_nullable
              as Failure?,
    ));
  }
}

// dart format on
