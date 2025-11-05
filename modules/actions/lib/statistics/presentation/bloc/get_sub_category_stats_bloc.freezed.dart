// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'get_sub_category_stats_bloc.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// dart format off
T _$identity<T>(T value) => value;

/// @nodoc
mixin _$GetSubCategoryStatsState {
  Statuses get status;
  List<SubCategoryStatsModel>? get subCategoryStats;
  Failure? get error;

  /// Create a copy of GetSubCategoryStatsState
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  @pragma('vm:prefer-inline')
  $GetSubCategoryStatsStateCopyWith<GetSubCategoryStatsState> get copyWith =>
      _$GetSubCategoryStatsStateCopyWithImpl<GetSubCategoryStatsState>(
          this as GetSubCategoryStatsState, _$identity);

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is GetSubCategoryStatsState &&
            (identical(other.status, status) || other.status == status) &&
            const DeepCollectionEquality()
                .equals(other.subCategoryStats, subCategoryStats) &&
            (identical(other.error, error) || other.error == error));
  }

  @override
  int get hashCode => Object.hash(runtimeType, status,
      const DeepCollectionEquality().hash(subCategoryStats), error);

  @override
  String toString() {
    return 'GetSubCategoryStatsState(status: $status, subCategoryStats: $subCategoryStats, error: $error)';
  }
}

/// @nodoc
abstract mixin class $GetSubCategoryStatsStateCopyWith<$Res> {
  factory $GetSubCategoryStatsStateCopyWith(GetSubCategoryStatsState value,
          $Res Function(GetSubCategoryStatsState) _then) =
      _$GetSubCategoryStatsStateCopyWithImpl;
  @useResult
  $Res call(
      {Statuses status,
      List<SubCategoryStatsModel>? subCategoryStats,
      Failure? error});
}

/// @nodoc
class _$GetSubCategoryStatsStateCopyWithImpl<$Res>
    implements $GetSubCategoryStatsStateCopyWith<$Res> {
  _$GetSubCategoryStatsStateCopyWithImpl(this._self, this._then);

  final GetSubCategoryStatsState _self;
  final $Res Function(GetSubCategoryStatsState) _then;

  /// Create a copy of GetSubCategoryStatsState
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? status = null,
    Object? subCategoryStats = freezed,
    Object? error = freezed,
  }) {
    return _then(_self.copyWith(
      status: null == status
          ? _self.status
          : status // ignore: cast_nullable_to_non_nullable
              as Statuses,
      subCategoryStats: freezed == subCategoryStats
          ? _self.subCategoryStats
          : subCategoryStats // ignore: cast_nullable_to_non_nullable
              as List<SubCategoryStatsModel>?,
      error: freezed == error
          ? _self.error
          : error // ignore: cast_nullable_to_non_nullable
              as Failure?,
    ));
  }
}

