// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'google_calendar_sync_bloc.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// dart format off
T _$identity<T>(T value) => value;

/// @nodoc
mixin _$GoogleCalendarSyncState {
  Failure? get error;
  bool? get syncEnabled;
  String? get calendarId;
  Statuses get status;

  /// Create a copy of GoogleCalendarSyncState
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  @pragma('vm:prefer-inline')
  $GoogleCalendarSyncStateCopyWith<GoogleCalendarSyncState> get copyWith =>
      _$GoogleCalendarSyncStateCopyWithImpl<GoogleCalendarSyncState>(
          this as GoogleCalendarSyncState, _$identity);

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is GoogleCalendarSyncState &&
            (identical(other.error, error) || other.error == error) &&
            (identical(other.syncEnabled, syncEnabled) ||
                other.syncEnabled == syncEnabled) &&
            (identical(other.calendarId, calendarId) ||
                other.calendarId == calendarId) &&
            (identical(other.status, status) || other.status == status));
  }

  @override
  int get hashCode =>
      Object.hash(runtimeType, error, syncEnabled, calendarId, status);

  @override
  String toString() {
    return 'GoogleCalendarSyncState(error: $error, syncEnabled: $syncEnabled, calendarId: $calendarId, status: $status)';
  }
}

/// @nodoc
abstract mixin class $GoogleCalendarSyncStateCopyWith<$Res> {
  factory $GoogleCalendarSyncStateCopyWith(GoogleCalendarSyncState value,
          $Res Function(GoogleCalendarSyncState) _then) =
      _$GoogleCalendarSyncStateCopyWithImpl;
  @useResult
  $Res call(
      {Failure? error, bool? syncEnabled, String? calendarId, Statuses status});
}

/// @nodoc
class _$GoogleCalendarSyncStateCopyWithImpl<$Res>
    implements $GoogleCalendarSyncStateCopyWith<$Res> {
  _$GoogleCalendarSyncStateCopyWithImpl(this._self, this._then);

  final GoogleCalendarSyncState _self;
  final $Res Function(GoogleCalendarSyncState) _then;

  /// Create a copy of GoogleCalendarSyncState
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? error = freezed,
    Object? syncEnabled = freezed,
    Object? calendarId = freezed,
    Object? status = null,
  }) {
    return _then(_self.copyWith(
      error: freezed == error
          ? _self.error
          : error // ignore: cast_nullable_to_non_nullable
              as Failure?,
      syncEnabled: freezed == syncEnabled
          ? _self.syncEnabled
          : syncEnabled // ignore: cast_nullable_to_non_nullable
              as bool?,
      calendarId: freezed == calendarId
          ? _self.calendarId
          : calendarId // ignore: cast_nullable_to_non_nullable
              as String?,
      status: null == status
          ? _self.status
          : status // ignore: cast_nullable_to_non_nullable
              as Statuses,
    ));
  }
}

