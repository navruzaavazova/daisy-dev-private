// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'get_apple_events_bloc.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// dart format off
T _$identity<T>(T value) => value;

/// @nodoc
mixin _$GetAppleEventsState {
  Statuses get status;
  List<AppleEventModel>? get events;
  Failure? get error;

  /// Create a copy of GetAppleEventsState
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  @pragma('vm:prefer-inline')
  $GetAppleEventsStateCopyWith<GetAppleEventsState> get copyWith =>
      _$GetAppleEventsStateCopyWithImpl<GetAppleEventsState>(
          this as GetAppleEventsState, _$identity);

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is GetAppleEventsState &&
            (identical(other.status, status) || other.status == status) &&
            const DeepCollectionEquality().equals(other.events, events) &&
            (identical(other.error, error) || other.error == error));
  }

  @override
  int get hashCode => Object.hash(
      runtimeType, status, const DeepCollectionEquality().hash(events), error);

  @override
  String toString() {
    return 'GetAppleEventsState(status: $status, events: $events, error: $error)';
  }
}

/// @nodoc
abstract mixin class $GetAppleEventsStateCopyWith<$Res> {
  factory $GetAppleEventsStateCopyWith(
          GetAppleEventsState value, $Res Function(GetAppleEventsState) _then) =
      _$GetAppleEventsStateCopyWithImpl;
  @useResult
  $Res call({Statuses status, List<AppleEventModel>? events, Failure? error});
}

/// @nodoc
class _$GetAppleEventsStateCopyWithImpl<$Res>
    implements $GetAppleEventsStateCopyWith<$Res> {
  _$GetAppleEventsStateCopyWithImpl(this._self, this._then);

  final GetAppleEventsState _self;
  final $Res Function(GetAppleEventsState) _then;

  /// Create a copy of GetAppleEventsState
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? status = null,
    Object? events = freezed,
    Object? error = freezed,
  }) {
    return _then(_self.copyWith(
      status: null == status
          ? _self.status
          : status // ignore: cast_nullable_to_non_nullable
              as Statuses,
      events: freezed == events
          ? _self.events
          : events // ignore: cast_nullable_to_non_nullable
              as List<AppleEventModel>?,
      error: freezed == error
          ? _self.error
          : error // ignore: cast_nullable_to_non_nullable
              as Failure?,
    ));
  }
}

/// Adds pattern-matching-related methods to [GetAppleEventsState].
extension GetAppleEventsStatePatterns on GetAppleEventsState {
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
    TResult Function(_GetAppleEventsState value)? $default, {
    required TResult orElse(),
  }) {
    final _that = this;
    switch (_that) {
      case _GetAppleEventsState() when $default != null:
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
    TResult Function(_GetAppleEventsState value) $default,
  ) {
    final _that = this;
    switch (_that) {
      case _GetAppleEventsState():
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
    TResult? Function(_GetAppleEventsState value)? $default,
  ) {
    final _that = this;
    switch (_that) {
      case _GetAppleEventsState() when $default != null:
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
    TResult Function(
            Statuses status, List<AppleEventModel>? events, Failure? error)?
        $default, {
    required TResult orElse(),
  }) {
    final _that = this;
    switch (_that) {
      case _GetAppleEventsState() when $default != null:
        return $default(_that.status, _that.events, _that.error);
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
            Statuses status, List<AppleEventModel>? events, Failure? error)
        $default,
  ) {
    final _that = this;
    switch (_that) {
      case _GetAppleEventsState():
        return $default(_that.status, _that.events, _that.error);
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
    TResult? Function(
            Statuses status, List<AppleEventModel>? events, Failure? error)?
        $default,
  ) {
    final _that = this;
    switch (_that) {
      case _GetAppleEventsState() when $default != null:
        return $default(_that.status, _that.events, _that.error);
      case _:
        return null;
    }
  }
}

/// @nodoc

class _GetAppleEventsState extends GetAppleEventsState {
  const _GetAppleEventsState(
      {this.status = Statuses.initial,
      final List<AppleEventModel>? events,
      this.error})
      : _events = events,
        super._();

  @override
  @JsonKey()
  final Statuses status;
  final List<AppleEventModel>? _events;
  @override
  List<AppleEventModel>? get events {
    final value = _events;
    if (value == null) return null;
    if (_events is EqualUnmodifiableListView) return _events;
    // ignore: implicit_dynamic_type
    return EqualUnmodifiableListView(value);
  }

  @override
  final Failure? error;

  /// Create a copy of GetAppleEventsState
  /// with the given fields replaced by the non-null parameter values.
  @override
  @JsonKey(includeFromJson: false, includeToJson: false)
  @pragma('vm:prefer-inline')
  _$GetAppleEventsStateCopyWith<_GetAppleEventsState> get copyWith =>
      __$GetAppleEventsStateCopyWithImpl<_GetAppleEventsState>(
          this, _$identity);

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _GetAppleEventsState &&
            (identical(other.status, status) || other.status == status) &&
            const DeepCollectionEquality().equals(other._events, _events) &&
            (identical(other.error, error) || other.error == error));
  }

  @override
  int get hashCode => Object.hash(
      runtimeType, status, const DeepCollectionEquality().hash(_events), error);

  @override
  String toString() {
    return 'GetAppleEventsState(status: $status, events: $events, error: $error)';
  }
}

/// @nodoc
abstract mixin class _$GetAppleEventsStateCopyWith<$Res>
    implements $GetAppleEventsStateCopyWith<$Res> {
  factory _$GetAppleEventsStateCopyWith(_GetAppleEventsState value,
          $Res Function(_GetAppleEventsState) _then) =
      __$GetAppleEventsStateCopyWithImpl;
  @override
  @useResult
  $Res call({Statuses status, List<AppleEventModel>? events, Failure? error});
}

/// @nodoc
class __$GetAppleEventsStateCopyWithImpl<$Res>
    implements _$GetAppleEventsStateCopyWith<$Res> {
  __$GetAppleEventsStateCopyWithImpl(this._self, this._then);

  final _GetAppleEventsState _self;
  final $Res Function(_GetAppleEventsState) _then;

  /// Create a copy of GetAppleEventsState
  /// with the given fields replaced by the non-null parameter values.
  @override
  @pragma('vm:prefer-inline')
  $Res call({
    Object? status = null,
    Object? events = freezed,
    Object? error = freezed,
  }) {
    return _then(_GetAppleEventsState(
      status: null == status
          ? _self.status
          : status // ignore: cast_nullable_to_non_nullable
              as Statuses,
      events: freezed == events
          ? _self._events
          : events // ignore: cast_nullable_to_non_nullable
              as List<AppleEventModel>?,
      error: freezed == error
          ? _self.error
          : error // ignore: cast_nullable_to_non_nullable
              as Failure?,
    ));
  }
}

// dart format on
