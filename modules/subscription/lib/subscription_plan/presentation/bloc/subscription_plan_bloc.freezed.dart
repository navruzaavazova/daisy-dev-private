// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'subscription_plan_bloc.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// dart format off
T _$identity<T>(T value) => value;

/// @nodoc
mixin _$SubscriptionPlanState {
  Statuses get status;
  SubscriptionPlansModel? get plans;
  Failure? get error;

  /// Create a copy of SubscriptionPlanState
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  @pragma('vm:prefer-inline')
  $SubscriptionPlanStateCopyWith<SubscriptionPlanState> get copyWith =>
      _$SubscriptionPlanStateCopyWithImpl<SubscriptionPlanState>(
          this as SubscriptionPlanState, _$identity);

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is SubscriptionPlanState &&
            (identical(other.status, status) || other.status == status) &&
            (identical(other.plans, plans) || other.plans == plans) &&
            (identical(other.error, error) || other.error == error));
  }

  @override
  int get hashCode => Object.hash(runtimeType, status, plans, error);

  @override
  String toString() {
    return 'SubscriptionPlanState(status: $status, plans: $plans, error: $error)';
  }
}

/// @nodoc
abstract mixin class $SubscriptionPlanStateCopyWith<$Res> {
  factory $SubscriptionPlanStateCopyWith(SubscriptionPlanState value,
          $Res Function(SubscriptionPlanState) _then) =
      _$SubscriptionPlanStateCopyWithImpl;
  @useResult
  $Res call({Statuses status, SubscriptionPlansModel? plans, Failure? error});
}

/// @nodoc
class _$SubscriptionPlanStateCopyWithImpl<$Res>
    implements $SubscriptionPlanStateCopyWith<$Res> {
  _$SubscriptionPlanStateCopyWithImpl(this._self, this._then);

  final SubscriptionPlanState _self;
  final $Res Function(SubscriptionPlanState) _then;

  /// Create a copy of SubscriptionPlanState
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? status = null,
    Object? plans = freezed,
    Object? error = freezed,
  }) {
    return _then(_self.copyWith(
      status: null == status
          ? _self.status
          : status // ignore: cast_nullable_to_non_nullable
              as Statuses,
      plans: freezed == plans
          ? _self.plans
          : plans // ignore: cast_nullable_to_non_nullable
              as SubscriptionPlansModel?,
      error: freezed == error
          ? _self.error
          : error // ignore: cast_nullable_to_non_nullable
              as Failure?,
    ));
  }
}

/// Adds pattern-matching-related methods to [SubscriptionPlanState].
extension SubscriptionPlanStatePatterns on SubscriptionPlanState {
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
    TResult Function(_SubscriptionPlanState value)? $default, {
    required TResult orElse(),
  }) {
    final _that = this;
    switch (_that) {
      case _SubscriptionPlanState() when $default != null:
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
    TResult Function(_SubscriptionPlanState value) $default,
  ) {
    final _that = this;
    switch (_that) {
      case _SubscriptionPlanState():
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
    TResult? Function(_SubscriptionPlanState value)? $default,
  ) {
    final _that = this;
    switch (_that) {
      case _SubscriptionPlanState() when $default != null:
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
            Statuses status, SubscriptionPlansModel? plans, Failure? error)?
        $default, {
    required TResult orElse(),
  }) {
    final _that = this;
    switch (_that) {
      case _SubscriptionPlanState() when $default != null:
        return $default(_that.status, _that.plans, _that.error);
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
            Statuses status, SubscriptionPlansModel? plans, Failure? error)
        $default,
  ) {
    final _that = this;
    switch (_that) {
      case _SubscriptionPlanState():
        return $default(_that.status, _that.plans, _that.error);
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
            Statuses status, SubscriptionPlansModel? plans, Failure? error)?
        $default,
  ) {
    final _that = this;
    switch (_that) {
      case _SubscriptionPlanState() when $default != null:
        return $default(_that.status, _that.plans, _that.error);
      case _:
        return null;
    }
  }
}

/// @nodoc

class _SubscriptionPlanState extends SubscriptionPlanState {
  const _SubscriptionPlanState(
      {this.status = Statuses.initial, this.plans, this.error})
      : super._();

  @override
  @JsonKey()
  final Statuses status;
  @override
  final SubscriptionPlansModel? plans;
  @override
  final Failure? error;

  /// Create a copy of SubscriptionPlanState
  /// with the given fields replaced by the non-null parameter values.
  @override
  @JsonKey(includeFromJson: false, includeToJson: false)
  @pragma('vm:prefer-inline')
  _$SubscriptionPlanStateCopyWith<_SubscriptionPlanState> get copyWith =>
      __$SubscriptionPlanStateCopyWithImpl<_SubscriptionPlanState>(
          this, _$identity);

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _SubscriptionPlanState &&
            (identical(other.status, status) || other.status == status) &&
            (identical(other.plans, plans) || other.plans == plans) &&
            (identical(other.error, error) || other.error == error));
  }

  @override
  int get hashCode => Object.hash(runtimeType, status, plans, error);

  @override
  String toString() {
    return 'SubscriptionPlanState(status: $status, plans: $plans, error: $error)';
  }
}

/// @nodoc
abstract mixin class _$SubscriptionPlanStateCopyWith<$Res>
    implements $SubscriptionPlanStateCopyWith<$Res> {
  factory _$SubscriptionPlanStateCopyWith(_SubscriptionPlanState value,
          $Res Function(_SubscriptionPlanState) _then) =
      __$SubscriptionPlanStateCopyWithImpl;
  @override
  @useResult
  $Res call({Statuses status, SubscriptionPlansModel? plans, Failure? error});
}

/// @nodoc
class __$SubscriptionPlanStateCopyWithImpl<$Res>
    implements _$SubscriptionPlanStateCopyWith<$Res> {
  __$SubscriptionPlanStateCopyWithImpl(this._self, this._then);

  final _SubscriptionPlanState _self;
  final $Res Function(_SubscriptionPlanState) _then;

  /// Create a copy of SubscriptionPlanState
  /// with the given fields replaced by the non-null parameter values.
  @override
  @pragma('vm:prefer-inline')
  $Res call({
    Object? status = null,
    Object? plans = freezed,
    Object? error = freezed,
  }) {
    return _then(_SubscriptionPlanState(
      status: null == status
          ? _self.status
          : status // ignore: cast_nullable_to_non_nullable
              as Statuses,
      plans: freezed == plans
          ? _self.plans
          : plans // ignore: cast_nullable_to_non_nullable
              as SubscriptionPlansModel?,
      error: freezed == error
          ? _self.error
          : error // ignore: cast_nullable_to_non_nullable
              as Failure?,
    ));
  }
}

// dart format on
