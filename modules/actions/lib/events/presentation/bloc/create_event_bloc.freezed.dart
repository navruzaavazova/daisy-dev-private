// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'create_event_bloc.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// dart format off
T _$identity<T>(T value) => value;

/// @nodoc
mixin _$CreateEventState {
  Statuses get status;
  EventResponseModel? get eventModel;
  DateTime? get startDate;
  DateTime? get endDate;
  Failure? get error;

  /// Create a copy of CreateEventState
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  @pragma('vm:prefer-inline')
  $CreateEventStateCopyWith<CreateEventState> get copyWith =>
      _$CreateEventStateCopyWithImpl<CreateEventState>(
          this as CreateEventState, _$identity);

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is CreateEventState &&
            (identical(other.status, status) || other.status == status) &&
            (identical(other.eventModel, eventModel) ||
                other.eventModel == eventModel) &&
            (identical(other.startDate, startDate) ||
                other.startDate == startDate) &&
            (identical(other.endDate, endDate) || other.endDate == endDate) &&
            (identical(other.error, error) || other.error == error));
  }

  @override
  int get hashCode =>
      Object.hash(runtimeType, status, eventModel, startDate, endDate, error);

  @override
  String toString() {
    return 'CreateEventState(status: $status, eventModel: $eventModel, startDate: $startDate, endDate: $endDate, error: $error)';
  }
}

/// @nodoc
abstract mixin class $CreateEventStateCopyWith<$Res> {
  factory $CreateEventStateCopyWith(
          CreateEventState value, $Res Function(CreateEventState) _then) =
      _$CreateEventStateCopyWithImpl;
  @useResult
  $Res call(
      {Statuses status,
      EventResponseModel? eventModel,
      DateTime? startDate,
      DateTime? endDate,
      Failure? error});
}

/// @nodoc
class _$CreateEventStateCopyWithImpl<$Res>
    implements $CreateEventStateCopyWith<$Res> {
  _$CreateEventStateCopyWithImpl(this._self, this._then);

  final CreateEventState _self;
  final $Res Function(CreateEventState) _then;

  /// Create a copy of CreateEventState
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? status = null,
    Object? eventModel = freezed,
    Object? startDate = freezed,
    Object? endDate = freezed,
    Object? error = freezed,
  }) {
    return _then(_self.copyWith(
      status: null == status
          ? _self.status
          : status // ignore: cast_nullable_to_non_nullable
              as Statuses,
      eventModel: freezed == eventModel
          ? _self.eventModel
          : eventModel // ignore: cast_nullable_to_non_nullable
              as EventResponseModel?,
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

/// Adds pattern-matching-related methods to [CreateEventState].
extension CreateEventStatePatterns on CreateEventState {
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
    TResult Function(_CreateEventState value)? $default, {
    required TResult orElse(),
  }) {
    final _that = this;
    switch (_that) {
      case _CreateEventState() when $default != null:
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
    TResult Function(_CreateEventState value) $default,
  ) {
    final _that = this;
    switch (_that) {
      case _CreateEventState():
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
    TResult? Function(_CreateEventState value)? $default,
  ) {
    final _that = this;
    switch (_that) {
      case _CreateEventState() when $default != null:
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
    TResult Function(Statuses status, EventResponseModel? eventModel,
            DateTime? startDate, DateTime? endDate, Failure? error)?
        $default, {
    required TResult orElse(),
  }) {
    final _that = this;
    switch (_that) {
      case _CreateEventState() when $default != null:
        return $default(_that.status, _that.eventModel, _that.startDate,
            _that.endDate, _that.error);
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
    TResult Function(Statuses status, EventResponseModel? eventModel,
            DateTime? startDate, DateTime? endDate, Failure? error)
        $default,
  ) {
    final _that = this;
    switch (_that) {
      case _CreateEventState():
        return $default(_that.status, _that.eventModel, _that.startDate,
            _that.endDate, _that.error);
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
    TResult? Function(Statuses status, EventResponseModel? eventModel,
            DateTime? startDate, DateTime? endDate, Failure? error)?
        $default,
  ) {
    final _that = this;
    switch (_that) {
      case _CreateEventState() when $default != null:
        return $default(_that.status, _that.eventModel, _that.startDate,
            _that.endDate, _that.error);
      case _:
        return null;
    }
  }
}

/// @nodoc

class _CreateEventState extends CreateEventState {
  const _CreateEventState(
      {this.status = Statuses.initial,
      this.eventModel,
      this.startDate,
      this.endDate,
      this.error})
      : super._();

  @override
  @JsonKey()
  final Statuses status;
  @override
  final EventResponseModel? eventModel;
  @override
  final DateTime? startDate;
  @override
  final DateTime? endDate;
  @override
  final Failure? error;

  /// Create a copy of CreateEventState
  /// with the given fields replaced by the non-null parameter values.
  @override
  @JsonKey(includeFromJson: false, includeToJson: false)
  @pragma('vm:prefer-inline')
  _$CreateEventStateCopyWith<_CreateEventState> get copyWith =>
      __$CreateEventStateCopyWithImpl<_CreateEventState>(this, _$identity);

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _CreateEventState &&
            (identical(other.status, status) || other.status == status) &&
            (identical(other.eventModel, eventModel) ||
                other.eventModel == eventModel) &&
            (identical(other.startDate, startDate) ||
                other.startDate == startDate) &&
            (identical(other.endDate, endDate) || other.endDate == endDate) &&
            (identical(other.error, error) || other.error == error));
  }

  @override
  int get hashCode =>
      Object.hash(runtimeType, status, eventModel, startDate, endDate, error);

  @override
  String toString() {
    return 'CreateEventState(status: $status, eventModel: $eventModel, startDate: $startDate, endDate: $endDate, error: $error)';
  }
}

/// @nodoc
abstract mixin class _$CreateEventStateCopyWith<$Res>
    implements $CreateEventStateCopyWith<$Res> {
  factory _$CreateEventStateCopyWith(
          _CreateEventState value, $Res Function(_CreateEventState) _then) =
      __$CreateEventStateCopyWithImpl;
  @override
  @useResult
  $Res call(
      {Statuses status,
      EventResponseModel? eventModel,
      DateTime? startDate,
      DateTime? endDate,
      Failure? error});
}

/// @nodoc
class __$CreateEventStateCopyWithImpl<$Res>
    implements _$CreateEventStateCopyWith<$Res> {
  __$CreateEventStateCopyWithImpl(this._self, this._then);

  final _CreateEventState _self;
  final $Res Function(_CreateEventState) _then;

  /// Create a copy of CreateEventState
  /// with the given fields replaced by the non-null parameter values.
  @override
  @pragma('vm:prefer-inline')
  $Res call({
    Object? status = null,
    Object? eventModel = freezed,
    Object? startDate = freezed,
    Object? endDate = freezed,
    Object? error = freezed,
  }) {
    return _then(_CreateEventState(
      status: null == status
          ? _self.status
          : status // ignore: cast_nullable_to_non_nullable
              as Statuses,
      eventModel: freezed == eventModel
          ? _self.eventModel
          : eventModel // ignore: cast_nullable_to_non_nullable
              as EventResponseModel?,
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
