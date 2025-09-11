// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'get_activities_bloc.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// dart format off
T _$identity<T>(T value) => value;

/// @nodoc
mixin _$GetActivitiesState {
  Statuses get status;
  ActivityListModel? get activities;
  Failure? get error;

  /// Create a copy of GetActivitiesState
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  @pragma('vm:prefer-inline')
  $GetActivitiesStateCopyWith<GetActivitiesState> get copyWith =>
      _$GetActivitiesStateCopyWithImpl<GetActivitiesState>(
          this as GetActivitiesState, _$identity);

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is GetActivitiesState &&
            (identical(other.status, status) || other.status == status) &&
            (identical(other.activities, activities) ||
                other.activities == activities) &&
            (identical(other.error, error) || other.error == error));
  }

  @override
  int get hashCode => Object.hash(runtimeType, status, activities, error);

  @override
  String toString() {
    return 'GetActivitiesState(status: $status, activities: $activities, error: $error)';
  }
}

/// @nodoc
abstract mixin class $GetActivitiesStateCopyWith<$Res> {
  factory $GetActivitiesStateCopyWith(
          GetActivitiesState value, $Res Function(GetActivitiesState) _then) =
      _$GetActivitiesStateCopyWithImpl;
  @useResult
  $Res call({Statuses status, ActivityListModel? activities, Failure? error});
}

/// @nodoc
class _$GetActivitiesStateCopyWithImpl<$Res>
    implements $GetActivitiesStateCopyWith<$Res> {
  _$GetActivitiesStateCopyWithImpl(this._self, this._then);

  final GetActivitiesState _self;
  final $Res Function(GetActivitiesState) _then;

  /// Create a copy of GetActivitiesState
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? status = null,
    Object? activities = freezed,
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
              as ActivityListModel?,
      error: freezed == error
          ? _self.error
          : error // ignore: cast_nullable_to_non_nullable
              as Failure?,
    ));
  }
}

/// Adds pattern-matching-related methods to [GetActivitiesState].
extension GetActivitiesStatePatterns on GetActivitiesState {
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
    TResult Function(_GetActivitiesState value)? $default, {
    required TResult orElse(),
  }) {
    final _that = this;
    switch (_that) {
      case _GetActivitiesState() when $default != null:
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
    TResult Function(_GetActivitiesState value) $default,
  ) {
    final _that = this;
    switch (_that) {
      case _GetActivitiesState():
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
    TResult? Function(_GetActivitiesState value)? $default,
  ) {
    final _that = this;
    switch (_that) {
      case _GetActivitiesState() when $default != null:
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
            Statuses status, ActivityListModel? activities, Failure? error)?
        $default, {
    required TResult orElse(),
  }) {
    final _that = this;
    switch (_that) {
      case _GetActivitiesState() when $default != null:
        return $default(_that.status, _that.activities, _that.error);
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
            Statuses status, ActivityListModel? activities, Failure? error)
        $default,
  ) {
    final _that = this;
    switch (_that) {
      case _GetActivitiesState():
        return $default(_that.status, _that.activities, _that.error);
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
            Statuses status, ActivityListModel? activities, Failure? error)?
        $default,
  ) {
    final _that = this;
    switch (_that) {
      case _GetActivitiesState() when $default != null:
        return $default(_that.status, _that.activities, _that.error);
      case _:
        return null;
    }
  }
}

/// @nodoc

class _GetActivitiesState extends GetActivitiesState {
  const _GetActivitiesState(
      {this.status = Statuses.initial, this.activities, this.error})
      : super._();

  @override
  @JsonKey()
  final Statuses status;
  @override
  final ActivityListModel? activities;
  @override
  final Failure? error;

  /// Create a copy of GetActivitiesState
  /// with the given fields replaced by the non-null parameter values.
  @override
  @JsonKey(includeFromJson: false, includeToJson: false)
  @pragma('vm:prefer-inline')
  _$GetActivitiesStateCopyWith<_GetActivitiesState> get copyWith =>
      __$GetActivitiesStateCopyWithImpl<_GetActivitiesState>(this, _$identity);

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _GetActivitiesState &&
            (identical(other.status, status) || other.status == status) &&
            (identical(other.activities, activities) ||
                other.activities == activities) &&
            (identical(other.error, error) || other.error == error));
  }

  @override
  int get hashCode => Object.hash(runtimeType, status, activities, error);

  @override
  String toString() {
    return 'GetActivitiesState(status: $status, activities: $activities, error: $error)';
  }
}

/// @nodoc
abstract mixin class _$GetActivitiesStateCopyWith<$Res>
    implements $GetActivitiesStateCopyWith<$Res> {
  factory _$GetActivitiesStateCopyWith(
          _GetActivitiesState value, $Res Function(_GetActivitiesState) _then) =
      __$GetActivitiesStateCopyWithImpl;
  @override
  @useResult
  $Res call({Statuses status, ActivityListModel? activities, Failure? error});
}

/// @nodoc
class __$GetActivitiesStateCopyWithImpl<$Res>
    implements _$GetActivitiesStateCopyWith<$Res> {
  __$GetActivitiesStateCopyWithImpl(this._self, this._then);

  final _GetActivitiesState _self;
  final $Res Function(_GetActivitiesState) _then;

  /// Create a copy of GetActivitiesState
  /// with the given fields replaced by the non-null parameter values.
  @override
  @pragma('vm:prefer-inline')
  $Res call({
    Object? status = null,
    Object? activities = freezed,
    Object? error = freezed,
  }) {
    return _then(_GetActivitiesState(
      status: null == status
          ? _self.status
          : status // ignore: cast_nullable_to_non_nullable
              as Statuses,
      activities: freezed == activities
          ? _self.activities
          : activities // ignore: cast_nullable_to_non_nullable
              as ActivityListModel?,
      error: freezed == error
          ? _self.error
          : error // ignore: cast_nullable_to_non_nullable
              as Failure?,
    ));
  }
}

// dart format on
