// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'summary_stats_bloc.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// dart format off
T _$identity<T>(T value) => value;

/// @nodoc
mixin _$SummaryStatsState {
  Statuses get status;
  List<SummaryStatsResponseModel>? get summaryStats;
  Failure? get error;

  /// Create a copy of SummaryStatsState
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  @pragma('vm:prefer-inline')
  $SummaryStatsStateCopyWith<SummaryStatsState> get copyWith =>
      _$SummaryStatsStateCopyWithImpl<SummaryStatsState>(
          this as SummaryStatsState, _$identity);

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is SummaryStatsState &&
            (identical(other.status, status) || other.status == status) &&
            const DeepCollectionEquality()
                .equals(other.summaryStats, summaryStats) &&
            (identical(other.error, error) || other.error == error));
  }

  @override
  int get hashCode => Object.hash(runtimeType, status,
      const DeepCollectionEquality().hash(summaryStats), error);

  @override
  String toString() {
    return 'SummaryStatsState(status: $status, summaryStats: $summaryStats, error: $error)';
  }
}

/// @nodoc
abstract mixin class $SummaryStatsStateCopyWith<$Res> {
  factory $SummaryStatsStateCopyWith(
          SummaryStatsState value, $Res Function(SummaryStatsState) _then) =
      _$SummaryStatsStateCopyWithImpl;
  @useResult
  $Res call(
      {Statuses status,
      List<SummaryStatsResponseModel>? summaryStats,
      Failure? error});
}

/// @nodoc
class _$SummaryStatsStateCopyWithImpl<$Res>
    implements $SummaryStatsStateCopyWith<$Res> {
  _$SummaryStatsStateCopyWithImpl(this._self, this._then);

  final SummaryStatsState _self;
  final $Res Function(SummaryStatsState) _then;

  /// Create a copy of SummaryStatsState
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? status = null,
    Object? summaryStats = freezed,
    Object? error = freezed,
  }) {
    return _then(_self.copyWith(
      status: null == status
          ? _self.status
          : status // ignore: cast_nullable_to_non_nullable
              as Statuses,
      summaryStats: freezed == summaryStats
          ? _self.summaryStats
          : summaryStats // ignore: cast_nullable_to_non_nullable
              as List<SummaryStatsResponseModel>?,
      error: freezed == error
          ? _self.error
          : error // ignore: cast_nullable_to_non_nullable
              as Failure?,
    ));
  }
}

/// Adds pattern-matching-related methods to [SummaryStatsState].
extension SummaryStatsStatePatterns on SummaryStatsState {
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
    TResult Function(_SummaryStatsState value)? $default, {
    required TResult orElse(),
  }) {
    final _that = this;
    switch (_that) {
      case _SummaryStatsState() when $default != null:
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
    TResult Function(_SummaryStatsState value) $default,
  ) {
    final _that = this;
    switch (_that) {
      case _SummaryStatsState():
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
    TResult? Function(_SummaryStatsState value)? $default,
  ) {
    final _that = this;
    switch (_that) {
      case _SummaryStatsState() when $default != null:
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
    TResult Function(Statuses status,
            List<SummaryStatsResponseModel>? summaryStats, Failure? error)?
        $default, {
    required TResult orElse(),
  }) {
    final _that = this;
    switch (_that) {
      case _SummaryStatsState() when $default != null:
        return $default(_that.status, _that.summaryStats, _that.error);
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
    TResult Function(Statuses status,
            List<SummaryStatsResponseModel>? summaryStats, Failure? error)
        $default,
  ) {
    final _that = this;
    switch (_that) {
      case _SummaryStatsState():
        return $default(_that.status, _that.summaryStats, _that.error);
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
            List<SummaryStatsResponseModel>? summaryStats, Failure? error)?
        $default,
  ) {
    final _that = this;
    switch (_that) {
      case _SummaryStatsState() when $default != null:
        return $default(_that.status, _that.summaryStats, _that.error);
      case _:
        return null;
    }
  }
}

/// @nodoc

class _SummaryStatsState extends SummaryStatsState {
  const _SummaryStatsState(
      {this.status = Statuses.initial,
      final List<SummaryStatsResponseModel>? summaryStats,
      this.error})
      : _summaryStats = summaryStats,
        super._();

  @override
  @JsonKey()
  final Statuses status;
  final List<SummaryStatsResponseModel>? _summaryStats;
  @override
  List<SummaryStatsResponseModel>? get summaryStats {
    final value = _summaryStats;
    if (value == null) return null;
    if (_summaryStats is EqualUnmodifiableListView) return _summaryStats;
    // ignore: implicit_dynamic_type
    return EqualUnmodifiableListView(value);
  }

  @override
  final Failure? error;

  /// Create a copy of SummaryStatsState
  /// with the given fields replaced by the non-null parameter values.
  @override
  @JsonKey(includeFromJson: false, includeToJson: false)
  @pragma('vm:prefer-inline')
  _$SummaryStatsStateCopyWith<_SummaryStatsState> get copyWith =>
      __$SummaryStatsStateCopyWithImpl<_SummaryStatsState>(this, _$identity);

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _SummaryStatsState &&
            (identical(other.status, status) || other.status == status) &&
            const DeepCollectionEquality()
                .equals(other._summaryStats, _summaryStats) &&
            (identical(other.error, error) || other.error == error));
  }

  @override
  int get hashCode => Object.hash(runtimeType, status,
      const DeepCollectionEquality().hash(_summaryStats), error);

  @override
  String toString() {
    return 'SummaryStatsState(status: $status, summaryStats: $summaryStats, error: $error)';
  }
}

/// @nodoc
abstract mixin class _$SummaryStatsStateCopyWith<$Res>
    implements $SummaryStatsStateCopyWith<$Res> {
  factory _$SummaryStatsStateCopyWith(
          _SummaryStatsState value, $Res Function(_SummaryStatsState) _then) =
      __$SummaryStatsStateCopyWithImpl;
  @override
  @useResult
  $Res call(
      {Statuses status,
      List<SummaryStatsResponseModel>? summaryStats,
      Failure? error});
}

/// @nodoc
class __$SummaryStatsStateCopyWithImpl<$Res>
    implements _$SummaryStatsStateCopyWith<$Res> {
  __$SummaryStatsStateCopyWithImpl(this._self, this._then);

  final _SummaryStatsState _self;
  final $Res Function(_SummaryStatsState) _then;

  /// Create a copy of SummaryStatsState
  /// with the given fields replaced by the non-null parameter values.
  @override
  @pragma('vm:prefer-inline')
  $Res call({
    Object? status = null,
    Object? summaryStats = freezed,
    Object? error = freezed,
  }) {
    return _then(_SummaryStatsState(
      status: null == status
          ? _self.status
          : status // ignore: cast_nullable_to_non_nullable
              as Statuses,
      summaryStats: freezed == summaryStats
          ? _self._summaryStats
          : summaryStats // ignore: cast_nullable_to_non_nullable
              as List<SummaryStatsResponseModel>?,
      error: freezed == error
          ? _self.error
          : error // ignore: cast_nullable_to_non_nullable
              as Failure?,
    ));
  }
}

// dart format on
