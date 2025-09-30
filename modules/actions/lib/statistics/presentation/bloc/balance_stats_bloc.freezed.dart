// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'balance_stats_bloc.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// dart format off
T _$identity<T>(T value) => value;

/// @nodoc
mixin _$BalanceStatsState {
  Statuses get status;
  List<BalanceStatsResponseModel>? get balanceStats;
  Failure? get error;

  /// Create a copy of BalanceStatsState
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  @pragma('vm:prefer-inline')
  $BalanceStatsStateCopyWith<BalanceStatsState> get copyWith =>
      _$BalanceStatsStateCopyWithImpl<BalanceStatsState>(
          this as BalanceStatsState, _$identity);

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is BalanceStatsState &&
            (identical(other.status, status) || other.status == status) &&
            const DeepCollectionEquality()
                .equals(other.balanceStats, balanceStats) &&
            (identical(other.error, error) || other.error == error));
  }

  @override
  int get hashCode => Object.hash(runtimeType, status,
      const DeepCollectionEquality().hash(balanceStats), error);

  @override
  String toString() {
    return 'BalanceStatsState(status: $status, balanceStats: $balanceStats, error: $error)';
  }
}

/// @nodoc
abstract mixin class $BalanceStatsStateCopyWith<$Res> {
  factory $BalanceStatsStateCopyWith(
          BalanceStatsState value, $Res Function(BalanceStatsState) _then) =
      _$BalanceStatsStateCopyWithImpl;
  @useResult
  $Res call(
      {Statuses status,
      List<BalanceStatsResponseModel>? balanceStats,
      Failure? error});
}

/// @nodoc
class _$BalanceStatsStateCopyWithImpl<$Res>
    implements $BalanceStatsStateCopyWith<$Res> {
  _$BalanceStatsStateCopyWithImpl(this._self, this._then);

  final BalanceStatsState _self;
  final $Res Function(BalanceStatsState) _then;

  /// Create a copy of BalanceStatsState
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? status = null,
    Object? balanceStats = freezed,
    Object? error = freezed,
  }) {
    return _then(_self.copyWith(
      status: null == status
          ? _self.status
          : status // ignore: cast_nullable_to_non_nullable
              as Statuses,
      balanceStats: freezed == balanceStats
          ? _self.balanceStats
          : balanceStats // ignore: cast_nullable_to_non_nullable
              as List<BalanceStatsResponseModel>?,
      error: freezed == error
          ? _self.error
          : error // ignore: cast_nullable_to_non_nullable
              as Failure?,
    ));
  }
}

/// Adds pattern-matching-related methods to [BalanceStatsState].
extension BalanceStatsStatePatterns on BalanceStatsState {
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
    TResult Function(_BalanceStatsState value)? $default, {
    required TResult orElse(),
  }) {
    final _that = this;
    switch (_that) {
      case _BalanceStatsState() when $default != null:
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
    TResult Function(_BalanceStatsState value) $default,
  ) {
    final _that = this;
    switch (_that) {
      case _BalanceStatsState():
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
    TResult? Function(_BalanceStatsState value)? $default,
  ) {
    final _that = this;
    switch (_that) {
      case _BalanceStatsState() when $default != null:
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
            List<BalanceStatsResponseModel>? balanceStats, Failure? error)?
        $default, {
    required TResult orElse(),
  }) {
    final _that = this;
    switch (_that) {
      case _BalanceStatsState() when $default != null:
        return $default(_that.status, _that.balanceStats, _that.error);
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
            List<BalanceStatsResponseModel>? balanceStats, Failure? error)
        $default,
  ) {
    final _that = this;
    switch (_that) {
      case _BalanceStatsState():
        return $default(_that.status, _that.balanceStats, _that.error);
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
            List<BalanceStatsResponseModel>? balanceStats, Failure? error)?
        $default,
  ) {
    final _that = this;
    switch (_that) {
      case _BalanceStatsState() when $default != null:
        return $default(_that.status, _that.balanceStats, _that.error);
      case _:
        return null;
    }
  }
}

/// @nodoc

class _BalanceStatsState extends BalanceStatsState {
  const _BalanceStatsState(
      {this.status = Statuses.initial,
      final List<BalanceStatsResponseModel>? balanceStats,
      this.error})
      : _balanceStats = balanceStats,
        super._();

  @override
  @JsonKey()
  final Statuses status;
  final List<BalanceStatsResponseModel>? _balanceStats;
  @override
  List<BalanceStatsResponseModel>? get balanceStats {
    final value = _balanceStats;
    if (value == null) return null;
    if (_balanceStats is EqualUnmodifiableListView) return _balanceStats;
    // ignore: implicit_dynamic_type
    return EqualUnmodifiableListView(value);
  }

  @override
  final Failure? error;

  /// Create a copy of BalanceStatsState
  /// with the given fields replaced by the non-null parameter values.
  @override
  @JsonKey(includeFromJson: false, includeToJson: false)
  @pragma('vm:prefer-inline')
  _$BalanceStatsStateCopyWith<_BalanceStatsState> get copyWith =>
      __$BalanceStatsStateCopyWithImpl<_BalanceStatsState>(this, _$identity);

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _BalanceStatsState &&
            (identical(other.status, status) || other.status == status) &&
            const DeepCollectionEquality()
                .equals(other._balanceStats, _balanceStats) &&
            (identical(other.error, error) || other.error == error));
  }

  @override
  int get hashCode => Object.hash(runtimeType, status,
      const DeepCollectionEquality().hash(_balanceStats), error);

  @override
  String toString() {
    return 'BalanceStatsState(status: $status, balanceStats: $balanceStats, error: $error)';
  }
}

/// @nodoc
abstract mixin class _$BalanceStatsStateCopyWith<$Res>
    implements $BalanceStatsStateCopyWith<$Res> {
  factory _$BalanceStatsStateCopyWith(
          _BalanceStatsState value, $Res Function(_BalanceStatsState) _then) =
      __$BalanceStatsStateCopyWithImpl;
  @override
  @useResult
  $Res call(
      {Statuses status,
      List<BalanceStatsResponseModel>? balanceStats,
      Failure? error});
}

/// @nodoc
class __$BalanceStatsStateCopyWithImpl<$Res>
    implements _$BalanceStatsStateCopyWith<$Res> {
  __$BalanceStatsStateCopyWithImpl(this._self, this._then);

  final _BalanceStatsState _self;
  final $Res Function(_BalanceStatsState) _then;

  /// Create a copy of BalanceStatsState
  /// with the given fields replaced by the non-null parameter values.
  @override
  @pragma('vm:prefer-inline')
  $Res call({
    Object? status = null,
    Object? balanceStats = freezed,
    Object? error = freezed,
  }) {
    return _then(_BalanceStatsState(
      status: null == status
          ? _self.status
          : status // ignore: cast_nullable_to_non_nullable
              as Statuses,
      balanceStats: freezed == balanceStats
          ? _self._balanceStats
          : balanceStats // ignore: cast_nullable_to_non_nullable
              as List<BalanceStatsResponseModel>?,
      error: freezed == error
          ? _self.error
          : error // ignore: cast_nullable_to_non_nullable
              as Failure?,
    ));
  }
}

// dart format on
