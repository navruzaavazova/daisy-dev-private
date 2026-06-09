// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'plan_meet_up_bloc.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// dart format off
T _$identity<T>(T value) => value;

/// @nodoc
mixin _$PlanMeetUpState {
  Statuses get status;
  PlanMeetUpParams? get params;

  /// Id of the event just created (null on update) — used to link the
  /// mirrored device-calendar entry.
  int? get createdEventId;
  Failure? get error;

  /// Create a copy of PlanMeetUpState
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  @pragma('vm:prefer-inline')
  $PlanMeetUpStateCopyWith<PlanMeetUpState> get copyWith =>
      _$PlanMeetUpStateCopyWithImpl<PlanMeetUpState>(
          this as PlanMeetUpState, _$identity);

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is PlanMeetUpState &&
            (identical(other.status, status) || other.status == status) &&
            (identical(other.params, params) || other.params == params) &&
            (identical(other.createdEventId, createdEventId) ||
                other.createdEventId == createdEventId) &&
            (identical(other.error, error) || other.error == error));
  }

  @override
  int get hashCode =>
      Object.hash(runtimeType, status, params, createdEventId, error);

  @override
  String toString() {
    return 'PlanMeetUpState(status: $status, params: $params, createdEventId: $createdEventId, error: $error)';
  }
}

/// @nodoc
abstract mixin class $PlanMeetUpStateCopyWith<$Res> {
  factory $PlanMeetUpStateCopyWith(
          PlanMeetUpState value, $Res Function(PlanMeetUpState) _then) =
      _$PlanMeetUpStateCopyWithImpl;
  @useResult
  $Res call(
      {Statuses status,
      PlanMeetUpParams? params,
      int? createdEventId,
      Failure? error});
}

/// @nodoc
class _$PlanMeetUpStateCopyWithImpl<$Res>
    implements $PlanMeetUpStateCopyWith<$Res> {
  _$PlanMeetUpStateCopyWithImpl(this._self, this._then);

  final PlanMeetUpState _self;
  final $Res Function(PlanMeetUpState) _then;

  /// Create a copy of PlanMeetUpState
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? status = null,
    Object? params = freezed,
    Object? createdEventId = freezed,
    Object? error = freezed,
  }) {
    return _then(_self.copyWith(
      status: null == status
          ? _self.status
          : status // ignore: cast_nullable_to_non_nullable
              as Statuses,
      params: freezed == params
          ? _self.params
          : params // ignore: cast_nullable_to_non_nullable
              as PlanMeetUpParams?,
      createdEventId: freezed == createdEventId
          ? _self.createdEventId
          : createdEventId // ignore: cast_nullable_to_non_nullable
              as int?,
      error: freezed == error
          ? _self.error
          : error // ignore: cast_nullable_to_non_nullable
              as Failure?,
    ));
  }
}

/// Adds pattern-matching-related methods to [PlanMeetUpState].
extension PlanMeetUpStatePatterns on PlanMeetUpState {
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
    TResult Function(_PlanMeetUpState value)? $default, {
    required TResult orElse(),
  }) {
    final _that = this;
    switch (_that) {
      case _PlanMeetUpState() when $default != null:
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
    TResult Function(_PlanMeetUpState value) $default,
  ) {
    final _that = this;
    switch (_that) {
      case _PlanMeetUpState():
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
    TResult? Function(_PlanMeetUpState value)? $default,
  ) {
    final _that = this;
    switch (_that) {
      case _PlanMeetUpState() when $default != null:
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
    TResult Function(Statuses status, PlanMeetUpParams? params,
            int? createdEventId, Failure? error)?
        $default, {
    required TResult orElse(),
  }) {
    final _that = this;
    switch (_that) {
      case _PlanMeetUpState() when $default != null:
        return $default(
            _that.status, _that.params, _that.createdEventId, _that.error);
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
    TResult Function(Statuses status, PlanMeetUpParams? params,
            int? createdEventId, Failure? error)
        $default,
  ) {
    final _that = this;
    switch (_that) {
      case _PlanMeetUpState():
        return $default(
            _that.status, _that.params, _that.createdEventId, _that.error);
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
    TResult? Function(Statuses status, PlanMeetUpParams? params,
            int? createdEventId, Failure? error)?
        $default,
  ) {
    final _that = this;
    switch (_that) {
      case _PlanMeetUpState() when $default != null:
        return $default(
            _that.status, _that.params, _that.createdEventId, _that.error);
      case _:
        return null;
    }
  }
}

/// @nodoc

class _PlanMeetUpState extends PlanMeetUpState {
  const _PlanMeetUpState(
      {this.status = Statuses.initial,
      this.params,
      this.createdEventId,
      this.error})
      : super._();

  @override
  @JsonKey()
  final Statuses status;
  @override
  final PlanMeetUpParams? params;

  /// Id of the event just created (null on update) — used to link the
  /// mirrored device-calendar entry.
  @override
  final int? createdEventId;
  @override
  final Failure? error;

  /// Create a copy of PlanMeetUpState
  /// with the given fields replaced by the non-null parameter values.
  @override
  @JsonKey(includeFromJson: false, includeToJson: false)
  @pragma('vm:prefer-inline')
  _$PlanMeetUpStateCopyWith<_PlanMeetUpState> get copyWith =>
      __$PlanMeetUpStateCopyWithImpl<_PlanMeetUpState>(this, _$identity);

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _PlanMeetUpState &&
            (identical(other.status, status) || other.status == status) &&
            (identical(other.params, params) || other.params == params) &&
            (identical(other.createdEventId, createdEventId) ||
                other.createdEventId == createdEventId) &&
            (identical(other.error, error) || other.error == error));
  }

  @override
  int get hashCode =>
      Object.hash(runtimeType, status, params, createdEventId, error);

  @override
  String toString() {
    return 'PlanMeetUpState(status: $status, params: $params, createdEventId: $createdEventId, error: $error)';
  }
}

/// @nodoc
abstract mixin class _$PlanMeetUpStateCopyWith<$Res>
    implements $PlanMeetUpStateCopyWith<$Res> {
  factory _$PlanMeetUpStateCopyWith(
          _PlanMeetUpState value, $Res Function(_PlanMeetUpState) _then) =
      __$PlanMeetUpStateCopyWithImpl;
  @override
  @useResult
  $Res call(
      {Statuses status,
      PlanMeetUpParams? params,
      int? createdEventId,
      Failure? error});
}

/// @nodoc
class __$PlanMeetUpStateCopyWithImpl<$Res>
    implements _$PlanMeetUpStateCopyWith<$Res> {
  __$PlanMeetUpStateCopyWithImpl(this._self, this._then);

  final _PlanMeetUpState _self;
  final $Res Function(_PlanMeetUpState) _then;

  /// Create a copy of PlanMeetUpState
  /// with the given fields replaced by the non-null parameter values.
  @override
  @pragma('vm:prefer-inline')
  $Res call({
    Object? status = null,
    Object? params = freezed,
    Object? createdEventId = freezed,
    Object? error = freezed,
  }) {
    return _then(_PlanMeetUpState(
      status: null == status
          ? _self.status
          : status // ignore: cast_nullable_to_non_nullable
              as Statuses,
      params: freezed == params
          ? _self.params
          : params // ignore: cast_nullable_to_non_nullable
              as PlanMeetUpParams?,
      createdEventId: freezed == createdEventId
          ? _self.createdEventId
          : createdEventId // ignore: cast_nullable_to_non_nullable
              as int?,
      error: freezed == error
          ? _self.error
          : error // ignore: cast_nullable_to_non_nullable
              as Failure?,
    ));
  }
}

// dart format on
