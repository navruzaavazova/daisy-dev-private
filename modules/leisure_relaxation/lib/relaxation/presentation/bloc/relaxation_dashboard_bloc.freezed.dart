// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'relaxation_dashboard_bloc.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// dart format off
T _$identity<T>(T value) => value;

/// @nodoc
mixin _$RelaxationDashboardState {
  Statuses get status;
  RelaxationDashboardModel? get dashboard;
  DateTime? get date;
  Failure? get error;

  /// Create a copy of RelaxationDashboardState
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  @pragma('vm:prefer-inline')
  $RelaxationDashboardStateCopyWith<RelaxationDashboardState> get copyWith =>
      _$RelaxationDashboardStateCopyWithImpl<RelaxationDashboardState>(this as RelaxationDashboardState, _$identity);

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is RelaxationDashboardState &&
            (identical(other.status, status) || other.status == status) &&
            (identical(other.dashboard, dashboard) || other.dashboard == dashboard) &&
            (identical(other.date, date) || other.date == date) &&
            (identical(other.error, error) || other.error == error));
  }

  @override
  int get hashCode => Object.hash(runtimeType, status, dashboard, date, error);

  @override
  String toString() {
    return 'RelaxationDashboardState(status: $status, dashboard: $dashboard, date: $date, error: $error)';
  }
}

/// @nodoc
abstract mixin class $RelaxationDashboardStateCopyWith<$Res> {
  factory $RelaxationDashboardStateCopyWith(
          RelaxationDashboardState value, $Res Function(RelaxationDashboardState) _then) =
      _$RelaxationDashboardStateCopyWithImpl;
  @useResult
  $Res call({Statuses status, RelaxationDashboardModel? dashboard, DateTime? date, Failure? error});
}

/// @nodoc
class _$RelaxationDashboardStateCopyWithImpl<$Res> implements $RelaxationDashboardStateCopyWith<$Res> {
  _$RelaxationDashboardStateCopyWithImpl(this._self, this._then);

  final RelaxationDashboardState _self;
  final $Res Function(RelaxationDashboardState) _then;

  /// Create a copy of RelaxationDashboardState
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? status = null,
    Object? dashboard = freezed,
    Object? date = freezed,
    Object? error = freezed,
  }) {
    return _then(_self.copyWith(
      status: null == status
          ? _self.status
          : status // ignore: cast_nullable_to_non_nullable
              as Statuses,
      dashboard: freezed == dashboard
          ? _self.dashboard
          : dashboard // ignore: cast_nullable_to_non_nullable
              as RelaxationDashboardModel?,
      date: freezed == date
          ? _self.date
          : date // ignore: cast_nullable_to_non_nullable
              as DateTime?,
      error: freezed == error
          ? _self.error
          : error // ignore: cast_nullable_to_non_nullable
              as Failure?,
    ));
  }
}

/// Adds pattern-matching-related methods to [RelaxationDashboardState].
extension RelaxationDashboardStatePatterns on RelaxationDashboardState {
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
    TResult Function(_RelaxationDashboardState value)? $default, {
    required TResult orElse(),
  }) {
    final _that = this;
    switch (_that) {
      case _RelaxationDashboardState() when $default != null:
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
    TResult Function(_RelaxationDashboardState value) $default,
  ) {
    final _that = this;
    switch (_that) {
      case _RelaxationDashboardState():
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
    TResult? Function(_RelaxationDashboardState value)? $default,
  ) {
    final _that = this;
    switch (_that) {
      case _RelaxationDashboardState() when $default != null:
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
    TResult Function(Statuses status, RelaxationDashboardModel? dashboard, DateTime? date, Failure? error)? $default, {
    required TResult orElse(),
  }) {
    final _that = this;
    switch (_that) {
      case _RelaxationDashboardState() when $default != null:
        return $default(_that.status, _that.dashboard, _that.date, _that.error);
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
    TResult Function(Statuses status, RelaxationDashboardModel? dashboard, DateTime? date, Failure? error) $default,
  ) {
    final _that = this;
    switch (_that) {
      case _RelaxationDashboardState():
        return $default(_that.status, _that.dashboard, _that.date, _that.error);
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
    TResult? Function(Statuses status, RelaxationDashboardModel? dashboard, DateTime? date, Failure? error)? $default,
  ) {
    final _that = this;
    switch (_that) {
      case _RelaxationDashboardState() when $default != null:
        return $default(_that.status, _that.dashboard, _that.date, _that.error);
      case _:
        return null;
    }
  }
}

/// @nodoc

class _RelaxationDashboardState extends RelaxationDashboardState {
  const _RelaxationDashboardState({this.status = Statuses.initial, this.dashboard, this.date, this.error}) : super._();

  @override
  @JsonKey()
  final Statuses status;
  @override
  final RelaxationDashboardModel? dashboard;
  @override
  final DateTime? date;
  @override
  final Failure? error;

  /// Create a copy of RelaxationDashboardState
  /// with the given fields replaced by the non-null parameter values.
  @override
  @JsonKey(includeFromJson: false, includeToJson: false)
  @pragma('vm:prefer-inline')
  _$RelaxationDashboardStateCopyWith<_RelaxationDashboardState> get copyWith =>
      __$RelaxationDashboardStateCopyWithImpl<_RelaxationDashboardState>(this, _$identity);

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _RelaxationDashboardState &&
            (identical(other.status, status) || other.status == status) &&
            (identical(other.dashboard, dashboard) || other.dashboard == dashboard) &&
            (identical(other.date, date) || other.date == date) &&
            (identical(other.error, error) || other.error == error));
  }

  @override
  int get hashCode => Object.hash(runtimeType, status, dashboard, date, error);

  @override
  String toString() {
    return 'RelaxationDashboardState(status: $status, dashboard: $dashboard, date: $date, error: $error)';
  }
}

/// @nodoc
abstract mixin class _$RelaxationDashboardStateCopyWith<$Res> implements $RelaxationDashboardStateCopyWith<$Res> {
  factory _$RelaxationDashboardStateCopyWith(
          _RelaxationDashboardState value, $Res Function(_RelaxationDashboardState) _then) =
      __$RelaxationDashboardStateCopyWithImpl;
  @override
  @useResult
  $Res call({Statuses status, RelaxationDashboardModel? dashboard, DateTime? date, Failure? error});
}

/// @nodoc
class __$RelaxationDashboardStateCopyWithImpl<$Res> implements _$RelaxationDashboardStateCopyWith<$Res> {
  __$RelaxationDashboardStateCopyWithImpl(this._self, this._then);

  final _RelaxationDashboardState _self;
  final $Res Function(_RelaxationDashboardState) _then;

  /// Create a copy of RelaxationDashboardState
  /// with the given fields replaced by the non-null parameter values.
  @override
  @pragma('vm:prefer-inline')
  $Res call({
    Object? status = null,
    Object? dashboard = freezed,
    Object? date = freezed,
    Object? error = freezed,
  }) {
    return _then(_RelaxationDashboardState(
      status: null == status
          ? _self.status
          : status // ignore: cast_nullable_to_non_nullable
              as Statuses,
      dashboard: freezed == dashboard
          ? _self.dashboard
          : dashboard // ignore: cast_nullable_to_non_nullable
              as RelaxationDashboardModel?,
      date: freezed == date
          ? _self.date
          : date // ignore: cast_nullable_to_non_nullable
              as DateTime?,
      error: freezed == error
          ? _self.error
          : error // ignore: cast_nullable_to_non_nullable
              as Failure?,
    ));
  }
}

// dart format on
