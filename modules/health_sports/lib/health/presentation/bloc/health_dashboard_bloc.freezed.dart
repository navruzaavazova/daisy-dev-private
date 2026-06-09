// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'health_dashboard_bloc.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// dart format off
T _$identity<T>(T value) => value;

/// @nodoc
mixin _$HealthDashboardState {
  Statuses get status;
  HealthDashboardMetrics? get metrics;

  /// Create a copy of HealthDashboardState
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  @pragma('vm:prefer-inline')
  $HealthDashboardStateCopyWith<HealthDashboardState> get copyWith =>
      _$HealthDashboardStateCopyWithImpl<HealthDashboardState>(
          this as HealthDashboardState, _$identity);

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is HealthDashboardState &&
            (identical(other.status, status) || other.status == status) &&
            (identical(other.metrics, metrics) || other.metrics == metrics));
  }

  @override
  int get hashCode => Object.hash(runtimeType, status, metrics);

  @override
  String toString() {
    return 'HealthDashboardState(status: $status, metrics: $metrics)';
  }
}

/// @nodoc
abstract mixin class $HealthDashboardStateCopyWith<$Res> {
  factory $HealthDashboardStateCopyWith(HealthDashboardState value,
          $Res Function(HealthDashboardState) _then) =
      _$HealthDashboardStateCopyWithImpl;
  @useResult
  $Res call({Statuses status, HealthDashboardMetrics? metrics});
}

/// @nodoc
class _$HealthDashboardStateCopyWithImpl<$Res>
    implements $HealthDashboardStateCopyWith<$Res> {
  _$HealthDashboardStateCopyWithImpl(this._self, this._then);

  final HealthDashboardState _self;
  final $Res Function(HealthDashboardState) _then;

  /// Create a copy of HealthDashboardState
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? status = null,
    Object? metrics = freezed,
  }) {
    return _then(_self.copyWith(
      status: null == status
          ? _self.status
          : status // ignore: cast_nullable_to_non_nullable
              as Statuses,
      metrics: freezed == metrics
          ? _self.metrics
          : metrics // ignore: cast_nullable_to_non_nullable
              as HealthDashboardMetrics?,
    ));
  }
}

/// Adds pattern-matching-related methods to [HealthDashboardState].
extension HealthDashboardStatePatterns on HealthDashboardState {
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
    TResult Function(_HealthDashboardState value)? $default, {
    required TResult orElse(),
  }) {
    final _that = this;
    switch (_that) {
      case _HealthDashboardState() when $default != null:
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
    TResult Function(_HealthDashboardState value) $default,
  ) {
    final _that = this;
    switch (_that) {
      case _HealthDashboardState():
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
    TResult? Function(_HealthDashboardState value)? $default,
  ) {
    final _that = this;
    switch (_that) {
      case _HealthDashboardState() when $default != null:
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
    TResult Function(Statuses status, HealthDashboardMetrics? metrics)?
        $default, {
    required TResult orElse(),
  }) {
    final _that = this;
    switch (_that) {
      case _HealthDashboardState() when $default != null:
        return $default(_that.status, _that.metrics);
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
    TResult Function(Statuses status, HealthDashboardMetrics? metrics) $default,
  ) {
    final _that = this;
    switch (_that) {
      case _HealthDashboardState():
        return $default(_that.status, _that.metrics);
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
    TResult? Function(Statuses status, HealthDashboardMetrics? metrics)?
        $default,
  ) {
    final _that = this;
    switch (_that) {
      case _HealthDashboardState() when $default != null:
        return $default(_that.status, _that.metrics);
      case _:
        return null;
    }
  }
}

/// @nodoc

class _HealthDashboardState extends HealthDashboardState {
  const _HealthDashboardState({this.status = Statuses.initial, this.metrics})
      : super._();

  @override
  @JsonKey()
  final Statuses status;
  @override
  final HealthDashboardMetrics? metrics;

  /// Create a copy of HealthDashboardState
  /// with the given fields replaced by the non-null parameter values.
  @override
  @JsonKey(includeFromJson: false, includeToJson: false)
  @pragma('vm:prefer-inline')
  _$HealthDashboardStateCopyWith<_HealthDashboardState> get copyWith =>
      __$HealthDashboardStateCopyWithImpl<_HealthDashboardState>(
          this, _$identity);

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _HealthDashboardState &&
            (identical(other.status, status) || other.status == status) &&
            (identical(other.metrics, metrics) || other.metrics == metrics));
  }

  @override
  int get hashCode => Object.hash(runtimeType, status, metrics);

  @override
  String toString() {
    return 'HealthDashboardState(status: $status, metrics: $metrics)';
  }
}

/// @nodoc
abstract mixin class _$HealthDashboardStateCopyWith<$Res>
    implements $HealthDashboardStateCopyWith<$Res> {
  factory _$HealthDashboardStateCopyWith(_HealthDashboardState value,
          $Res Function(_HealthDashboardState) _then) =
      __$HealthDashboardStateCopyWithImpl;
  @override
  @useResult
  $Res call({Statuses status, HealthDashboardMetrics? metrics});
}

/// @nodoc
class __$HealthDashboardStateCopyWithImpl<$Res>
    implements _$HealthDashboardStateCopyWith<$Res> {
  __$HealthDashboardStateCopyWithImpl(this._self, this._then);

  final _HealthDashboardState _self;
  final $Res Function(_HealthDashboardState) _then;

  /// Create a copy of HealthDashboardState
  /// with the given fields replaced by the non-null parameter values.
  @override
  @pragma('vm:prefer-inline')
  $Res call({
    Object? status = null,
    Object? metrics = freezed,
  }) {
    return _then(_HealthDashboardState(
      status: null == status
          ? _self.status
          : status // ignore: cast_nullable_to_non_nullable
              as Statuses,
      metrics: freezed == metrics
          ? _self.metrics
          : metrics // ignore: cast_nullable_to_non_nullable
              as HealthDashboardMetrics?,
    ));
  }
}

// dart format on
