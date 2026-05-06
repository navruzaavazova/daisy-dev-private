// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'create_activity_bloc.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// dart format off
T _$identity<T>(T value) => value;

/// @nodoc
mixin _$CreateActivityState {
  Statuses get status;
  ActivityResponseModel? get activities;
  DateTime? get startDate;
  DateTime? get endDate;
  String? get message;
  Failure? get error;

  /// Create a copy of CreateActivityState
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  @pragma('vm:prefer-inline')
  $CreateActivityStateCopyWith<CreateActivityState> get copyWith =>
      _$CreateActivityStateCopyWithImpl<CreateActivityState>(
          this as CreateActivityState, _$identity);

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is CreateActivityState &&
            (identical(other.status, status) || other.status == status) &&
            (identical(other.activities, activities) ||
                other.activities == activities) &&
            (identical(other.startDate, startDate) ||
                other.startDate == startDate) &&
            (identical(other.endDate, endDate) || other.endDate == endDate) &&
            (identical(other.message, message) || other.message == message) &&
            (identical(other.error, error) || other.error == error));
  }

  @override
  int get hashCode => Object.hash(
      runtimeType, status, activities, startDate, endDate, message, error);

  @override
  String toString() {
    return 'CreateActivityState(status: $status, activities: $activities, startDate: $startDate, endDate: $endDate, message: $message, error: $error)';
  }
}

/// @nodoc
abstract mixin class $CreateActivityStateCopyWith<$Res> {
  factory $CreateActivityStateCopyWith(
          CreateActivityState value, $Res Function(CreateActivityState) _then) =
      _$CreateActivityStateCopyWithImpl;
  @useResult
  $Res call(
      {Statuses status,
      ActivityResponseModel? activities,
      DateTime? startDate,
      DateTime? endDate,
      String? message,
      Failure? error});
}

