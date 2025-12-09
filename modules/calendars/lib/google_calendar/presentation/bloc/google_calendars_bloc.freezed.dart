// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'google_calendars_bloc.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// dart format off
T _$identity<T>(T value) => value;

/// @nodoc
mixin _$GoogleCalendarsState {
  Failure? get error;
  List<GoogleCalendarsModel>? get calendars;
  Statuses get status;

  /// Create a copy of GoogleCalendarsState
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  @pragma('vm:prefer-inline')
  $GoogleCalendarsStateCopyWith<GoogleCalendarsState> get copyWith =>
      _$GoogleCalendarsStateCopyWithImpl<GoogleCalendarsState>(
          this as GoogleCalendarsState, _$identity);

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is GoogleCalendarsState &&
            (identical(other.error, error) || other.error == error) &&
            const DeepCollectionEquality().equals(other.calendars, calendars) &&
            (identical(other.status, status) || other.status == status));
  }

  @override
  int get hashCode => Object.hash(runtimeType, error,
      const DeepCollectionEquality().hash(calendars), status);

  @override
  String toString() {
    return 'GoogleCalendarsState(error: $error, calendars: $calendars, status: $status)';
  }
}

/// @nodoc
abstract mixin class $GoogleCalendarsStateCopyWith<$Res> {
  factory $GoogleCalendarsStateCopyWith(GoogleCalendarsState value,
          $Res Function(GoogleCalendarsState) _then) =
      _$GoogleCalendarsStateCopyWithImpl;
  @useResult
  $Res call(
      {Failure? error, List<GoogleCalendarsModel>? calendars, Statuses status});
}

/// @nodoc
class _$GoogleCalendarsStateCopyWithImpl<$Res>
    implements $GoogleCalendarsStateCopyWith<$Res> {
  _$GoogleCalendarsStateCopyWithImpl(this._self, this._then);

  final GoogleCalendarsState _self;
  final $Res Function(GoogleCalendarsState) _then;

  /// Create a copy of GoogleCalendarsState
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? error = freezed,
    Object? calendars = freezed,
    Object? status = null,
  }) {
    return _then(_self.copyWith(
      error: freezed == error
          ? _self.error
          : error // ignore: cast_nullable_to_non_nullable
              as Failure?,
      calendars: freezed == calendars
          ? _self.calendars
          : calendars // ignore: cast_nullable_to_non_nullable
              as List<GoogleCalendarsModel>?,
      status: null == status
          ? _self.status
          : status // ignore: cast_nullable_to_non_nullable
              as Statuses,
    ));
  }
}

/// Adds pattern-matching-related methods to [GoogleCalendarsState].
extension GoogleCalendarsStatePatterns on GoogleCalendarsState {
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
    TResult Function(_GoogleCalendarsState value)? $default, {
    required TResult orElse(),
  }) {
    final _that = this;
    switch (_that) {
      case _GoogleCalendarsState() when $default != null:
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
    TResult Function(_GoogleCalendarsState value) $default,
  ) {
    final _that = this;
    switch (_that) {
      case _GoogleCalendarsState():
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
    TResult? Function(_GoogleCalendarsState value)? $default,
  ) {
    final _that = this;
    switch (_that) {
      case _GoogleCalendarsState() when $default != null:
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
    TResult Function(Failure? error, List<GoogleCalendarsModel>? calendars,
            Statuses status)?
        $default, {
    required TResult orElse(),
  }) {
    final _that = this;
    switch (_that) {
      case _GoogleCalendarsState() when $default != null:
        return $default(_that.error, _that.calendars, _that.status);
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
    TResult Function(Failure? error, List<GoogleCalendarsModel>? calendars,
            Statuses status)
        $default,
  ) {
    final _that = this;
    switch (_that) {
      case _GoogleCalendarsState():
        return $default(_that.error, _that.calendars, _that.status);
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
    TResult? Function(Failure? error, List<GoogleCalendarsModel>? calendars,
            Statuses status)?
        $default,
  ) {
    final _that = this;
    switch (_that) {
      case _GoogleCalendarsState() when $default != null:
        return $default(_that.error, _that.calendars, _that.status);
      case _:
        return null;
    }
  }
}

/// @nodoc

class _GoogleCalendarsState extends GoogleCalendarsState {
  const _GoogleCalendarsState(
      {this.error,
      final List<GoogleCalendarsModel>? calendars,
      this.status = Statuses.initial})
      : _calendars = calendars,
        super._();

  @override
  final Failure? error;
  final List<GoogleCalendarsModel>? _calendars;
  @override
  List<GoogleCalendarsModel>? get calendars {
    final value = _calendars;
    if (value == null) return null;
    if (_calendars is EqualUnmodifiableListView) return _calendars;
    // ignore: implicit_dynamic_type
    return EqualUnmodifiableListView(value);
  }

  @override
  @JsonKey()
  final Statuses status;

  /// Create a copy of GoogleCalendarsState
  /// with the given fields replaced by the non-null parameter values.
  @override
  @JsonKey(includeFromJson: false, includeToJson: false)
  @pragma('vm:prefer-inline')
  _$GoogleCalendarsStateCopyWith<_GoogleCalendarsState> get copyWith =>
      __$GoogleCalendarsStateCopyWithImpl<_GoogleCalendarsState>(
          this, _$identity);

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _GoogleCalendarsState &&
            (identical(other.error, error) || other.error == error) &&
            const DeepCollectionEquality()
                .equals(other._calendars, _calendars) &&
            (identical(other.status, status) || other.status == status));
  }

  @override
  int get hashCode => Object.hash(runtimeType, error,
      const DeepCollectionEquality().hash(_calendars), status);

  @override
  String toString() {
    return 'GoogleCalendarsState(error: $error, calendars: $calendars, status: $status)';
  }
}

/// @nodoc
abstract mixin class _$GoogleCalendarsStateCopyWith<$Res>
    implements $GoogleCalendarsStateCopyWith<$Res> {
  factory _$GoogleCalendarsStateCopyWith(_GoogleCalendarsState value,
          $Res Function(_GoogleCalendarsState) _then) =
      __$GoogleCalendarsStateCopyWithImpl;
  @override
  @useResult
  $Res call(
      {Failure? error, List<GoogleCalendarsModel>? calendars, Statuses status});
}

/// @nodoc
class __$GoogleCalendarsStateCopyWithImpl<$Res>
    implements _$GoogleCalendarsStateCopyWith<$Res> {
  __$GoogleCalendarsStateCopyWithImpl(this._self, this._then);

  final _GoogleCalendarsState _self;
  final $Res Function(_GoogleCalendarsState) _then;

  /// Create a copy of GoogleCalendarsState
  /// with the given fields replaced by the non-null parameter values.
  @override
  @pragma('vm:prefer-inline')
  $Res call({
    Object? error = freezed,
    Object? calendars = freezed,
    Object? status = null,
  }) {
    return _then(_GoogleCalendarsState(
      error: freezed == error
          ? _self.error
          : error // ignore: cast_nullable_to_non_nullable
              as Failure?,
      calendars: freezed == calendars
          ? _self._calendars
          : calendars // ignore: cast_nullable_to_non_nullable
              as List<GoogleCalendarsModel>?,
      status: null == status
          ? _self.status
          : status // ignore: cast_nullable_to_non_nullable
              as Statuses,
    ));
  }
}

// dart format on
