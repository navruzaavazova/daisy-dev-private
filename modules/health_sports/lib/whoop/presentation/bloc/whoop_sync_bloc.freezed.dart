// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'whoop_sync_bloc.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// dart format off
T _$identity<T>(T value) => value;

/// @nodoc
mixin _$WhoopSyncState {
  Failure? get error;
  WhoopModel? get whoopDetail;
  Statuses get status;
  Statuses get disconnectStatus;

  /// Create a copy of WhoopSyncState
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  @pragma('vm:prefer-inline')
  $WhoopSyncStateCopyWith<WhoopSyncState> get copyWith =>
      _$WhoopSyncStateCopyWithImpl<WhoopSyncState>(
          this as WhoopSyncState, _$identity);

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is WhoopSyncState &&
            (identical(other.error, error) || other.error == error) &&
            (identical(other.whoopDetail, whoopDetail) ||
                other.whoopDetail == whoopDetail) &&
            (identical(other.status, status) || other.status == status) &&
            (identical(other.disconnectStatus, disconnectStatus) ||
                other.disconnectStatus == disconnectStatus));
  }

  @override
  int get hashCode =>
      Object.hash(runtimeType, error, whoopDetail, status, disconnectStatus);

  @override
  String toString() {
    return 'WhoopSyncState(error: $error, whoopDetail: $whoopDetail, status: $status, disconnectStatus: $disconnectStatus)';
  }
}

/// @nodoc
abstract mixin class $WhoopSyncStateCopyWith<$Res> {
  factory $WhoopSyncStateCopyWith(
          WhoopSyncState value, $Res Function(WhoopSyncState) _then) =
      _$WhoopSyncStateCopyWithImpl;
  @useResult
  $Res call(
      {Failure? error,
      WhoopModel? whoopDetail,
      Statuses status,
      Statuses disconnectStatus});
}

/// @nodoc
class _$WhoopSyncStateCopyWithImpl<$Res>
    implements $WhoopSyncStateCopyWith<$Res> {
  _$WhoopSyncStateCopyWithImpl(this._self, this._then);

  final WhoopSyncState _self;
  final $Res Function(WhoopSyncState) _then;

  /// Create a copy of WhoopSyncState
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? error = freezed,
    Object? whoopDetail = freezed,
    Object? status = null,
    Object? disconnectStatus = null,
  }) {
    return _then(_self.copyWith(
      error: freezed == error
          ? _self.error
          : error // ignore: cast_nullable_to_non_nullable
              as Failure?,
      whoopDetail: freezed == whoopDetail
          ? _self.whoopDetail
          : whoopDetail // ignore: cast_nullable_to_non_nullable
              as WhoopModel?,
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

/// Adds pattern-matching-related methods to [WhoopSyncState].
extension WhoopSyncStatePatterns on WhoopSyncState {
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
    TResult Function(_WhoopSyncState value)? $default, {
    required TResult orElse(),
  }) {
    final _that = this;
    switch (_that) {
      case _WhoopSyncState() when $default != null:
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
    TResult Function(_WhoopSyncState value) $default,
  ) {
    final _that = this;
    switch (_that) {
      case _WhoopSyncState():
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
    TResult? Function(_WhoopSyncState value)? $default,
  ) {
    final _that = this;
    switch (_that) {
      case _WhoopSyncState() when $default != null:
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
    TResult Function(Failure? error, WhoopModel? whoopDetail, Statuses status,
            Statuses disconnectStatus)?
        $default, {
    required TResult orElse(),
  }) {
    final _that = this;
    switch (_that) {
      case _WhoopSyncState() when $default != null:
        return $default(_that.error, _that.whoopDetail, _that.status,
            _that.disconnectStatus);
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
    TResult Function(Failure? error, WhoopModel? whoopDetail, Statuses status,
            Statuses disconnectStatus)
        $default,
  ) {
    final _that = this;
    switch (_that) {
      case _WhoopSyncState():
        return $default(_that.error, _that.whoopDetail, _that.status,
            _that.disconnectStatus);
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
    TResult? Function(Failure? error, WhoopModel? whoopDetail, Statuses status,
            Statuses disconnectStatus)?
        $default,
  ) {
    final _that = this;
    switch (_that) {
      case _WhoopSyncState() when $default != null:
        return $default(_that.error, _that.whoopDetail, _that.status,
            _that.disconnectStatus);
      case _:
        return null;
    }
  }
}

/// @nodoc

class _WhoopSyncState extends WhoopSyncState {
  const _WhoopSyncState(
      {this.error,
      this.whoopDetail,
      this.status = Statuses.initial,
      this.disconnectStatus = Statuses.initial})
      : super._();

  @override
  final Failure? error;
  @override
  final WhoopModel? whoopDetail;
  @override
  @JsonKey()
  final Statuses status;
  @override
  @JsonKey()
  final Statuses disconnectStatus;

  /// Create a copy of WhoopSyncState
  /// with the given fields replaced by the non-null parameter values.
  @override
  @JsonKey(includeFromJson: false, includeToJson: false)
  @pragma('vm:prefer-inline')
  _$WhoopSyncStateCopyWith<_WhoopSyncState> get copyWith =>
      __$WhoopSyncStateCopyWithImpl<_WhoopSyncState>(this, _$identity);

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _WhoopSyncState &&
            (identical(other.error, error) || other.error == error) &&
            (identical(other.whoopDetail, whoopDetail) ||
                other.whoopDetail == whoopDetail) &&
            (identical(other.status, status) || other.status == status) &&
            (identical(other.disconnectStatus, disconnectStatus) ||
                other.disconnectStatus == disconnectStatus));
  }

  @override
  int get hashCode =>
      Object.hash(runtimeType, error, whoopDetail, status, disconnectStatus);

  @override
  String toString() {
    return 'WhoopSyncState(error: $error, whoopDetail: $whoopDetail, status: $status, disconnectStatus: $disconnectStatus)';
  }
}

/// @nodoc
abstract mixin class _$WhoopSyncStateCopyWith<$Res>
    implements $WhoopSyncStateCopyWith<$Res> {
  factory _$WhoopSyncStateCopyWith(
          _WhoopSyncState value, $Res Function(_WhoopSyncState) _then) =
      __$WhoopSyncStateCopyWithImpl;
  @override
  @useResult
  $Res call(
      {Failure? error,
      WhoopModel? whoopDetail,
      Statuses status,
      Statuses disconnectStatus});
}

/// @nodoc
class __$WhoopSyncStateCopyWithImpl<$Res>
    implements _$WhoopSyncStateCopyWith<$Res> {
  __$WhoopSyncStateCopyWithImpl(this._self, this._then);

  final _WhoopSyncState _self;
  final $Res Function(_WhoopSyncState) _then;

  /// Create a copy of WhoopSyncState
  /// with the given fields replaced by the non-null parameter values.
  @override
  @pragma('vm:prefer-inline')
  $Res call({
    Object? error = freezed,
    Object? whoopDetail = freezed,
    Object? status = null,
    Object? disconnectStatus = null,
  }) {
    return _then(_WhoopSyncState(
      error: freezed == error
          ? _self.error
          : error // ignore: cast_nullable_to_non_nullable
              as Failure?,
      whoopDetail: freezed == whoopDetail
          ? _self.whoopDetail
          : whoopDetail // ignore: cast_nullable_to_non_nullable
              as WhoopModel?,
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
