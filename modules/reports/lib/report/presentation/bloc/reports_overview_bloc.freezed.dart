// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'reports_overview_bloc.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// dart format off
T _$identity<T>(T value) => value;

/// @nodoc
mixin _$ReportsOverviewState {
  Statuses get status;
  ReportPeriod get period;
  ReportsOverviewModel? get report;
  Failure? get error;

  /// Create a copy of ReportsOverviewState
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  @pragma('vm:prefer-inline')
  $ReportsOverviewStateCopyWith<ReportsOverviewState> get copyWith =>
      _$ReportsOverviewStateCopyWithImpl<ReportsOverviewState>(
          this as ReportsOverviewState, _$identity);

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is ReportsOverviewState &&
            (identical(other.status, status) || other.status == status) &&
            (identical(other.period, period) || other.period == period) &&
            (identical(other.report, report) || other.report == report) &&
            (identical(other.error, error) || other.error == error));
  }

  @override
  int get hashCode => Object.hash(runtimeType, status, period, report, error);

  @override
  String toString() {
    return 'ReportsOverviewState(status: $status, period: $period, report: $report, error: $error)';
  }
}

/// @nodoc
abstract mixin class $ReportsOverviewStateCopyWith<$Res> {
  factory $ReportsOverviewStateCopyWith(ReportsOverviewState value,
          $Res Function(ReportsOverviewState) _then) =
      _$ReportsOverviewStateCopyWithImpl;
  @useResult
  $Res call(
      {Statuses status,
      ReportPeriod period,
      ReportsOverviewModel? report,
      Failure? error});
}

/// @nodoc
class _$ReportsOverviewStateCopyWithImpl<$Res>
    implements $ReportsOverviewStateCopyWith<$Res> {
  _$ReportsOverviewStateCopyWithImpl(this._self, this._then);

  final ReportsOverviewState _self;
  final $Res Function(ReportsOverviewState) _then;

  /// Create a copy of ReportsOverviewState
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? status = null,
    Object? period = null,
    Object? report = freezed,
    Object? error = freezed,
  }) {
    return _then(_self.copyWith(
      status: null == status
          ? _self.status
          : status // ignore: cast_nullable_to_non_nullable
              as Statuses,
      period: null == period
          ? _self.period
          : period // ignore: cast_nullable_to_non_nullable
              as ReportPeriod,
      report: freezed == report
          ? _self.report
          : report // ignore: cast_nullable_to_non_nullable
              as ReportsOverviewModel?,
      error: freezed == error
          ? _self.error
          : error // ignore: cast_nullable_to_non_nullable
              as Failure?,
    ));
  }
}

/// Adds pattern-matching-related methods to [ReportsOverviewState].
extension ReportsOverviewStatePatterns on ReportsOverviewState {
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
    TResult Function(_ReportsOverviewState value)? $default, {
    required TResult orElse(),
  }) {
    final _that = this;
    switch (_that) {
      case _ReportsOverviewState() when $default != null:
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
    TResult Function(_ReportsOverviewState value) $default,
  ) {
    final _that = this;
    switch (_that) {
      case _ReportsOverviewState():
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
    TResult? Function(_ReportsOverviewState value)? $default,
  ) {
    final _that = this;
    switch (_that) {
      case _ReportsOverviewState() when $default != null:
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
    TResult Function(Statuses status, ReportPeriod period,
            ReportsOverviewModel? report, Failure? error)?
        $default, {
    required TResult orElse(),
  }) {
    final _that = this;
    switch (_that) {
      case _ReportsOverviewState() when $default != null:
        return $default(_that.status, _that.period, _that.report, _that.error);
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
    TResult Function(Statuses status, ReportPeriod period,
            ReportsOverviewModel? report, Failure? error)
        $default,
  ) {
    final _that = this;
    switch (_that) {
      case _ReportsOverviewState():
        return $default(_that.status, _that.period, _that.report, _that.error);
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
    TResult? Function(Statuses status, ReportPeriod period,
            ReportsOverviewModel? report, Failure? error)?
        $default,
  ) {
    final _that = this;
    switch (_that) {
      case _ReportsOverviewState() when $default != null:
        return $default(_that.status, _that.period, _that.report, _that.error);
      case _:
        return null;
    }
  }
}

/// @nodoc

class _ReportsOverviewState extends ReportsOverviewState {
  const _ReportsOverviewState(
      {this.status = Statuses.initial,
      this.period = ReportPeriod.overall,
      this.report,
      this.error})
      : super._();

  @override
  @JsonKey()
  final Statuses status;
  @override
  @JsonKey()
  final ReportPeriod period;
  @override
  final ReportsOverviewModel? report;
  @override
  final Failure? error;

  /// Create a copy of ReportsOverviewState
  /// with the given fields replaced by the non-null parameter values.
  @override
  @JsonKey(includeFromJson: false, includeToJson: false)
  @pragma('vm:prefer-inline')
  _$ReportsOverviewStateCopyWith<_ReportsOverviewState> get copyWith =>
      __$ReportsOverviewStateCopyWithImpl<_ReportsOverviewState>(
          this, _$identity);

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _ReportsOverviewState &&
            (identical(other.status, status) || other.status == status) &&
            (identical(other.period, period) || other.period == period) &&
            (identical(other.report, report) || other.report == report) &&
            (identical(other.error, error) || other.error == error));
  }

  @override
  int get hashCode => Object.hash(runtimeType, status, period, report, error);

  @override
  String toString() {
    return 'ReportsOverviewState(status: $status, period: $period, report: $report, error: $error)';
  }
}

/// @nodoc
abstract mixin class _$ReportsOverviewStateCopyWith<$Res>
    implements $ReportsOverviewStateCopyWith<$Res> {
  factory _$ReportsOverviewStateCopyWith(_ReportsOverviewState value,
          $Res Function(_ReportsOverviewState) _then) =
      __$ReportsOverviewStateCopyWithImpl;
  @override
  @useResult
  $Res call(
      {Statuses status,
      ReportPeriod period,
      ReportsOverviewModel? report,
      Failure? error});
}

/// @nodoc
class __$ReportsOverviewStateCopyWithImpl<$Res>
    implements _$ReportsOverviewStateCopyWith<$Res> {
  __$ReportsOverviewStateCopyWithImpl(this._self, this._then);

  final _ReportsOverviewState _self;
  final $Res Function(_ReportsOverviewState) _then;

  /// Create a copy of ReportsOverviewState
  /// with the given fields replaced by the non-null parameter values.
  @override
  @pragma('vm:prefer-inline')
  $Res call({
    Object? status = null,
    Object? period = null,
    Object? report = freezed,
    Object? error = freezed,
  }) {
    return _then(_ReportsOverviewState(
      status: null == status
          ? _self.status
          : status // ignore: cast_nullable_to_non_nullable
              as Statuses,
      period: null == period
          ? _self.period
          : period // ignore: cast_nullable_to_non_nullable
              as ReportPeriod,
      report: freezed == report
          ? _self.report
          : report // ignore: cast_nullable_to_non_nullable
              as ReportsOverviewModel?,
      error: freezed == error
          ? _self.error
          : error // ignore: cast_nullable_to_non_nullable
              as Failure?,
    ));
  }
}

// dart format on
