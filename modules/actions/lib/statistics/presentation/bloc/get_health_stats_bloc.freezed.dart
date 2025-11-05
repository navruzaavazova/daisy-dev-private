// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'get_health_stats_bloc.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// dart format off
T _$identity<T>(T value) => value;

/// @nodoc
mixin _$GetHealthStatsState {
  Statuses get status;
  HealthStatsModel? get healthStats;
  Failure? get error;

  /// Create a copy of GetHealthStatsState
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  @pragma('vm:prefer-inline')
  $GetHealthStatsStateCopyWith<GetHealthStatsState> get copyWith =>
      _$GetHealthStatsStateCopyWithImpl<GetHealthStatsState>(
          this as GetHealthStatsState, _$identity);

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is GetHealthStatsState &&
            (identical(other.status, status) || other.status == status) &&
            (identical(other.healthStats, healthStats) ||
                other.healthStats == healthStats) &&
            (identical(other.error, error) || other.error == error));
  }

  @override
  int get hashCode => Object.hash(runtimeType, status, healthStats, error);

  @override
  String toString() {
    return 'GetHealthStatsState(status: $status, healthStats: $healthStats, error: $error)';
  }
}

/// @nodoc
abstract mixin class $GetHealthStatsStateCopyWith<$Res> {
  factory $GetHealthStatsStateCopyWith(
          GetHealthStatsState value, $Res Function(GetHealthStatsState) _then) =
      _$GetHealthStatsStateCopyWithImpl;
  @useResult
  $Res call({Statuses status, HealthStatsModel? healthStats, Failure? error});
}

/// @nodoc
class _$GetHealthStatsStateCopyWithImpl<$Res>
    implements $GetHealthStatsStateCopyWith<$Res> {
  _$GetHealthStatsStateCopyWithImpl(this._self, this._then);

  final GetHealthStatsState _self;
  final $Res Function(GetHealthStatsState) _then;

  /// Create a copy of GetHealthStatsState
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? status = null,
    Object? healthStats = freezed,
    Object? error = freezed,
  }) {
    return _then(_self.copyWith(
      status: null == status
          ? _self.status
          : status // ignore: cast_nullable_to_non_nullable
              as Statuses,
      healthStats: freezed == healthStats
          ? _self.healthStats
          : healthStats // ignore: cast_nullable_to_non_nullable
              as HealthStatsModel?,
      error: freezed == error
          ? _self.error
          : error // ignore: cast_nullable_to_non_nullable
              as Failure?,
    ));
  }
}

/// Adds pattern-matching-related methods to [GetHealthStatsState].
extension GetHealthStatsStatePatterns on GetHealthStatsState {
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
    TResult Function(_GetHealthStatsState value)? $default, {
    required TResult orElse(),
  }) {
    final _that = this;
    switch (_that) {
      case _GetHealthStatsState() when $default != null:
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
    TResult Function(_GetHealthStatsState value) $default,
  ) {
    final _that = this;
    switch (_that) {
      case _GetHealthStatsState():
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
    TResult? Function(_GetHealthStatsState value)? $default,
  ) {
    final _that = this;
    switch (_that) {
      case _GetHealthStatsState() when $default != null:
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
            Statuses status, HealthStatsModel? healthStats, Failure? error)?
        $default, {
    required TResult orElse(),
  }) {
    final _that = this;
    switch (_that) {
      case _GetHealthStatsState() when $default != null:
        return $default(_that.status, _that.healthStats, _that.error);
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
            Statuses status, HealthStatsModel? healthStats, Failure? error)
        $default,
  ) {
    final _that = this;
    switch (_that) {
      case _GetHealthStatsState():
        return $default(_that.status, _that.healthStats, _that.error);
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
            Statuses status, HealthStatsModel? healthStats, Failure? error)?
        $default,
  ) {
    final _that = this;
    switch (_that) {
      case _GetHealthStatsState() when $default != null:
        return $default(_that.status, _that.healthStats, _that.error);
      case _:
        return null;
    }
  }
}

/// @nodoc

class _GetHealthStatsState extends GetHealthStatsState {
  const _GetHealthStatsState(
      {this.status = Statuses.initial, this.healthStats, this.error})
      : super._();

  @override
  @JsonKey()
  final Statuses status;
  @override
  final HealthStatsModel? healthStats;
  @override
  final Failure? error;

  /// Create a copy of GetHealthStatsState
  /// with the given fields replaced by the non-null parameter values.
  @override
  @JsonKey(includeFromJson: false, includeToJson: false)
  @pragma('vm:prefer-inline')
  _$GetHealthStatsStateCopyWith<_GetHealthStatsState> get copyWith =>
      __$GetHealthStatsStateCopyWithImpl<_GetHealthStatsState>(
          this, _$identity);

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _GetHealthStatsState &&
            (identical(other.status, status) || other.status == status) &&
            (identical(other.healthStats, healthStats) ||
                other.healthStats == healthStats) &&
            (identical(other.error, error) || other.error == error));
  }

  @override
  int get hashCode => Object.hash(runtimeType, status, healthStats, error);

  @override
  String toString() {
    return 'GetHealthStatsState(status: $status, healthStats: $healthStats, error: $error)';
  }
}

/// @nodoc
abstract mixin class _$GetHealthStatsStateCopyWith<$Res>
    implements $GetHealthStatsStateCopyWith<$Res> {
  factory _$GetHealthStatsStateCopyWith(_GetHealthStatsState value,
          $Res Function(_GetHealthStatsState) _then) =
      __$GetHealthStatsStateCopyWithImpl;
  @override
  @useResult
  $Res call({Statuses status, HealthStatsModel? healthStats, Failure? error});
}

/// @nodoc
class __$GetHealthStatsStateCopyWithImpl<$Res>
    implements _$GetHealthStatsStateCopyWith<$Res> {
  __$GetHealthStatsStateCopyWithImpl(this._self, this._then);

  final _GetHealthStatsState _self;
  final $Res Function(_GetHealthStatsState) _then;

  /// Create a copy of GetHealthStatsState
  /// with the given fields replaced by the non-null parameter values.
  @override
  @pragma('vm:prefer-inline')
  $Res call({
    Object? status = null,
    Object? healthStats = freezed,
    Object? error = freezed,
  }) {
    return _then(_GetHealthStatsState(
      status: null == status
          ? _self.status
          : status // ignore: cast_nullable_to_non_nullable
              as Statuses,
      healthStats: freezed == healthStats
          ? _self.healthStats
          : healthStats // ignore: cast_nullable_to_non_nullable
              as HealthStatsModel?,
      error: freezed == error
          ? _self.error
          : error // ignore: cast_nullable_to_non_nullable
              as Failure?,
    ));
  }
}

// dart format on
