// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'edit_activity_bloc.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// dart format off
T _$identity<T>(T value) => value;

/// @nodoc
mixin _$EditActivityState {
  Statuses get editStatus;
  ActivityResponseModel? get activities;
  Statuses get deleteStatus;
  DateTime? get startDate;
  DateTime? get endDate;
  List<String>? get eventError;
  Failure? get error;

  /// Create a copy of EditActivityState
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  @pragma('vm:prefer-inline')
  $EditActivityStateCopyWith<EditActivityState> get copyWith =>
      _$EditActivityStateCopyWithImpl<EditActivityState>(
          this as EditActivityState, _$identity);

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is EditActivityState &&
            (identical(other.editStatus, editStatus) ||
                other.editStatus == editStatus) &&
            (identical(other.activities, activities) ||
                other.activities == activities) &&
            (identical(other.deleteStatus, deleteStatus) ||
                other.deleteStatus == deleteStatus) &&
            (identical(other.startDate, startDate) ||
                other.startDate == startDate) &&
            (identical(other.endDate, endDate) || other.endDate == endDate) &&
            const DeepCollectionEquality()
                .equals(other.eventError, eventError) &&
            (identical(other.error, error) || other.error == error));
  }

  @override
  int get hashCode => Object.hash(
      runtimeType,
      editStatus,
      activities,
      deleteStatus,
      startDate,
      endDate,
      const DeepCollectionEquality().hash(eventError),
      error);

  @override
  String toString() {
    return 'EditActivityState(editStatus: $editStatus, activities: $activities, deleteStatus: $deleteStatus, startDate: $startDate, endDate: $endDate, eventError: $eventError, error: $error)';
  }
}

/// @nodoc
abstract mixin class $EditActivityStateCopyWith<$Res> {
  factory $EditActivityStateCopyWith(
          EditActivityState value, $Res Function(EditActivityState) _then) =
      _$EditActivityStateCopyWithImpl;
  @useResult
  $Res call(
      {Statuses editStatus,
      ActivityResponseModel? activities,
      Statuses deleteStatus,
      DateTime? startDate,
      DateTime? endDate,
      List<String>? eventError,
      Failure? error});
}

/// @nodoc
class _$EditActivityStateCopyWithImpl<$Res>
    implements $EditActivityStateCopyWith<$Res> {
  _$EditActivityStateCopyWithImpl(this._self, this._then);

  final EditActivityState _self;
  final $Res Function(EditActivityState) _then;

  /// Create a copy of EditActivityState
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? editStatus = null,
    Object? activities = freezed,
    Object? deleteStatus = null,
    Object? startDate = freezed,
    Object? endDate = freezed,
    Object? eventError = freezed,
    Object? error = freezed,
  }) {
    return _then(_self.copyWith(
      editStatus: null == editStatus
          ? _self.editStatus
          : editStatus // ignore: cast_nullable_to_non_nullable
              as Statuses,
      activities: freezed == activities
          ? _self.activities
          : activities // ignore: cast_nullable_to_non_nullable
              as ActivityResponseModel?,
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
      eventError: freezed == eventError
          ? _self.eventError
          : eventError // ignore: cast_nullable_to_non_nullable
              as List<String>?,
      error: freezed == error
          ? _self.error
          : error // ignore: cast_nullable_to_non_nullable
              as Failure?,
    ));
  }
}

