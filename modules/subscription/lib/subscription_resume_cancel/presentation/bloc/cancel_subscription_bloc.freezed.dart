// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'cancel_subscription_bloc.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// dart format off
T _$identity<T>(T value) => value;

/// @nodoc
mixin _$CancelSubscriptionState {
  Failure? get error;
  Statuses get status;

  /// Create a copy of CancelSubscriptionState
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  @pragma('vm:prefer-inline')
  $CancelSubscriptionStateCopyWith<CancelSubscriptionState> get copyWith =>
      _$CancelSubscriptionStateCopyWithImpl<CancelSubscriptionState>(
          this as CancelSubscriptionState, _$identity);

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is CancelSubscriptionState &&
            (identical(other.error, error) || other.error == error) &&
            (identical(other.status, status) || other.status == status));
  }

  @override
  int get hashCode => Object.hash(runtimeType, error, status);

  @override
  String toString() {
    return 'CancelSubscriptionState(error: $error, status: $status)';
  }
}

/// @nodoc
abstract mixin class $CancelSubscriptionStateCopyWith<$Res> {
  factory $CancelSubscriptionStateCopyWith(CancelSubscriptionState value,
          $Res Function(CancelSubscriptionState) _then) =
      _$CancelSubscriptionStateCopyWithImpl;
  @useResult
  $Res call({Failure? error, Statuses status});
}

/// @nodoc
class _$CancelSubscriptionStateCopyWithImpl<$Res>
    implements $CancelSubscriptionStateCopyWith<$Res> {
  _$CancelSubscriptionStateCopyWithImpl(this._self, this._then);

  final CancelSubscriptionState _self;
  final $Res Function(CancelSubscriptionState) _then;

  /// Create a copy of CancelSubscriptionState
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? error = freezed,
    Object? status = null,
  }) {
    return _then(_self.copyWith(
      error: freezed == error
          ? _self.error
          : error // ignore: cast_nullable_to_non_nullable
              as Failure?,
      status: null == status
          ? _self.status
          : status // ignore: cast_nullable_to_non_nullable
              as Statuses,
    ));
  }
}

/// Adds pattern-matching-related methods to [CancelSubscriptionState].
extension CancelSubscriptionStatePatterns on CancelSubscriptionState {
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
    TResult Function(_CancelSubscriptionState value)? $default, {
    required TResult orElse(),
  }) {
    final _that = this;
    switch (_that) {
      case _CancelSubscriptionState() when $default != null:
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
    TResult Function(_CancelSubscriptionState value) $default,
  ) {
    final _that = this;
    switch (_that) {
      case _CancelSubscriptionState():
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
    TResult? Function(_CancelSubscriptionState value)? $default,
  ) {
    final _that = this;
    switch (_that) {
      case _CancelSubscriptionState() when $default != null:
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
    TResult Function(Failure? error, Statuses status)? $default, {
    required TResult orElse(),
  }) {
    final _that = this;
    switch (_that) {
      case _CancelSubscriptionState() when $default != null:
        return $default(_that.error, _that.status);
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
    TResult Function(Failure? error, Statuses status) $default,
  ) {
    final _that = this;
    switch (_that) {
      case _CancelSubscriptionState():
        return $default(_that.error, _that.status);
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
    TResult? Function(Failure? error, Statuses status)? $default,
  ) {
    final _that = this;
    switch (_that) {
      case _CancelSubscriptionState() when $default != null:
        return $default(_that.error, _that.status);
      case _:
        return null;
    }
  }
}

/// @nodoc

class _CancelSubscriptionState extends CancelSubscriptionState {
  const _CancelSubscriptionState({this.error, this.status = Statuses.initial})
      : super._();

  @override
  final Failure? error;
  @override
  @JsonKey()
  final Statuses status;

  /// Create a copy of CancelSubscriptionState
  /// with the given fields replaced by the non-null parameter values.
  @override
  @JsonKey(includeFromJson: false, includeToJson: false)
  @pragma('vm:prefer-inline')
  _$CancelSubscriptionStateCopyWith<_CancelSubscriptionState> get copyWith =>
      __$CancelSubscriptionStateCopyWithImpl<_CancelSubscriptionState>(
          this, _$identity);

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _CancelSubscriptionState &&
            (identical(other.error, error) || other.error == error) &&
            (identical(other.status, status) || other.status == status));
  }

  @override
  int get hashCode => Object.hash(runtimeType, error, status);

  @override
  String toString() {
    return 'CancelSubscriptionState(error: $error, status: $status)';
  }
}

/// @nodoc
abstract mixin class _$CancelSubscriptionStateCopyWith<$Res>
    implements $CancelSubscriptionStateCopyWith<$Res> {
  factory _$CancelSubscriptionStateCopyWith(_CancelSubscriptionState value,
          $Res Function(_CancelSubscriptionState) _then) =
      __$CancelSubscriptionStateCopyWithImpl;
  @override
  @useResult
  $Res call({Failure? error, Statuses status});
}

/// @nodoc
class __$CancelSubscriptionStateCopyWithImpl<$Res>
    implements _$CancelSubscriptionStateCopyWith<$Res> {
  __$CancelSubscriptionStateCopyWithImpl(this._self, this._then);

  final _CancelSubscriptionState _self;
  final $Res Function(_CancelSubscriptionState) _then;

  /// Create a copy of CancelSubscriptionState
  /// with the given fields replaced by the non-null parameter values.
  @override
  @pragma('vm:prefer-inline')
  $Res call({
    Object? error = freezed,
    Object? status = null,
  }) {
    return _then(_CancelSubscriptionState(
      error: freezed == error
          ? _self.error
          : error // ignore: cast_nullable_to_non_nullable
              as Failure?,
      status: null == status
          ? _self.status
          : status // ignore: cast_nullable_to_non_nullable
              as Statuses,
    ));
  }
}

// dart format on
