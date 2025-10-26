// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'get_health_records_bloc.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// dart format off
T _$identity<T>(T value) => value;

/// @nodoc
mixin _$GetHealthRecordsState {
  Statuses get status;
  List<HealthRecordModel>? get listHealthRecords;
  Failure? get error;

  /// Create a copy of GetHealthRecordsState
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  @pragma('vm:prefer-inline')
  $GetHealthRecordsStateCopyWith<GetHealthRecordsState> get copyWith =>
      _$GetHealthRecordsStateCopyWithImpl<GetHealthRecordsState>(
          this as GetHealthRecordsState, _$identity);

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is GetHealthRecordsState &&
            (identical(other.status, status) || other.status == status) &&
            const DeepCollectionEquality()
                .equals(other.listHealthRecords, listHealthRecords) &&
            (identical(other.error, error) || other.error == error));
  }

  @override
  int get hashCode => Object.hash(runtimeType, status,
      const DeepCollectionEquality().hash(listHealthRecords), error);

  @override
  String toString() {
    return 'GetHealthRecordsState(status: $status, listHealthRecords: $listHealthRecords, error: $error)';
  }
}

/// @nodoc
abstract mixin class $GetHealthRecordsStateCopyWith<$Res> {
  factory $GetHealthRecordsStateCopyWith(GetHealthRecordsState value,
          $Res Function(GetHealthRecordsState) _then) =
      _$GetHealthRecordsStateCopyWithImpl;
  @useResult
  $Res call(
      {Statuses status,
      List<HealthRecordModel>? listHealthRecords,
      Failure? error});
}

/// @nodoc
class _$GetHealthRecordsStateCopyWithImpl<$Res>
    implements $GetHealthRecordsStateCopyWith<$Res> {
  _$GetHealthRecordsStateCopyWithImpl(this._self, this._then);

  final GetHealthRecordsState _self;
  final $Res Function(GetHealthRecordsState) _then;

  /// Create a copy of GetHealthRecordsState
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? status = null,
    Object? listHealthRecords = freezed,
    Object? error = freezed,
  }) {
    return _then(_self.copyWith(
      status: null == status
          ? _self.status
          : status // ignore: cast_nullable_to_non_nullable
              as Statuses,
      listHealthRecords: freezed == listHealthRecords
          ? _self.listHealthRecords
          : listHealthRecords // ignore: cast_nullable_to_non_nullable
              as List<HealthRecordModel>?,
      error: freezed == error
          ? _self.error
          : error // ignore: cast_nullable_to_non_nullable
              as Failure?,
    ));
  }
}

/// Adds pattern-matching-related methods to [GetHealthRecordsState].
extension GetHealthRecordsStatePatterns on GetHealthRecordsState {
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
    TResult Function(_GetHealthRecordsState value)? $default, {
    required TResult orElse(),
  }) {
    final _that = this;
    switch (_that) {
      case _GetHealthRecordsState() when $default != null:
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
    TResult Function(_GetHealthRecordsState value) $default,
  ) {
    final _that = this;
    switch (_that) {
      case _GetHealthRecordsState():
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
    TResult? Function(_GetHealthRecordsState value)? $default,
  ) {
    final _that = this;
    switch (_that) {
      case _GetHealthRecordsState() when $default != null:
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
            List<HealthRecordModel>? listHealthRecords, Failure? error)?
        $default, {
    required TResult orElse(),
  }) {
    final _that = this;
    switch (_that) {
      case _GetHealthRecordsState() when $default != null:
        return $default(_that.status, _that.listHealthRecords, _that.error);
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
            List<HealthRecordModel>? listHealthRecords, Failure? error)
        $default,
  ) {
    final _that = this;
    switch (_that) {
      case _GetHealthRecordsState():
        return $default(_that.status, _that.listHealthRecords, _that.error);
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
            List<HealthRecordModel>? listHealthRecords, Failure? error)?
        $default,
  ) {
    final _that = this;
    switch (_that) {
      case _GetHealthRecordsState() when $default != null:
        return $default(_that.status, _that.listHealthRecords, _that.error);
      case _:
        return null;
    }
  }
}

/// @nodoc

class _GetHealthRecordsState extends GetHealthRecordsState {
  const _GetHealthRecordsState(
      {this.status = Statuses.initial,
      final List<HealthRecordModel>? listHealthRecords,
      this.error})
      : _listHealthRecords = listHealthRecords,
        super._();

  @override
  @JsonKey()
  final Statuses status;
  final List<HealthRecordModel>? _listHealthRecords;
  @override
  List<HealthRecordModel>? get listHealthRecords {
    final value = _listHealthRecords;
    if (value == null) return null;
    if (_listHealthRecords is EqualUnmodifiableListView)
      return _listHealthRecords;
    // ignore: implicit_dynamic_type
    return EqualUnmodifiableListView(value);
  }

  @override
  final Failure? error;

  /// Create a copy of GetHealthRecordsState
  /// with the given fields replaced by the non-null parameter values.
  @override
  @JsonKey(includeFromJson: false, includeToJson: false)
  @pragma('vm:prefer-inline')
  _$GetHealthRecordsStateCopyWith<_GetHealthRecordsState> get copyWith =>
      __$GetHealthRecordsStateCopyWithImpl<_GetHealthRecordsState>(
          this, _$identity);

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _GetHealthRecordsState &&
            (identical(other.status, status) || other.status == status) &&
            const DeepCollectionEquality()
                .equals(other._listHealthRecords, _listHealthRecords) &&
            (identical(other.error, error) || other.error == error));
  }

  @override
  int get hashCode => Object.hash(runtimeType, status,
      const DeepCollectionEquality().hash(_listHealthRecords), error);

  @override
  String toString() {
    return 'GetHealthRecordsState(status: $status, listHealthRecords: $listHealthRecords, error: $error)';
  }
}

/// @nodoc
abstract mixin class _$GetHealthRecordsStateCopyWith<$Res>
    implements $GetHealthRecordsStateCopyWith<$Res> {
  factory _$GetHealthRecordsStateCopyWith(_GetHealthRecordsState value,
          $Res Function(_GetHealthRecordsState) _then) =
      __$GetHealthRecordsStateCopyWithImpl;
  @override
  @useResult
  $Res call(
      {Statuses status,
      List<HealthRecordModel>? listHealthRecords,
      Failure? error});
}

/// @nodoc
class __$GetHealthRecordsStateCopyWithImpl<$Res>
    implements _$GetHealthRecordsStateCopyWith<$Res> {
  __$GetHealthRecordsStateCopyWithImpl(this._self, this._then);

  final _GetHealthRecordsState _self;
  final $Res Function(_GetHealthRecordsState) _then;

  /// Create a copy of GetHealthRecordsState
  /// with the given fields replaced by the non-null parameter values.
  @override
  @pragma('vm:prefer-inline')
  $Res call({
    Object? status = null,
    Object? listHealthRecords = freezed,
    Object? error = freezed,
  }) {
    return _then(_GetHealthRecordsState(
      status: null == status
          ? _self.status
          : status // ignore: cast_nullable_to_non_nullable
              as Statuses,
      listHealthRecords: freezed == listHealthRecords
          ? _self._listHealthRecords
          : listHealthRecords // ignore: cast_nullable_to_non_nullable
              as List<HealthRecordModel>?,
      error: freezed == error
          ? _self.error
          : error // ignore: cast_nullable_to_non_nullable
              as Failure?,
    ));
  }
}

// dart format on