/// Adds pattern-matching-related methods to [EditActivityState].
extension EditActivityStatePatterns on EditActivityState {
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
    TResult Function(_EditActivityState value)? $default, {
    required TResult orElse(),
  }) {
    final _that = this;
    switch (_that) {
      case _EditActivityState() when $default != null:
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
    TResult Function(_EditActivityState value) $default,
  ) {
    final _that = this;
    switch (_that) {
      case _EditActivityState():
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
    TResult? Function(_EditActivityState value)? $default,
  ) {
    final _that = this;
    switch (_that) {
      case _EditActivityState() when $default != null:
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
            ActivityResponseModel? activities,
            Statuses deleteStatus,
            DateTime? startDate,
            DateTime? endDate,
            List<String>? eventError,
            Failure? error)?
        $default, {
    required TResult orElse(),
  }) {
    final _that = this;
    switch (_that) {
      case _EditActivityState() when $default != null:
        return $default(_that.editStatus, _that.activities, _that.deleteStatus,
            _that.startDate, _that.endDate, _that.eventError, _that.error);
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
            ActivityResponseModel? activities,
            Statuses deleteStatus,
            DateTime? startDate,
            DateTime? endDate,
            List<String>? eventError,
            Failure? error)
        $default,
  ) {
    final _that = this;
    switch (_that) {
      case _EditActivityState():
        return $default(_that.editStatus, _that.activities, _that.deleteStatus,
            _that.startDate, _that.endDate, _that.eventError, _that.error);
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
            ActivityResponseModel? activities,
            Statuses deleteStatus,
            DateTime? startDate,
            DateTime? endDate,
            List<String>? eventError,
            Failure? error)?
        $default,
  ) {
    final _that = this;
    switch (_that) {
      case _EditActivityState() when $default != null:
        return $default(_that.editStatus, _that.activities, _that.deleteStatus,
            _that.startDate, _that.endDate, _that.eventError, _that.error);
      case _:
        return null;
    }
  }
}

/// @nodoc

class _EditActivityState extends EditActivityState {
  const _EditActivityState(
      {this.editStatus = Statuses.initial,
      this.activities,
      this.deleteStatus = Statuses.initial,
      this.startDate,
      this.endDate,
      final List<String>? eventError,
      this.error})
      : _eventError = eventError,
        super._();

  @override
  @JsonKey()
  final Statuses editStatus;
  @override
  final ActivityResponseModel? activities;
  @override
  @JsonKey()
  final Statuses deleteStatus;
  @override
  final DateTime? startDate;
  @override
  final DateTime? endDate;
  final List<String>? _eventError;
  @override
  List<String>? get eventError {
    final value = _eventError;
    if (value == null) return null;
    if (_eventError is EqualUnmodifiableListView) return _eventError;
    // ignore: implicit_dynamic_type
    return EqualUnmodifiableListView(value);
  }

  @override
  final Failure? error;

  /// Create a copy of EditActivityState
  /// with the given fields replaced by the non-null parameter values.
  @override
  @JsonKey(includeFromJson: false, includeToJson: false)
  @pragma('vm:prefer-inline')
  _$EditActivityStateCopyWith<_EditActivityState> get copyWith =>
      __$EditActivityStateCopyWithImpl<_EditActivityState>(this, _$identity);

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _EditActivityState &&
            (identical(other.editStatus, editStatus) ||
                other.editStatus == editStatus) &&
            (identical(other.activities, activities) ||
                other.activities == activities) &&
            (identical(other.deleteStatus, deleteStatus) ||
                other.deleteStatus == deleteStatus) &&
            (identical(other.startDate, startDate) ||
                other.startDate == startDate) &&
            (identical(other.endDate, endDate) || other.endDate == endDate) &&
            const DeepCollectionEquality()
                .equals(other._eventError, _eventError) &&
            (identical(other.error, error) || other.error == error));
  }

  @override
  int get hashCode => Object.hash(
      runtimeType,
      editStatus,
      activities,
      deleteStatus,
      startDate,
      endDate,
      const DeepCollectionEquality().hash(_eventError),
      error);

  @override
  String toString() {
    return 'EditActivityState(editStatus: $editStatus, activities: $activities, deleteStatus: $deleteStatus, startDate: $startDate, endDate: $endDate, eventError: $eventError, error: $error)';
  }
}

/// @nodoc
abstract mixin class _$EditActivityStateCopyWith<$Res>
    implements $EditActivityStateCopyWith<$Res> {
  factory _$EditActivityStateCopyWith(
          _EditActivityState value, $Res Function(_EditActivityState) _then) =
      __$EditActivityStateCopyWithImpl;
  @override
  @useResult
  $Res call(
      {Statuses editStatus,
      ActivityResponseModel? activities,
      Statuses deleteStatus,
      DateTime? startDate,
      DateTime? endDate,
      List<String>? eventError,
      Failure? error});
}

/// @nodoc
class __$EditActivityStateCopyWithImpl<$Res>
    implements _$EditActivityStateCopyWith<$Res> {
  __$EditActivityStateCopyWithImpl(this._self, this._then);

  final _EditActivityState _self;
  final $Res Function(_EditActivityState) _then;

  /// Create a copy of EditActivityState
  /// with the given fields replaced by the non-null parameter values.
  @override
  @pragma('vm:prefer-inline')
  $Res call({
    Object? editStatus = null,
    Object? activities = freezed,
    Object? deleteStatus = null,
    Object? startDate = freezed,
    Object? endDate = freezed,
    Object? eventError = freezed,
    Object? error = freezed,
  }) {
    return _then(_EditActivityState(
      editStatus: null == editStatus
          ? _self.editStatus
          : editStatus // ignore: cast_nullable_to_non_nullable
              as Statuses,
      activities: freezed == activities
          ? _self.activities
          : activities // ignore: cast_nullable_to_non_nullable
              as ActivityResponseModel?,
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
      eventError: freezed == eventError
          ? _self._eventError
          : eventError // ignore: cast_nullable_to_non_nullable
              as List<String>?,
      error: freezed == error
          ? _self.error
          : error // ignore: cast_nullable_to_non_nullable
              as Failure?,
    ));
  }
}

// dart format on
