// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'get_sub_categories_bloc.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// dart format off
T _$identity<T>(T value) => value;

/// @nodoc
mixin _$GetSubCategoriesState {
  Statuses get status;
  List<SubCategory>? get subCategoryList;
  Failure? get error;

  /// Create a copy of GetSubCategoriesState
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  @pragma('vm:prefer-inline')
  $GetSubCategoriesStateCopyWith<GetSubCategoriesState> get copyWith =>
      _$GetSubCategoriesStateCopyWithImpl<GetSubCategoriesState>(
          this as GetSubCategoriesState, _$identity);

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is GetSubCategoriesState &&
            (identical(other.status, status) || other.status == status) &&
            const DeepCollectionEquality()
                .equals(other.subCategoryList, subCategoryList) &&
            (identical(other.error, error) || other.error == error));
  }

  @override
  int get hashCode => Object.hash(runtimeType, status,
      const DeepCollectionEquality().hash(subCategoryList), error);

  @override
  String toString() {
    return 'GetSubCategoriesState(status: $status, subCategoryList: $subCategoryList, error: $error)';
  }
}

/// @nodoc
abstract mixin class $GetSubCategoriesStateCopyWith<$Res> {
  factory $GetSubCategoriesStateCopyWith(GetSubCategoriesState value,
          $Res Function(GetSubCategoriesState) _then) =
      _$GetSubCategoriesStateCopyWithImpl;
  @useResult
  $Res call(
      {Statuses status, List<SubCategory>? subCategoryList, Failure? error});
}

/// @nodoc
class _$GetSubCategoriesStateCopyWithImpl<$Res>
    implements $GetSubCategoriesStateCopyWith<$Res> {
  _$GetSubCategoriesStateCopyWithImpl(this._self, this._then);

  final GetSubCategoriesState _self;
  final $Res Function(GetSubCategoriesState) _then;

  /// Create a copy of GetSubCategoriesState
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? status = null,
    Object? subCategoryList = freezed,
    Object? error = freezed,
  }) {
    return _then(_self.copyWith(
      status: null == status
          ? _self.status
          : status // ignore: cast_nullable_to_non_nullable
              as Statuses,
      subCategoryList: freezed == subCategoryList
          ? _self.subCategoryList
          : subCategoryList // ignore: cast_nullable_to_non_nullable
              as List<SubCategory>?,
      error: freezed == error
          ? _self.error
          : error // ignore: cast_nullable_to_non_nullable
              as Failure?,
    ));
  }
}

/// Adds pattern-matching-related methods to [GetSubCategoriesState].
extension GetSubCategoriesStatePatterns on GetSubCategoriesState {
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
    TResult Function(_GetSubCategoriesState value)? $default, {
    required TResult orElse(),
  }) {
    final _that = this;
    switch (_that) {
      case _GetSubCategoriesState() when $default != null:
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
    TResult Function(_GetSubCategoriesState value) $default,
  ) {
    final _that = this;
    switch (_that) {
      case _GetSubCategoriesState():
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
    TResult? Function(_GetSubCategoriesState value)? $default,
  ) {
    final _that = this;
    switch (_that) {
      case _GetSubCategoriesState() when $default != null:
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
    TResult Function(Statuses status, List<SubCategory>? subCategoryList,
            Failure? error)?
        $default, {
    required TResult orElse(),
  }) {
    final _that = this;
    switch (_that) {
      case _GetSubCategoriesState() when $default != null:
        return $default(_that.status, _that.subCategoryList, _that.error);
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
            Statuses status, List<SubCategory>? subCategoryList, Failure? error)
        $default,
  ) {
    final _that = this;
    switch (_that) {
      case _GetSubCategoriesState():
        return $default(_that.status, _that.subCategoryList, _that.error);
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
    TResult? Function(Statuses status, List<SubCategory>? subCategoryList,
            Failure? error)?
        $default,
  ) {
    final _that = this;
    switch (_that) {
      case _GetSubCategoriesState() when $default != null:
        return $default(_that.status, _that.subCategoryList, _that.error);
      case _:
        return null;
    }
  }
}

/// @nodoc

class _GetSubCategoriesState extends GetSubCategoriesState {
  const _GetSubCategoriesState(
      {this.status = Statuses.initial,
      final List<SubCategory>? subCategoryList,
      this.error})
      : _subCategoryList = subCategoryList,
        super._();

  @override
  @JsonKey()
  final Statuses status;
  final List<SubCategory>? _subCategoryList;
  @override
  List<SubCategory>? get subCategoryList {
    final value = _subCategoryList;
    if (value == null) return null;
    if (_subCategoryList is EqualUnmodifiableListView) return _subCategoryList;
    // ignore: implicit_dynamic_type
    return EqualUnmodifiableListView(value);
  }

  @override
  final Failure? error;

  /// Create a copy of GetSubCategoriesState
  /// with the given fields replaced by the non-null parameter values.
  @override
  @JsonKey(includeFromJson: false, includeToJson: false)
  @pragma('vm:prefer-inline')
  _$GetSubCategoriesStateCopyWith<_GetSubCategoriesState> get copyWith =>
      __$GetSubCategoriesStateCopyWithImpl<_GetSubCategoriesState>(
          this, _$identity);

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _GetSubCategoriesState &&
            (identical(other.status, status) || other.status == status) &&
            const DeepCollectionEquality()
                .equals(other._subCategoryList, _subCategoryList) &&
            (identical(other.error, error) || other.error == error));
  }

  @override
  int get hashCode => Object.hash(runtimeType, status,
      const DeepCollectionEquality().hash(_subCategoryList), error);

  @override
  String toString() {
    return 'GetSubCategoriesState(status: $status, subCategoryList: $subCategoryList, error: $error)';
  }
}

/// @nodoc
abstract mixin class _$GetSubCategoriesStateCopyWith<$Res>
    implements $GetSubCategoriesStateCopyWith<$Res> {
  factory _$GetSubCategoriesStateCopyWith(_GetSubCategoriesState value,
          $Res Function(_GetSubCategoriesState) _then) =
      __$GetSubCategoriesStateCopyWithImpl;
  @override
  @useResult
  $Res call(
      {Statuses status, List<SubCategory>? subCategoryList, Failure? error});
}

/// @nodoc
class __$GetSubCategoriesStateCopyWithImpl<$Res>
    implements _$GetSubCategoriesStateCopyWith<$Res> {
  __$GetSubCategoriesStateCopyWithImpl(this._self, this._then);

  final _GetSubCategoriesState _self;
  final $Res Function(_GetSubCategoriesState) _then;

  /// Create a copy of GetSubCategoriesState
  /// with the given fields replaced by the non-null parameter values.
  @override
  @pragma('vm:prefer-inline')
  $Res call({
    Object? status = null,
    Object? subCategoryList = freezed,
    Object? error = freezed,
  }) {
    return _then(_GetSubCategoriesState(
      status: null == status
          ? _self.status
          : status // ignore: cast_nullable_to_non_nullable
              as Statuses,
      subCategoryList: freezed == subCategoryList
          ? _self._subCategoryList
          : subCategoryList // ignore: cast_nullable_to_non_nullable
              as List<SubCategory>?,
      error: freezed == error
          ? _self.error
          : error // ignore: cast_nullable_to_non_nullable
              as Failure?,
    ));
  }
}

// dart format on
