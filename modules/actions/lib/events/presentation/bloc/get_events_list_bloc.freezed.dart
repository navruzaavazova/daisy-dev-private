// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'get_events_list_bloc.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// dart format off
T _$identity<T>(T value) => value;

/// @nodoc
mixin _$GetEventsListState {
  Statuses get status;
  EventsListResponseModel? get eventsList;
  Failure? get error;

  /// Create a copy of GetEventsListState
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  @pragma('vm:prefer-inline')
  $GetEventsListStateCopyWith<GetEventsListState> get copyWith =>
      _$GetEventsListStateCopyWithImpl<GetEventsListState>(
          this as GetEventsListState, _$identity);

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is GetEventsListState &&
            (identical(other.status, status) || other.status == status) &&
            (identical(other.eventsList, eventsList) ||
                other.eventsList == eventsList) &&
            (identical(other.error, error) || other.error == error));
  }

  @override
  int get hashCode => Object.hash(runtimeType, status, eventsList, error);

  @override
  String toString() {
    return 'GetEventsListState(status: $status, eventsList: $eventsList, error: $error)';
  }
}

/// @nodoc
abstract mixin class $GetEventsListStateCopyWith<$Res> {
  factory $GetEventsListStateCopyWith(
          GetEventsListState value, $Res Function(GetEventsListState) _then) =
      _$GetEventsListStateCopyWithImpl;
  @useResult
  $Res call(
      {Statuses status, EventsListResponseModel? eventsList, Failure? error});
}

/// @nodoc
class _$GetEventsListStateCopyWithImpl<$Res>
    implements $GetEventsListStateCopyWith<$Res> {
  _$GetEventsListStateCopyWithImpl(this._self, this._then);

  final GetEventsListState _self;
  final $Res Function(GetEventsListState) _then;

  /// Create a copy of GetEventsListState
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? status = null,
    Object? eventsList = freezed,
    Object? error = freezed,
  }) {
    return _then(_self.copyWith(
      status: null == status
          ? _self.status
          : status // ignore: cast_nullable_to_non_nullable
              as Statuses,
      eventsList: freezed == eventsList
          ? _self.eventsList
          : eventsList // ignore: cast_nullable_to_non_nullable
              as EventsListResponseModel?,
      error: freezed == error
          ? _self.error
          : error // ignore: cast_nullable_to_non_nullable
              as Failure?,
    ));
  }
}

/// Adds pattern-matching-related methods to [GetEventsListState].
extension GetEventsListStatePatterns on GetEventsListState {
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
    TResult Function(_GetEventsListState value)? $default, {
    required TResult orElse(),
  }) {
    final _that = this;
    switch (_that) {
      case _GetEventsListState() when $default != null:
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
    TResult Function(_GetEventsListState value) $default,
  ) {
    final _that = this;
    switch (_that) {
      case _GetEventsListState():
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
    TResult? Function(_GetEventsListState value)? $default,
  ) {
    final _that = this;
    switch (_that) {
      case _GetEventsListState() when $default != null:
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
    TResult Function(Statuses status, EventsListResponseModel? eventsList,
            Failure? error)?
        $default, {
    required TResult orElse(),
  }) {
    final _that = this;
    switch (_that) {
      case _GetEventsListState() when $default != null:
        return $default(_that.status, _that.eventsList, _that.error);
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
    TResult Function(Statuses status, EventsListResponseModel? eventsList,
            Failure? error)
        $default,
  ) {
    final _that = this;
    switch (_that) {
      case _GetEventsListState():
        return $default(_that.status, _that.eventsList, _that.error);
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
    TResult? Function(Statuses status, EventsListResponseModel? eventsList,
            Failure? error)?
        $default,
  ) {
    final _that = this;
    switch (_that) {
      case _GetEventsListState() when $default != null:
        return $default(_that.status, _that.eventsList, _that.error);
      case _:
        return null;
    }
  }
}

/// @nodoc

class _GetEventsListState extends GetEventsListState {
  const _GetEventsListState(
      {this.status = Statuses.initial, this.eventsList, this.error})
      : super._();

  @override
  @JsonKey()
  final Statuses status;
  @override
  final EventsListResponseModel? eventsList;
  @override
  final Failure? error;

  /// Create a copy of GetEventsListState
  /// with the given fields replaced by the non-null parameter values.
  @override
  @JsonKey(includeFromJson: false, includeToJson: false)
  @pragma('vm:prefer-inline')
  _$GetEventsListStateCopyWith<_GetEventsListState> get copyWith =>
      __$GetEventsListStateCopyWithImpl<_GetEventsListState>(this, _$identity);

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _GetEventsListState &&
            (identical(other.status, status) || other.status == status) &&
            (identical(other.eventsList, eventsList) ||
                other.eventsList == eventsList) &&
            (identical(other.error, error) || other.error == error));
  }

  @override
  int get hashCode => Object.hash(runtimeType, status, eventsList, error);

  @override
  String toString() {
    return 'GetEventsListState(status: $status, eventsList: $eventsList, error: $error)';
  }
}

/// @nodoc
abstract mixin class _$GetEventsListStateCopyWith<$Res>
    implements $GetEventsListStateCopyWith<$Res> {
  factory _$GetEventsListStateCopyWith(
          _GetEventsListState value, $Res Function(_GetEventsListState) _then) =
      __$GetEventsListStateCopyWithImpl;
  @override
  @useResult
  $Res call(
      {Statuses status, EventsListResponseModel? eventsList, Failure? error});
}

/// @nodoc
class __$GetEventsListStateCopyWithImpl<$Res>
    implements _$GetEventsListStateCopyWith<$Res> {
  __$GetEventsListStateCopyWithImpl(this._self, this._then);

  final _GetEventsListState _self;
  final $Res Function(_GetEventsListState) _then;

  /// Create a copy of GetEventsListState
  /// with the given fields replaced by the non-null parameter values.
  @override
  @pragma('vm:prefer-inline')
  $Res call({
    Object? status = null,
    Object? eventsList = freezed,
    Object? error = freezed,
  }) {
    return _then(_GetEventsListState(
      status: null == status
          ? _self.status
          : status // ignore: cast_nullable_to_non_nullable
              as Statuses,
      eventsList: freezed == eventsList
          ? _self.eventsList
          : eventsList // ignore: cast_nullable_to_non_nullable
              as EventsListResponseModel?,
      error: freezed == error
          ? _self.error
          : error // ignore: cast_nullable_to_non_nullable
              as Failure?,
    ));
  }
}

// dart format on