/// Adds pattern-matching-related methods to [GoogleCalendarSyncState].
extension GoogleCalendarSyncStatePatterns on GoogleCalendarSyncState {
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
    TResult Function(_GoogleCalendarSyncState value)? $default, {
    required TResult orElse(),
  }) {
    final _that = this;
    switch (_that) {
      case _GoogleCalendarSyncState() when $default != null:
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
    TResult Function(_GoogleCalendarSyncState value) $default,
  ) {
    final _that = this;
    switch (_that) {
      case _GoogleCalendarSyncState():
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
    TResult? Function(_GoogleCalendarSyncState value)? $default,
  ) {
    final _that = this;
    switch (_that) {
      case _GoogleCalendarSyncState() when $default != null:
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
    TResult Function(Failure? error, bool? syncEnabled, String? calendarId,
            Statuses status)?
        $default, {
    required TResult orElse(),
  }) {
    final _that = this;
    switch (_that) {
      case _GoogleCalendarSyncState() when $default != null:
        return $default(
            _that.error, _that.syncEnabled, _that.calendarId, _that.status);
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
    TResult Function(Failure? error, bool? syncEnabled, String? calendarId,
            Statuses status)
        $default,
  ) {
    final _that = this;
    switch (_that) {
      case _GoogleCalendarSyncState():
        return $default(
            _that.error, _that.syncEnabled, _that.calendarId, _that.status);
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
    TResult? Function(Failure? error, bool? syncEnabled, String? calendarId,
            Statuses status)?
        $default,
  ) {
    final _that = this;
    switch (_that) {
      case _GoogleCalendarSyncState() when $default != null:
        return $default(
            _that.error, _that.syncEnabled, _that.calendarId, _that.status);
      case _:
        return null;
    }
  }
}

/// @nodoc

class _GoogleCalendarSyncState extends GoogleCalendarSyncState {
  const _GoogleCalendarSyncState(
      {this.error,
      this.syncEnabled,
      this.calendarId,
      this.status = Statuses.initial})
      : super._();

  @override
  final Failure? error;
  @override
  final bool? syncEnabled;
  @override
  final String? calendarId;
  @override
  @JsonKey()
  final Statuses status;

  /// Create a copy of GoogleCalendarSyncState
  /// with the given fields replaced by the non-null parameter values.
  @override
  @JsonKey(includeFromJson: false, includeToJson: false)
  @pragma('vm:prefer-inline')
  _$GoogleCalendarSyncStateCopyWith<_GoogleCalendarSyncState> get copyWith =>
      __$GoogleCalendarSyncStateCopyWithImpl<_GoogleCalendarSyncState>(
          this, _$identity);

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _GoogleCalendarSyncState &&
            (identical(other.error, error) || other.error == error) &&
            (identical(other.syncEnabled, syncEnabled) ||
                other.syncEnabled == syncEnabled) &&
            (identical(other.calendarId, calendarId) ||
                other.calendarId == calendarId) &&
            (identical(other.status, status) || other.status == status));
  }

  @override
  int get hashCode =>
      Object.hash(runtimeType, error, syncEnabled, calendarId, status);

  @override
  String toString() {
    return 'GoogleCalendarSyncState(error: $error, syncEnabled: $syncEnabled, calendarId: $calendarId, status: $status)';
  }
}

/// @nodoc
abstract mixin class _$GoogleCalendarSyncStateCopyWith<$Res>
    implements $GoogleCalendarSyncStateCopyWith<$Res> {
  factory _$GoogleCalendarSyncStateCopyWith(_GoogleCalendarSyncState value,
          $Res Function(_GoogleCalendarSyncState) _then) =
      __$GoogleCalendarSyncStateCopyWithImpl;
  @override
  @useResult
  $Res call(
      {Failure? error, bool? syncEnabled, String? calendarId, Statuses status});
}

/// @nodoc
class __$GoogleCalendarSyncStateCopyWithImpl<$Res>
    implements _$GoogleCalendarSyncStateCopyWith<$Res> {
  __$GoogleCalendarSyncStateCopyWithImpl(this._self, this._then);

  final _GoogleCalendarSyncState _self;
  final $Res Function(_GoogleCalendarSyncState) _then;

  /// Create a copy of GoogleCalendarSyncState
  /// with the given fields replaced by the non-null parameter values.
  @override
  @pragma('vm:prefer-inline')
  $Res call({
    Object? error = freezed,
    Object? syncEnabled = freezed,
    Object? calendarId = freezed,
    Object? status = null,
  }) {
    return _then(_GoogleCalendarSyncState(
      error: freezed == error
          ? _self.error
          : error // ignore: cast_nullable_to_non_nullable
              as Failure?,
      syncEnabled: freezed == syncEnabled
          ? _self.syncEnabled
          : syncEnabled // ignore: cast_nullable_to_non_nullable
              as bool?,
      calendarId: freezed == calendarId
          ? _self.calendarId
          : calendarId // ignore: cast_nullable_to_non_nullable
              as String?,
      status: null == status
          ? _self.status
          : status // ignore: cast_nullable_to_non_nullable
              as Statuses,
    ));
  }
}

// dart format on
