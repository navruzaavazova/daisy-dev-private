// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'garmin_sync_bloc.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// dart format off
T _$identity<T>(T value) => value;

/// @nodoc
mixin _$GarminSyncState {
  Failure? get error;
  GarminModel? get url;
  Statuses get status;
  Statuses get disconnectStatus;

  /// Create a copy of GarminSyncState
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  @pragma('vm:prefer-inline')
  $GarminSyncStateCopyWith<GarminSyncState> get copyWith =>
      _$GarminSyncStateCopyWithImpl<GarminSyncState>(
          this as GarminSyncState, _$identity);

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is GarminSyncState &&
            (identical(other.error, error) || other.error == error) &&
            (identical(other.url, url) || other.url == url) &&
            (identical(other.status, status) || other.status == status) &&
            (identical(other.disconnectStatus, disconnectStatus) ||
                other.disconnectStatus == disconnectStatus));
  }

  @override
  int get hashCode =>
      Object.hash(runtimeType, error, url, status, disconnectStatus);

  @override
  String toString() {
    return 'GarminSyncState(error: $error, url: $url, status: $status, disconnectStatus: $disconnectStatus)';
  }
}

/// @nodoc
abstract mixin class $GarminSyncStateCopyWith<$Res> {
  factory $GarminSyncStateCopyWith(
          GarminSyncState value, $Res Function(GarminSyncState) _then) =
      _$GarminSyncStateCopyWithImpl;
  @useResult
  $Res call(
      {Failure? error,
      GarminModel? url,
      Statuses status,
      Statuses disconnectStatus});
}

/// @nodoc
class _$GarminSyncStateCopyWithImpl<$Res>
    implements $GarminSyncStateCopyWith<$Res> {
  _$GarminSyncStateCopyWithImpl(this._self, this._then);

  final GarminSyncState _self;
  final $Res Function(GarminSyncState) _then;

  /// Create a copy of GarminSyncState
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? error = freezed,
    Object? url = freezed,
    Object? status = null,
    Object? disconnectStatus = null,
  }) {
    return _then(_self.copyWith(
      error: freezed == error
          ? _self.error
          : error // ignore: cast_nullable_to_non_nullable
              as Failure?,
      url: freezed == url
          ? _self.url
          : url // ignore: cast_nullable_to_non_nullable
              as GarminModel?,
      status: null == status
          ? _self.status
          : status // ignore: cast_nullable_to_non_nullable
              as Statuses,
      disconnectStatus: null == disconnectStatus
          ? _self.disconnectStatus
          : disconnectStatus // ignore: cast_nullable_to_non_nullable
              as Statuses,
    ));
  }
}

/// Adds pattern-matching-related methods to [GarminSyncState].
extension GarminSyncStatePatterns on GarminSyncState {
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
    TResult Function(_GarminSyncState value)? $default, {
    required TResult orElse(),
  }) {
    final _that = this;
    switch (_that) {
      case _GarminSyncState() when $default != null:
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
    TResult Function(_GarminSyncState value) $default,
  ) {
    final _that = this;
    switch (_that) {
      case _GarminSyncState():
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
    TResult? Function(_GarminSyncState value)? $default,
  ) {
    final _that = this;
    switch (_that) {
      case _GarminSyncState() when $default != null:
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
    TResult Function(Failure? error, GarminModel? url, Statuses status,
            Statuses disconnectStatus)?
        $default, {
    required TResult orElse(),
  }) {
    final _that = this;
    switch (_that) {
      case _GarminSyncState() when $default != null:
        return $default(
            _that.error, _that.url, _that.status, _that.disconnectStatus);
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
    TResult Function(Failure? error, GarminModel? url, Statuses status,
            Statuses disconnectStatus)
        $default,
  ) {
    final _that = this;
    switch (_that) {
      case _GarminSyncState():
        return $default(
            _that.error, _that.url, _that.status, _that.disconnectStatus);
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
    TResult? Function(Failure? error, GarminModel? url, Statuses status,
            Statuses disconnectStatus)?
        $default,
  ) {
    final _that = this;
    switch (_that) {
      case _GarminSyncState() when $default != null:
        return $default(
            _that.error, _that.url, _that.status, _that.disconnectStatus);
      case _:
        return null;
    }
  }
}

/// @nodoc

class _GarminSyncState extends GarminSyncState {
  const _GarminSyncState(
      {this.error,
      this.url,
      this.status = Statuses.initial,
      this.disconnectStatus = Statuses.initial})
      : super._();

  @override
  final Failure? error;
  @override
  final GarminModel? url;
  @override
  @JsonKey()
  final Statuses status;
  @override
  @JsonKey()
  final Statuses disconnectStatus;

  /// Create a copy of GarminSyncState
  /// with the given fields replaced by the non-null parameter values.
  @override
  @JsonKey(includeFromJson: false, includeToJson: false)
  @pragma('vm:prefer-inline')
  _$GarminSyncStateCopyWith<_GarminSyncState> get copyWith =>
      __$GarminSyncStateCopyWithImpl<_GarminSyncState>(this, _$identity);

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _GarminSyncState &&
            (identical(other.error, error) || other.error == error) &&
            (identical(other.url, url) || other.url == url) &&
            (identical(other.status, status) || other.status == status) &&
            (identical(other.disconnectStatus, disconnectStatus) ||
                other.disconnectStatus == disconnectStatus));
  }

  @override
  int get hashCode =>
      Object.hash(runtimeType, error, url, status, disconnectStatus);

  @override
  String toString() {
    return 'GarminSyncState(error: $error, url: $url, status: $status, disconnectStatus: $disconnectStatus)';
  }
}

/// @nodoc
abstract mixin class _$GarminSyncStateCopyWith<$Res>
    implements $GarminSyncStateCopyWith<$Res> {
  factory _$GarminSyncStateCopyWith(
          _GarminSyncState value, $Res Function(_GarminSyncState) _then) =
      __$GarminSyncStateCopyWithImpl;
  @override
  @useResult
  $Res call(
      {Failure? error,
      GarminModel? url,
      Statuses status,
      Statuses disconnectStatus});
}

/// @nodoc
class __$GarminSyncStateCopyWithImpl<$Res>
    implements _$GarminSyncStateCopyWith<$Res> {
  __$GarminSyncStateCopyWithImpl(this._self, this._then);

  final _GarminSyncState _self;
  final $Res Function(_GarminSyncState) _then;

  /// Create a copy of GarminSyncState
  /// with the given fields replaced by the non-null parameter values.
  @override
  @pragma('vm:prefer-inline')
  $Res call({
    Object? error = freezed,
    Object? url = freezed,
    Object? status = null,
    Object? disconnectStatus = null,
  }) {
    return _then(_GarminSyncState(
      error: freezed == error
          ? _self.error
          : error // ignore: cast_nullable_to_non_nullable
              as Failure?,
      url: freezed == url
          ? _self.url
          : url // ignore: cast_nullable_to_non_nullable
              as GarminModel?,
      status: null == status
          ? _self.status
          : status // ignore: cast_nullable_to_non_nullable
              as Statuses,
      disconnectStatus: null == disconnectStatus
          ? _self.disconnectStatus
          : disconnectStatus // ignore: cast_nullable_to_non_nullable
              as Statuses,
    ));
  }
}

// dart format on