/// @nodoc
class _$CreateActivityStateCopyWithImpl<$Res>
    implements $CreateActivityStateCopyWith<$Res> {
  _$CreateActivityStateCopyWithImpl(this._self, this._then);

  final CreateActivityState _self;
  final $Res Function(CreateActivityState) _then;

  /// Create a copy of CreateActivityState
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? status = null,
    Object? activities = freezed,
    Object? startDate = freezed,
    Object? endDate = freezed,
    Object? message = freezed,
    Object? error = freezed,
  }) {
    return _then(_self.copyWith(
      status: null == status
          ? _self.status
          : status // ignore: cast_nullable_to_non_nullable
              as Statuses,
      activities: freezed == activities
          ? _self.activities
          : activities // ignore: cast_nullable_to_non_nullable
              as ActivityResponseModel?,
      startDate: freezed == startDate
          ? _self.startDate
          : startDate // ignore: cast_nullable_to_non_nullable
              as DateTime?,
      endDate: freezed == endDate
          ? _self.endDate
          : endDate // ignore: cast_nullable_to_non_nullable
              as DateTime?,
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

/// Adds pattern-matching-related methods to [CreateActivityState].
extension CreateActivityStatePatterns on CreateActivityState {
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
    TResult Function(_CreateActivityState value)? $default, {
    required TResult orElse(),
  }) {
    final _that = this;
    switch (_that) {
      case _CreateActivityState() when $default != null:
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
    TResult Function(_CreateActivityState value) $default,
  ) {
    final _that = this;
    switch (_that) {
      case _CreateActivityState():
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
    TResult? Function(_CreateActivityState value)? $default,
  ) {
    final _that = this;
    switch (_that) {
      case _CreateActivityState() when $default != null:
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
            Statuses status,
            ActivityResponseModel? activities,
            DateTime? startDate,
            DateTime? endDate,
            String? message,
            Failure? error)?
        $default, {
    required TResult orElse(),
  }) {
    final _that = this;
    switch (_that) {
      case _CreateActivityState() when $default != null:
        return $default(_that.status, _that.activities, _that.startDate,
            _that.endDate, _that.message, _that.error);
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
            Statuses status,
            ActivityResponseModel? activities,
            DateTime? startDate,
            DateTime? endDate,
            String? message,
            Failure? error)
        $default,
  ) {
    final _that = this;
    switch (_that) {
      case _CreateActivityState():
        return $default(_that.status, _that.activities, _that.startDate,
            _that.endDate, _that.message, _that.error);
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
            Statuses status,
            ActivityResponseModel? activities,
            DateTime? startDate,
            DateTime? endDate,
            String? message,
            Failure? error)?
        $default,
  ) {
    final _that = this;
    switch (_that) {
      case _CreateActivityState() when $default != null:
        return $default(_that.status, _that.activities, _that.startDate,
            _that.endDate, _that.message, _that.error);
      case _:
        return null;
    }
  }
}

/// @nodoc

class _CreateActivityState extends CreateActivityState {
  const _CreateActivityState(
      {this.status = Statuses.initial,
      this.activities,
      this.startDate,
      this.endDate,
      this.message,
      this.error})
      : super._();

  @override
  @JsonKey()
  final Statuses status;
  @override
  final ActivityResponseModel? activities;
  @override
  final DateTime? startDate;
  @override
  final DateTime? endDate;
  @override
  final String? message;
  @override
  final Failure? error;

  /// Create a copy of CreateActivityState
  /// with the given fields replaced by the non-null parameter values.
  @override
  @JsonKey(includeFromJson: false, includeToJson: false)
  @pragma('vm:prefer-inline')
  _$CreateActivityStateCopyWith<_CreateActivityState> get copyWith =>
      __$CreateActivityStateCopyWithImpl<_CreateActivityState>(
          this, _$identity);

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _CreateActivityState &&
            (identical(other.status, status) || other.status == status) &&
            (identical(other.activities, activities) ||
                other.activities == activities) &&
            (identical(other.startDate, startDate) ||
                other.startDate == startDate) &&
            (identical(other.endDate, endDate) || other.endDate == endDate) &&
            (identical(other.message, message) || other.message == message) &&
            (identical(other.error, error) || other.error == error));
  }

  @override
  int get hashCode => Object.hash(
      runtimeType, status, activities, startDate, endDate, message, error);

  @override
  String toString() {
    return 'CreateActivityState(status: $status, activities: $activities, startDate: $startDate, endDate: $endDate, message: $message, error: $error)';
  }
}

/// @nodoc
abstract mixin class _$CreateActivityStateCopyWith<$Res>
    implements $CreateActivityStateCopyWith<$Res> {
  factory _$CreateActivityStateCopyWith(_CreateActivityState value,
          $Res Function(_CreateActivityState) _then) =
      __$CreateActivityStateCopyWithImpl;
  @override
  @useResult
  $Res call(
      {Statuses status,
      ActivityResponseModel? activities,
      DateTime? startDate,
      DateTime? endDate,
      String? message,
      Failure? error});
}

/// @nodoc
class __$CreateActivityStateCopyWithImpl<$Res>
    implements _$CreateActivityStateCopyWith<$Res> {
  __$CreateActivityStateCopyWithImpl(this._self, this._then);

  final _CreateActivityState _self;
  final $Res Function(_CreateActivityState) _then;

  /// Create a copy of CreateActivityState
  /// with the given fields replaced by the non-null parameter values.
  @override
  @pragma('vm:prefer-inline')
  $Res call({
    Object? status = null,
    Object? activities = freezed,
    Object? startDate = freezed,
    Object? endDate = freezed,
    Object? message = freezed,
    Object? error = freezed,
  }) {
    return _then(_CreateActivityState(
      status: null == status
          ? _self.status
          : status // ignore: cast_nullable_to_non_nullable
              as Statuses,
      activities: freezed == activities
          ? _self.activities
          : activities // ignore: cast_nullable_to_non_nullable
              as ActivityResponseModel?,
      startDate: freezed == startDate
          ? _self.startDate
          : startDate // ignore: cast_nullable_to_non_nullable
              as DateTime?,
      endDate: freezed == endDate
          ? _self.endDate
          : endDate // ignore: cast_nullable_to_non_nullable
              as DateTime?,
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
