// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'daily_stats_bloc.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// dart format off
T _$identity<T>(T value) => value;

/// @nodoc
mixin _$DailyStatsState {
  Statuses get status;
  List<DailyStatsResponseModel>? get dailyStats;
  Failure? get error;

  /// Create a copy of DailyStatsState
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  @pragma('vm:prefer-inline')
  $DailyStatsStateCopyWith<DailyStatsState> get copyWith =>
      _$DailyStatsStateCopyWithImpl<DailyStatsState>(
          this as DailyStatsState, _$identity);

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is DailyStatsState &&
            (identical(other.status, status) || other.status == status) &&
            const DeepCollectionEquality()
                .equals(other.dailyStats, dailyStats) &&
            (identical(other.error, error) || other.error == error));
  }

  @override
  int get hashCode => Object.hash(runtimeType, status,
      const DeepCollectionEquality().hash(dailyStats), error);

  @override
  String toString() {
    return 'DailyStatsState(status: $status, dailyStats: $dailyStats, error: $error)';
  }
}

/// @nodoc
abstract mixin class $DailyStatsStateCopyWith<$Res> {
  factory $DailyStatsStateCopyWith(
          DailyStatsState value, $Res Function(DailyStatsState) _then) =
      _$DailyStatsStateCopyWithImpl;
  @useResult
  $Res call(
      {Statuses status,
      List<DailyStatsResponseModel>? dailyStats,
      Failure? error});
}

/// @nodoc
class _$DailyStatsStateCopyWithImpl<$Res>
    implements $DailyStatsStateCopyWith<$Res> {
  _$DailyStatsStateCopyWithImpl(this._self, this._then);

  final DailyStatsState _self;
  final $Res Function(DailyStatsState) _then;

  /// Create a copy of DailyStatsState
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? status = null,
    Object? dailyStats = freezed,
    Object? error = freezed,
  }) {
    return _then(_self.copyWith(
      status: null == status
          ? _self.status
          : status // ignore: cast_nullable_to_non_nullable
              as Statuses,
      dailyStats: freezed == dailyStats
          ? _self.dailyStats
          : dailyStats // ignore: cast_nullable_to_non_nullable
              as List<DailyStatsResponseModel>?,
      error: freezed == error
          ? _self.error
          : error // ignore: cast_nullable_to_non_nullable
              as Failure?,
    ));
  }
}

/// Adds pattern-matching-related methods to [DailyStatsState].
extension DailyStatsStatePatterns on DailyStatsState {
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
    TResult Function(_DailyStatsState value)? $default, {
    required TResult orElse(),
  }) {
    final _that = this;
    switch (_that) {
      case _DailyStatsState() when $default != null:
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
    TResult Function(_DailyStatsState value) $default,
  ) {
    final _that = this;
    switch (_that) {
      case _DailyStatsState():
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
    TResult? Function(_DailyStatsState value)? $default,
  ) {
    final _that = this;
    switch (_that) {
      case _DailyStatsState() when $default != null:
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
    TResult Function(Statuses status, List<DailyStatsResponseModel>? dailyStats,
            Failure? error)?
        $default, {
    required TResult orElse(),
  }) {
    final _that = this;
    switch (_that) {
      case _DailyStatsState() when $default != null:
        return $default(_that.status, _that.dailyStats, _that.error);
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
    TResult Function(Statuses status, List<DailyStatsResponseModel>? dailyStats,
            Failure? error)
        $default,
  ) {
    final _that = this;
    switch (_that) {
      case _DailyStatsState():
        return $default(_that.status, _that.dailyStats, _that.error);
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
    TResult? Function(Statuses status,
            List<DailyStatsResponseModel>? dailyStats, Failure? error)?
        $default,
  ) {
    final _that = this;
    switch (_that) {
      case _DailyStatsState() when $default != null:
        return $default(_that.status, _that.dailyStats, _that.error);
      case _:
        return null;
    }
  }
}

/// @nodoc

class _DailyStatsState extends DailyStatsState {
  const _DailyStatsState(
      {this.status = Statuses.initial,
      final List<DailyStatsResponseModel>? dailyStats,
      this.error})
      : _dailyStats = dailyStats,
        super._();

  @override
  @JsonKey()
  final Statuses status;
  final List<DailyStatsResponseModel>? _dailyStats;
  @override
  List<DailyStatsResponseModel>? get dailyStats {
    final value = _dailyStats;
    if (value == null) return null;
    if (_dailyStats is EqualUnmodifiableListView) return _dailyStats;
    // ignore: implicit_dynamic_type
    return EqualUnmodifiableListView(value);
  }

  @override
  final Failure? error;

  /// Create a copy of DailyStatsState
  /// with the given fields replaced by the non-null parameter values.
  @override
  @JsonKey(includeFromJson: false, includeToJson: false)
  @pragma('vm:prefer-inline')
  _$DailyStatsStateCopyWith<_DailyStatsState> get copyWith =>
      __$DailyStatsStateCopyWithImpl<_DailyStatsState>(this, _$identity);

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _DailyStatsState &&
            (identical(other.status, status) || other.status == status) &&
            const DeepCollectionEquality()
                .equals(other._dailyStats, _dailyStats) &&
            (identical(other.error, error) || other.error == error));
  }

  @override
  int get hashCode => Object.hash(runtimeType, status,
      const DeepCollectionEquality().hash(_dailyStats), error);

  @override
  String toString() {
    return 'DailyStatsState(status: $status, dailyStats: $dailyStats, error: $error)';
  }
}

/// @nodoc
abstract mixin class _$DailyStatsStateCopyWith<$Res>
    implements $DailyStatsStateCopyWith<$Res> {
  factory _$DailyStatsStateCopyWith(
          _DailyStatsState value, $Res Function(_DailyStatsState) _then) =
      __$DailyStatsStateCopyWithImpl;
  @override
  @useResult
  $Res call(
      {Statuses status,
      List<DailyStatsResponseModel>? dailyStats,
      Failure? error});
}

/// @nodoc
class __$DailyStatsStateCopyWithImpl<$Res>
    implements _$DailyStatsStateCopyWith<$Res> {
  __$DailyStatsStateCopyWithImpl(this._self, this._then);

  final _DailyStatsState _self;
  final $Res Function(_DailyStatsState) _then;

  /// Create a copy of DailyStatsState
  /// with the given fields replaced by the non-null parameter values.
  @override
  @pragma('vm:prefer-inline')
  $Res call({
    Object? status = null,
    Object? dailyStats = freezed,
    Object? error = freezed,
  }) {
    return _then(_DailyStatsState(
      status: null == status
          ? _self.status
          : status // ignore: cast_nullable_to_non_nullable
              as Statuses,
      dailyStats: freezed == dailyStats
          ? _self._dailyStats
          : dailyStats // ignore: cast_nullable_to_non_nullable
              as List<DailyStatsResponseModel>?,
      error: freezed == error
          ? _self.error
          : error // ignore: cast_nullable_to_non_nullable
              as Failure?,
    ));
  }
}

// dart format on
