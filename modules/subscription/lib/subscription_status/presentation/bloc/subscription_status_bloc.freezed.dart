// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'subscription_status_bloc.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// dart format off
T _$identity<T>(T value) => value;

/// @nodoc
mixin _$SubscriptionStatusState {
  Statuses get status;
  SubscriptionStatusModel? get subscriptionStatus;
  Failure? get error;

  /// Create a copy of SubscriptionStatusState
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  @pragma('vm:prefer-inline')
  $SubscriptionStatusStateCopyWith<SubscriptionStatusState> get copyWith =>
      _$SubscriptionStatusStateCopyWithImpl<SubscriptionStatusState>(
          this as SubscriptionStatusState, _$identity);

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is SubscriptionStatusState &&
            (identical(other.status, status) || other.status == status) &&
            (identical(other.subscriptionStatus, subscriptionStatus) ||
                other.subscriptionStatus == subscriptionStatus) &&
            (identical(other.error, error) || other.error == error));
  }

  @override
  int get hashCode =>
      Object.hash(runtimeType, status, subscriptionStatus, error);

  @override
  String toString() {
    return 'SubscriptionStatusState(status: $status, subscriptionStatus: $subscriptionStatus, error: $error)';
  }
}

/// @nodoc
abstract mixin class $SubscriptionStatusStateCopyWith<$Res> {
  factory $SubscriptionStatusStateCopyWith(SubscriptionStatusState value,
          $Res Function(SubscriptionStatusState) _then) =
      _$SubscriptionStatusStateCopyWithImpl;
  @useResult
  $Res call(
      {Statuses status,
      SubscriptionStatusModel? subscriptionStatus,
      Failure? error});
}

/// @nodoc
class _$SubscriptionStatusStateCopyWithImpl<$Res>
    implements $SubscriptionStatusStateCopyWith<$Res> {
  _$SubscriptionStatusStateCopyWithImpl(this._self, this._then);

  final SubscriptionStatusState _self;
  final $Res Function(SubscriptionStatusState) _then;

  /// Create a copy of SubscriptionStatusState
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? status = null,
    Object? subscriptionStatus = freezed,
    Object? error = freezed,
  }) {
    return _then(_self.copyWith(
      status: null == status
          ? _self.status
          : status // ignore: cast_nullable_to_non_nullable
              as Statuses,
      subscriptionStatus: freezed == subscriptionStatus
          ? _self.subscriptionStatus
          : subscriptionStatus // ignore: cast_nullable_to_non_nullable
              as SubscriptionStatusModel?,
      error: freezed == error
          ? _self.error
          : error // ignore: cast_nullable_to_non_nullable
              as Failure?,
    ));
  }
}

/// Adds pattern-matching-related methods to [SubscriptionStatusState].
extension SubscriptionStatusStatePatterns on SubscriptionStatusState {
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
    TResult Function(_SubscriptionStatusState value)? $default, {
    required TResult orElse(),
  }) {
    final _that = this;
    switch (_that) {
      case _SubscriptionStatusState() when $default != null:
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
    TResult Function(_SubscriptionStatusState value) $default,
  ) {
    final _that = this;
    switch (_that) {
      case _SubscriptionStatusState():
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
    TResult? Function(_SubscriptionStatusState value)? $default,
  ) {
    final _that = this;
    switch (_that) {
      case _SubscriptionStatusState() when $default != null:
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
            SubscriptionStatusModel? subscriptionStatus, Failure? error)?
        $default, {
    required TResult orElse(),
  }) {
    final _that = this;
    switch (_that) {
      case _SubscriptionStatusState() when $default != null:
        return $default(_that.status, _that.subscriptionStatus, _that.error);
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
            SubscriptionStatusModel? subscriptionStatus, Failure? error)
        $default,
  ) {
    final _that = this;
    switch (_that) {
      case _SubscriptionStatusState():
        return $default(_that.status, _that.subscriptionStatus, _that.error);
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
            SubscriptionStatusModel? subscriptionStatus, Failure? error)?
        $default,
  ) {
    final _that = this;
    switch (_that) {
      case _SubscriptionStatusState() when $default != null:
        return $default(_that.status, _that.subscriptionStatus, _that.error);
      case _:
        return null;
    }
  }
}

/// @nodoc

class _SubscriptionStatusState extends SubscriptionStatusState {
  const _SubscriptionStatusState(
      {this.status = Statuses.initial, this.subscriptionStatus, this.error})
      : super._();

  @override
  @JsonKey()
  final Statuses status;
  @override
  final SubscriptionStatusModel? subscriptionStatus;
  @override
  final Failure? error;

  /// Create a copy of SubscriptionStatusState
  /// with the given fields replaced by the non-null parameter values.
  @override
  @JsonKey(includeFromJson: false, includeToJson: false)
  @pragma('vm:prefer-inline')
  _$SubscriptionStatusStateCopyWith<_SubscriptionStatusState> get copyWith =>
      __$SubscriptionStatusStateCopyWithImpl<_SubscriptionStatusState>(
          this, _$identity);

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _SubscriptionStatusState &&
            (identical(other.status, status) || other.status == status) &&
            (identical(other.subscriptionStatus, subscriptionStatus) ||
                other.subscriptionStatus == subscriptionStatus) &&
            (identical(other.error, error) || other.error == error));
  }

  @override
  int get hashCode =>
      Object.hash(runtimeType, status, subscriptionStatus, error);

  @override
  String toString() {
    return 'SubscriptionStatusState(status: $status, subscriptionStatus: $subscriptionStatus, error: $error)';
  }
}

/// @nodoc
abstract mixin class _$SubscriptionStatusStateCopyWith<$Res>
    implements $SubscriptionStatusStateCopyWith<$Res> {
  factory _$SubscriptionStatusStateCopyWith(_SubscriptionStatusState value,
          $Res Function(_SubscriptionStatusState) _then) =
      __$SubscriptionStatusStateCopyWithImpl;
  @override
  @useResult
  $Res call(
      {Statuses status,
      SubscriptionStatusModel? subscriptionStatus,
      Failure? error});
}

/// @nodoc
class __$SubscriptionStatusStateCopyWithImpl<$Res>
    implements _$SubscriptionStatusStateCopyWith<$Res> {
  __$SubscriptionStatusStateCopyWithImpl(this._self, this._then);

  final _SubscriptionStatusState _self;
  final $Res Function(_SubscriptionStatusState) _then;

  /// Create a copy of SubscriptionStatusState
  /// with the given fields replaced by the non-null parameter values.
  @override
  @pragma('vm:prefer-inline')
  $Res call({
    Object? status = null,
    Object? subscriptionStatus = freezed,
    Object? error = freezed,
  }) {
    return _then(_SubscriptionStatusState(
      status: null == status
          ? _self.status
          : status // ignore: cast_nullable_to_non_nullable
              as Statuses,
      subscriptionStatus: freezed == subscriptionStatus
          ? _self.subscriptionStatus
          : subscriptionStatus // ignore: cast_nullable_to_non_nullable
              as SubscriptionStatusModel?,
      error: freezed == error
          ? _self.error
          : error // ignore: cast_nullable_to_non_nullable
              as Failure?,
    ));
  }
}

// dart format on