/// Adds pattern-matching-related methods to [GetSubCategoryStatsState].
extension GetSubCategoryStatsStatePatterns on GetSubCategoryStatsState {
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
    TResult Function(_GetSubCategoryStatsState value)? $default, {
    required TResult orElse(),
  }) {
    final _that = this;
    switch (_that) {
      case _GetSubCategoryStatsState() when $default != null:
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
    TResult Function(_GetSubCategoryStatsState value) $default,
  ) {
    final _that = this;
    switch (_that) {
      case _GetSubCategoryStatsState():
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
    TResult? Function(_GetSubCategoryStatsState value)? $default,
  ) {
    final _that = this;
    switch (_that) {
      case _GetSubCategoryStatsState() when $default != null:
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
            List<SubCategoryStatsModel>? subCategoryStats, Failure? error)?
        $default, {
    required TResult orElse(),
  }) {
    final _that = this;
    switch (_that) {
      case _GetSubCategoryStatsState() when $default != null:
        return $default(_that.status, _that.subCategoryStats, _that.error);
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
            List<SubCategoryStatsModel>? subCategoryStats, Failure? error)
        $default,
  ) {
    final _that = this;
    switch (_that) {
      case _GetSubCategoryStatsState():
        return $default(_that.status, _that.subCategoryStats, _that.error);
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
            List<SubCategoryStatsModel>? subCategoryStats, Failure? error)?
        $default,
  ) {
    final _that = this;
    switch (_that) {
      case _GetSubCategoryStatsState() when $default != null:
        return $default(_that.status, _that.subCategoryStats, _that.error);
      case _:
        return null;
    }
  }
}

/// @nodoc

class _GetSubCategoryStatsState extends GetSubCategoryStatsState {
  const _GetSubCategoryStatsState(
      {this.status = Statuses.initial,
      final List<SubCategoryStatsModel>? subCategoryStats,
      this.error})
      : _subCategoryStats = subCategoryStats,
        super._();

  @override
  @JsonKey()
  final Statuses status;
  final List<SubCategoryStatsModel>? _subCategoryStats;
  @override
  List<SubCategoryStatsModel>? get subCategoryStats {
    final value = _subCategoryStats;
    if (value == null) return null;
    if (_subCategoryStats is EqualUnmodifiableListView)
      return _subCategoryStats;
    // ignore: implicit_dynamic_type
    return EqualUnmodifiableListView(value);
  }

  @override
  final Failure? error;

  /// Create a copy of GetSubCategoryStatsState
  /// with the given fields replaced by the non-null parameter values.
  @override
  @JsonKey(includeFromJson: false, includeToJson: false)
  @pragma('vm:prefer-inline')
  _$GetSubCategoryStatsStateCopyWith<_GetSubCategoryStatsState> get copyWith =>
      __$GetSubCategoryStatsStateCopyWithImpl<_GetSubCategoryStatsState>(
          this, _$identity);

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _GetSubCategoryStatsState &&
            (identical(other.status, status) || other.status == status) &&
            const DeepCollectionEquality()
                .equals(other._subCategoryStats, _subCategoryStats) &&
            (identical(other.error, error) || other.error == error));
  }

  @override
  int get hashCode => Object.hash(runtimeType, status,
      const DeepCollectionEquality().hash(_subCategoryStats), error);

  @override
  String toString() {
    return 'GetSubCategoryStatsState(status: $status, subCategoryStats: $subCategoryStats, error: $error)';
  }
}

/// @nodoc
abstract mixin class _$GetSubCategoryStatsStateCopyWith<$Res>
    implements $GetSubCategoryStatsStateCopyWith<$Res> {
  factory _$GetSubCategoryStatsStateCopyWith(_GetSubCategoryStatsState value,
          $Res Function(_GetSubCategoryStatsState) _then) =
      __$GetSubCategoryStatsStateCopyWithImpl;
  @override
  @useResult
  $Res call(
      {Statuses status,
      List<SubCategoryStatsModel>? subCategoryStats,
      Failure? error});
}

/// @nodoc
class __$GetSubCategoryStatsStateCopyWithImpl<$Res>
    implements _$GetSubCategoryStatsStateCopyWith<$Res> {
  __$GetSubCategoryStatsStateCopyWithImpl(this._self, this._then);

  final _GetSubCategoryStatsState _self;
  final $Res Function(_GetSubCategoryStatsState) _then;

  /// Create a copy of GetSubCategoryStatsState
  /// with the given fields replaced by the non-null parameter values.
  @override
  @pragma('vm:prefer-inline')
  $Res call({
    Object? status = null,
    Object? subCategoryStats = freezed,
    Object? error = freezed,
  }) {
    return _then(_GetSubCategoryStatsState(
      status: null == status
          ? _self.status
          : status // ignore: cast_nullable_to_non_nullable
              as Statuses,
      subCategoryStats: freezed == subCategoryStats
          ? _self._subCategoryStats
          : subCategoryStats // ignore: cast_nullable_to_non_nullable
              as List<SubCategoryStatsModel>?,
      error: freezed == error
          ? _self.error
          : error // ignore: cast_nullable_to_non_nullable
              as Failure?,
    ));
  }
}

// dart format on
