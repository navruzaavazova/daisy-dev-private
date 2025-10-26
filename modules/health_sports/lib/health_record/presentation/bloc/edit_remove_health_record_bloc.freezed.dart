// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'edit_remove_health_record_bloc.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// dart format off
T _$identity<T>(T value) => value;

/// @nodoc
mixin _$EditRemoveHealthRecordState {
  Statuses get status;
  HealthRecordModel? get healthRecordModel;
  Failure? get error;

  /// Create a copy of EditRemoveHealthRecordState
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  @pragma('vm:prefer-inline')
  $EditRemoveHealthRecordStateCopyWith<EditRemoveHealthRecordState>
      get copyWith => _$EditRemoveHealthRecordStateCopyWithImpl<
              EditRemoveHealthRecordState>(
          this as EditRemoveHealthRecordState, _$identity);

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is EditRemoveHealthRecordState &&
            (identical(other.status, status) || other.status == status) &&
            (identical(other.healthRecordModel, healthRecordModel) ||
                other.healthRecordModel == healthRecordModel) &&
            (identical(other.error, error) || other.error == error));
  }

  @override
  int get hashCode =>
      Object.hash(runtimeType, status, healthRecordModel, error);

  @override
  String toString() {
    return 'EditRemoveHealthRecordState(status: $status, healthRecordModel: $healthRecordModel, error: $error)';
  }
}

/// @nodoc
abstract mixin class $EditRemoveHealthRecordStateCopyWith<$Res> {
  factory $EditRemoveHealthRecordStateCopyWith(
          EditRemoveHealthRecordState value,
          $Res Function(EditRemoveHealthRecordState) _then) =
      _$EditRemoveHealthRecordStateCopyWithImpl;
  @useResult
  $Res call(
      {Statuses status, HealthRecordModel? healthRecordModel, Failure? error});
}

/// @nodoc
class _$EditRemoveHealthRecordStateCopyWithImpl<$Res>
    implements $EditRemoveHealthRecordStateCopyWith<$Res> {
  _$EditRemoveHealthRecordStateCopyWithImpl(this._self, this._then);

  final EditRemoveHealthRecordState _self;
  final $Res Function(EditRemoveHealthRecordState) _then;

  /// Create a copy of EditRemoveHealthRecordState
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? status = null,
    Object? healthRecordModel = freezed,
    Object? error = freezed,
  }) {
    return _then(_self.copyWith(
      status: null == status
          ? _self.status
          : status // ignore: cast_nullable_to_non_nullable
              as Statuses,
      healthRecordModel: freezed == healthRecordModel
          ? _self.healthRecordModel
          : healthRecordModel // ignore: cast_nullable_to_non_nullable
              as HealthRecordModel?,
      error: freezed == error
          ? _self.error
          : error // ignore: cast_nullable_to_non_nullable
              as Failure?,
    ));
  }
}

/// Adds pattern-matching-related methods to [EditRemoveHealthRecordState].
extension EditRemoveHealthRecordStatePatterns on EditRemoveHealthRecordState {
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
    TResult Function(_EditRemoveHealthRecordState value)? $default, {
    required TResult orElse(),
  }) {
    final _that = this;
    switch (_that) {
      case _EditRemoveHealthRecordState() when $default != null:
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
    TResult Function(_EditRemoveHealthRecordState value) $default,
  ) {
    final _that = this;
    switch (_that) {
      case _EditRemoveHealthRecordState():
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
    TResult? Function(_EditRemoveHealthRecordState value)? $default,
  ) {
    final _that = this;
    switch (_that) {
      case _EditRemoveHealthRecordState() when $default != null:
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
    TResult Function(Statuses status, HealthRecordModel? healthRecordModel,
            Failure? error)?
        $default, {
    required TResult orElse(),
  }) {
    final _that = this;
    switch (_that) {
      case _EditRemoveHealthRecordState() when $default != null:
        return $default(_that.status, _that.healthRecordModel, _that.error);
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
    TResult Function(Statuses status, HealthRecordModel? healthRecordModel,
            Failure? error)
        $default,
  ) {
    final _that = this;
    switch (_that) {
      case _EditRemoveHealthRecordState():
        return $default(_that.status, _that.healthRecordModel, _that.error);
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
    TResult? Function(Statuses status, HealthRecordModel? healthRecordModel,
            Failure? error)?
        $default,
  ) {
    final _that = this;
    switch (_that) {
      case _EditRemoveHealthRecordState() when $default != null:
        return $default(_that.status, _that.healthRecordModel, _that.error);
      case _:
        return null;
    }
  }
}

/// @nodoc

class _EditRemoveHealthRecordState extends EditRemoveHealthRecordState {
  const _EditRemoveHealthRecordState(
      {this.status = Statuses.initial, this.healthRecordModel, this.error})
      : super._();

  @override
  @JsonKey()
  final Statuses status;
  @override
  final HealthRecordModel? healthRecordModel;
  @override
  final Failure? error;

  /// Create a copy of EditRemoveHealthRecordState
  /// with the given fields replaced by the non-null parameter values.
  @override
  @JsonKey(includeFromJson: false, includeToJson: false)
  @pragma('vm:prefer-inline')
  _$EditRemoveHealthRecordStateCopyWith<_EditRemoveHealthRecordState>
      get copyWith => __$EditRemoveHealthRecordStateCopyWithImpl<
          _EditRemoveHealthRecordState>(this, _$identity);

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _EditRemoveHealthRecordState &&
            (identical(other.status, status) || other.status == status) &&
            (identical(other.healthRecordModel, healthRecordModel) ||
                other.healthRecordModel == healthRecordModel) &&
            (identical(other.error, error) || other.error == error));
  }

  @override
  int get hashCode =>
      Object.hash(runtimeType, status, healthRecordModel, error);

  @override
  String toString() {
    return 'EditRemoveHealthRecordState(status: $status, healthRecordModel: $healthRecordModel, error: $error)';
  }
}

/// @nodoc
abstract mixin class _$EditRemoveHealthRecordStateCopyWith<$Res>
    implements $EditRemoveHealthRecordStateCopyWith<$Res> {
  factory _$EditRemoveHealthRecordStateCopyWith(
          _EditRemoveHealthRecordState value,
          $Res Function(_EditRemoveHealthRecordState) _then) =
      __$EditRemoveHealthRecordStateCopyWithImpl;
  @override
  @useResult
  $Res call(
      {Statuses status, HealthRecordModel? healthRecordModel, Failure? error});
}

/// @nodoc
class __$EditRemoveHealthRecordStateCopyWithImpl<$Res>
    implements _$EditRemoveHealthRecordStateCopyWith<$Res> {
  __$EditRemoveHealthRecordStateCopyWithImpl(this._self, this._then);

  final _EditRemoveHealthRecordState _self;
  final $Res Function(_EditRemoveHealthRecordState) _then;

  /// Create a copy of EditRemoveHealthRecordState
  /// with the given fields replaced by the non-null parameter values.
  @override
  @pragma('vm:prefer-inline')
  $Res call({
    Object? status = null,
    Object? healthRecordModel = freezed,
    Object? error = freezed,
  }) {
    return _then(_EditRemoveHealthRecordState(
      status: null == status
          ? _self.status
          : status // ignore: cast_nullable_to_non_nullable
              as Statuses,
      healthRecordModel: freezed == healthRecordModel
          ? _self.healthRecordModel
          : healthRecordModel // ignore: cast_nullable_to_non_nullable
              as HealthRecordModel?,
      error: freezed == error
          ? _self.error
          : error // ignore: cast_nullable_to_non_nullable
              as Failure?,
    ));
  }
}

// dart format on
