// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'category_stats_bloc.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// dart format off
T _$identity<T>(T value) => value;

/// @nodoc
mixin _$CategoryStatsState {
  Statuses get status;
  List<CategoryStatsResponseModel>? get categoryStats;
  Failure? get error;

  /// Create a copy of CategoryStatsState
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  @pragma('vm:prefer-inline')
  $CategoryStatsStateCopyWith<CategoryStatsState> get copyWith =>
      _$CategoryStatsStateCopyWithImpl<CategoryStatsState>(
          this as CategoryStatsState, _$identity);

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is CategoryStatsState &&
            (identical(other.status, status) || other.status == status) &&
            const DeepCollectionEquality()
                .equals(other.categoryStats, categoryStats) &&
            (identical(other.error, error) || other.error == error));
  }

  @override
  int get hashCode => Object.hash(runtimeType, status,
      const DeepCollectionEquality().hash(categoryStats), error);

  @override
  String toString() {
    return 'CategoryStatsState(status: $status, categoryStats: $categoryStats, error: $error)';
  }
}

/// @nodoc
abstract mixin class $CategoryStatsStateCopyWith<$Res> {
  factory $CategoryStatsStateCopyWith(
          CategoryStatsState value, $Res Function(CategoryStatsState) _then) =
      _$CategoryStatsStateCopyWithImpl;
  @useResult
  $Res call(
      {Statuses status,
      List<CategoryStatsResponseModel>? categoryStats,
      Failure? error});
}

/// @nodoc
class _$CategoryStatsStateCopyWithImpl<$Res>
    implements $CategoryStatsStateCopyWith<$Res> {
  _$CategoryStatsStateCopyWithImpl(this._self, this._then);

  final CategoryStatsState _self;
  final $Res Function(CategoryStatsState) _then;

  /// Create a copy of CategoryStatsState
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? status = null,
    Object? categoryStats = freezed,
    Object? error = freezed,
  }) {
    return _then(_self.copyWith(
      status: null == status
          ? _self.status
          : status // ignore: cast_nullable_to_non_nullable
              as Statuses,
      categoryStats: freezed == categoryStats
          ? _self.categoryStats
          : categoryStats // ignore: cast_nullable_to_non_nullable
              as List<CategoryStatsResponseModel>?,
      error: freezed == error
          ? _self.error
          : error // ignore: cast_nullable_to_non_nullable
              as Failure?,
    ));
  }
}

/// Adds pattern-matching-related methods to [CategoryStatsState].
extension CategoryStatsStatePatterns on CategoryStatsState {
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
    TResult Function(_CategoryStatsState value)? $default, {
    required TResult orElse(),
  }) {
    final _that = this;
    switch (_that) {
      case _CategoryStatsState() when $default != null:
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
    TResult Function(_CategoryStatsState value) $default,
  ) {
    final _that = this;
    switch (_that) {
      case _CategoryStatsState():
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
    TResult? Function(_CategoryStatsState value)? $default,
  ) {
    final _that = this;
    switch (_that) {
      case _CategoryStatsState() when $default != null:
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
            List<CategoryStatsResponseModel>? categoryStats, Failure? error)?
        $default, {
    required TResult orElse(),
  }) {
    final _that = this;
    switch (_that) {
      case _CategoryStatsState() when $default != null:
        return $default(_that.status, _that.categoryStats, _that.error);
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
            List<CategoryStatsResponseModel>? categoryStats, Failure? error)
        $default,
  ) {
    final _that = this;
    switch (_that) {
      case _CategoryStatsState():
        return $default(_that.status, _that.categoryStats, _that.error);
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
            List<CategoryStatsResponseModel>? categoryStats, Failure? error)?
        $default,
  ) {
    final _that = this;
    switch (_that) {
      case _CategoryStatsState() when $default != null:
        return $default(_that.status, _that.categoryStats, _that.error);
      case _:
        return null;
    }
  }
}

/// @nodoc

class _CategoryStatsState extends CategoryStatsState {
  const _CategoryStatsState(
      {this.status = Statuses.initial,
      final List<CategoryStatsResponseModel>? categoryStats,
      this.error})
      : _categoryStats = categoryStats,
        super._();

  @override
  @JsonKey()
  final Statuses status;
  final List<CategoryStatsResponseModel>? _categoryStats;
  @override
  List<CategoryStatsResponseModel>? get categoryStats {
    final value = _categoryStats;
    if (value == null) return null;
    if (_categoryStats is EqualUnmodifiableListView) return _categoryStats;
    // ignore: implicit_dynamic_type
    return EqualUnmodifiableListView(value);
  }

  @override
  final Failure? error;

  /// Create a copy of CategoryStatsState
  /// with the given fields replaced by the non-null parameter values.
  @override
  @JsonKey(includeFromJson: false, includeToJson: false)
  @pragma('vm:prefer-inline')
  _$CategoryStatsStateCopyWith<_CategoryStatsState> get copyWith =>
      __$CategoryStatsStateCopyWithImpl<_CategoryStatsState>(this, _$identity);

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _CategoryStatsState &&
            (identical(other.status, status) || other.status == status) &&
            const DeepCollectionEquality()
                .equals(other._categoryStats, _categoryStats) &&
            (identical(other.error, error) || other.error == error));
  }

  @override
  int get hashCode => Object.hash(runtimeType, status,
      const DeepCollectionEquality().hash(_categoryStats), error);

  @override
  String toString() {
    return 'CategoryStatsState(status: $status, categoryStats: $categoryStats, error: $error)';
  }
}

/// @nodoc
abstract mixin class _$CategoryStatsStateCopyWith<$Res>
    implements $CategoryStatsStateCopyWith<$Res> {
  factory _$CategoryStatsStateCopyWith(
          _CategoryStatsState value, $Res Function(_CategoryStatsState) _then) =
      __$CategoryStatsStateCopyWithImpl;
  @override
  @useResult
  $Res call(
      {Statuses status,
      List<CategoryStatsResponseModel>? categoryStats,
      Failure? error});
}

/// @nodoc
class __$CategoryStatsStateCopyWithImpl<$Res>
    implements _$CategoryStatsStateCopyWith<$Res> {
  __$CategoryStatsStateCopyWithImpl(this._self, this._then);

  final _CategoryStatsState _self;
  final $Res Function(_CategoryStatsState) _then;

  /// Create a copy of CategoryStatsState
  /// with the given fields replaced by the non-null parameter values.
  @override
  @pragma('vm:prefer-inline')
  $Res call({
    Object? status = null,
    Object? categoryStats = freezed,
    Object? error = freezed,
  }) {
    return _then(_CategoryStatsState(
      status: null == status
          ? _self.status
          : status // ignore: cast_nullable_to_non_nullable
              as Statuses,
      categoryStats: freezed == categoryStats
          ? _self._categoryStats
          : categoryStats // ignore: cast_nullable_to_non_nullable
              as List<CategoryStatsResponseModel>?,
      error: freezed == error
          ? _self.error
          : error // ignore: cast_nullable_to_non_nullable
              as Failure?,
    ));
  }
}

// dart format on
