// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'create_subscription_bloc.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// dart format off
T _$identity<T>(T value) => value;

/// @nodoc
mixin _$CreateSubscriptionState {
  Failure? get error;
  String? get errorDetail;
  UserPaymentSecretsModel? get paymentSecrets;
  String? get pmID;
  CreateSubscriptionModel? get createSubscriptionModel;
  Statuses get createStatus;
  Statuses get cardPayStatus;
  Statuses get platformPayStatus;

  /// Create a copy of CreateSubscriptionState
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  @pragma('vm:prefer-inline')
  $CreateSubscriptionStateCopyWith<CreateSubscriptionState> get copyWith =>
      _$CreateSubscriptionStateCopyWithImpl<CreateSubscriptionState>(
          this as CreateSubscriptionState, _$identity);

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is CreateSubscriptionState &&
            (identical(other.error, error) || other.error == error) &&
            (identical(other.errorDetail, errorDetail) ||
                other.errorDetail == errorDetail) &&
            (identical(other.paymentSecrets, paymentSecrets) ||
                other.paymentSecrets == paymentSecrets) &&
            (identical(other.pmID, pmID) || other.pmID == pmID) &&
            (identical(
                    other.createSubscriptionModel, createSubscriptionModel) ||
                other.createSubscriptionModel == createSubscriptionModel) &&
            (identical(other.createStatus, createStatus) ||
                other.createStatus == createStatus) &&
            (identical(other.cardPayStatus, cardPayStatus) ||
                other.cardPayStatus == cardPayStatus) &&
            (identical(other.platformPayStatus, platformPayStatus) ||
                other.platformPayStatus == platformPayStatus));
  }

  @override
  int get hashCode => Object.hash(
      runtimeType,
      error,
      errorDetail,
      paymentSecrets,
      pmID,
      createSubscriptionModel,
      createStatus,
      cardPayStatus,
      platformPayStatus);

  @override
  String toString() {
    return 'CreateSubscriptionState(error: $error, errorDetail: $errorDetail, paymentSecrets: $paymentSecrets, pmID: $pmID, createSubscriptionModel: $createSubscriptionModel, createStatus: $createStatus, cardPayStatus: $cardPayStatus, platformPayStatus: $platformPayStatus)';
  }
}

/// @nodoc
abstract mixin class $CreateSubscriptionStateCopyWith<$Res> {
  factory $CreateSubscriptionStateCopyWith(CreateSubscriptionState value,
          $Res Function(CreateSubscriptionState) _then) =
      _$CreateSubscriptionStateCopyWithImpl;
  @useResult
  $Res call(
      {Failure? error,
      String? errorDetail,
      UserPaymentSecretsModel? paymentSecrets,
      String? pmID,
      CreateSubscriptionModel? createSubscriptionModel,
      Statuses createStatus,
      Statuses cardPayStatus,
      Statuses platformPayStatus});
}

/// @nodoc
class _$CreateSubscriptionStateCopyWithImpl<$Res>
    implements $CreateSubscriptionStateCopyWith<$Res> {
  _$CreateSubscriptionStateCopyWithImpl(this._self, this._then);

  final CreateSubscriptionState _self;
  final $Res Function(CreateSubscriptionState) _then;

  /// Create a copy of CreateSubscriptionState
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? error = freezed,
    Object? errorDetail = freezed,
    Object? paymentSecrets = freezed,
    Object? pmID = freezed,
    Object? createSubscriptionModel = freezed,
    Object? createStatus = null,
    Object? cardPayStatus = null,
    Object? platformPayStatus = null,
  }) {
    return _then(_self.copyWith(
      error: freezed == error
          ? _self.error
          : error // ignore: cast_nullable_to_non_nullable
              as Failure?,
      errorDetail: freezed == errorDetail
          ? _self.errorDetail
          : errorDetail // ignore: cast_nullable_to_non_nullable
              as String?,
      paymentSecrets: freezed == paymentSecrets
          ? _self.paymentSecrets
          : paymentSecrets // ignore: cast_nullable_to_non_nullable
              as UserPaymentSecretsModel?,
      pmID: freezed == pmID
          ? _self.pmID
          : pmID // ignore: cast_nullable_to_non_nullable
              as String?,
      createSubscriptionModel: freezed == createSubscriptionModel
          ? _self.createSubscriptionModel
          : createSubscriptionModel // ignore: cast_nullable_to_non_nullable
              as CreateSubscriptionModel?,
      createStatus: null == createStatus
          ? _self.createStatus
          : createStatus // ignore: cast_nullable_to_non_nullable
              as Statuses,
      cardPayStatus: null == cardPayStatus
          ? _self.cardPayStatus
          : cardPayStatus // ignore: cast_nullable_to_non_nullable
              as Statuses,
      platformPayStatus: null == platformPayStatus
          ? _self.platformPayStatus
          : platformPayStatus // ignore: cast_nullable_to_non_nullable
              as Statuses,
    ));
  }
}

/// Adds pattern-matching-related methods to [CreateSubscriptionState].
extension CreateSubscriptionStatePatterns on CreateSubscriptionState {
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
    TResult Function(_CreateSubscriptionState value)? $default, {
    required TResult orElse(),
  }) {
    final _that = this;
    switch (_that) {
      case _CreateSubscriptionState() when $default != null:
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
    TResult Function(_CreateSubscriptionState value) $default,
  ) {
    final _that = this;
    switch (_that) {
      case _CreateSubscriptionState():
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
    TResult? Function(_CreateSubscriptionState value)? $default,
  ) {
    final _that = this;
    switch (_that) {
      case _CreateSubscriptionState() when $default != null:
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
            Failure? error,
            String? errorDetail,
            UserPaymentSecretsModel? paymentSecrets,
            String? pmID,
            CreateSubscriptionModel? createSubscriptionModel,
            Statuses createStatus,
            Statuses cardPayStatus,
            Statuses platformPayStatus)?
        $default, {
    required TResult orElse(),
  }) {
    final _that = this;
    switch (_that) {
      case _CreateSubscriptionState() when $default != null:
        return $default(
            _that.error,
            _that.errorDetail,
            _that.paymentSecrets,
            _that.pmID,
            _that.createSubscriptionModel,
            _that.createStatus,
            _that.cardPayStatus,
            _that.platformPayStatus);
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
            Failure? error,
            String? errorDetail,
            UserPaymentSecretsModel? paymentSecrets,
            String? pmID,
            CreateSubscriptionModel? createSubscriptionModel,
            Statuses createStatus,
            Statuses cardPayStatus,
            Statuses platformPayStatus)
        $default,
  ) {
    final _that = this;
    switch (_that) {
      case _CreateSubscriptionState():
        return $default(
            _that.error,
            _that.errorDetail,
            _that.paymentSecrets,
            _that.pmID,
            _that.createSubscriptionModel,
            _that.createStatus,
            _that.cardPayStatus,
            _that.platformPayStatus);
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
            Failure? error,
            String? errorDetail,
            UserPaymentSecretsModel? paymentSecrets,
            String? pmID,
            CreateSubscriptionModel? createSubscriptionModel,
            Statuses createStatus,
            Statuses cardPayStatus,
            Statuses platformPayStatus)?
        $default,
  ) {
    final _that = this;
    switch (_that) {
      case _CreateSubscriptionState() when $default != null:
        return $default(
            _that.error,
            _that.errorDetail,
            _that.paymentSecrets,
            _that.pmID,
            _that.createSubscriptionModel,
            _that.createStatus,
            _that.cardPayStatus,
            _that.platformPayStatus);
      case _:
        return null;
    }
  }
}

/// @nodoc

class _CreateSubscriptionState extends CreateSubscriptionState {
  const _CreateSubscriptionState(
      {this.error,
      this.errorDetail,
      this.paymentSecrets,
      this.pmID,
      this.createSubscriptionModel,
      this.createStatus = Statuses.initial,
      this.cardPayStatus = Statuses.initial,
      this.platformPayStatus = Statuses.initial})
      : super._();

  @override
  final Failure? error;
  @override
  final String? errorDetail;
  @override
  final UserPaymentSecretsModel? paymentSecrets;
  @override
  final String? pmID;
  @override
  final CreateSubscriptionModel? createSubscriptionModel;
  @override
  @JsonKey()
  final Statuses createStatus;
  @override
  @JsonKey()
  final Statuses cardPayStatus;
  @override
  @JsonKey()
  final Statuses platformPayStatus;

  /// Create a copy of CreateSubscriptionState
  /// with the given fields replaced by the non-null parameter values.
  @override
  @JsonKey(includeFromJson: false, includeToJson: false)
  @pragma('vm:prefer-inline')
  _$CreateSubscriptionStateCopyWith<_CreateSubscriptionState> get copyWith =>
      __$CreateSubscriptionStateCopyWithImpl<_CreateSubscriptionState>(
          this, _$identity);

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _CreateSubscriptionState &&
            (identical(other.error, error) || other.error == error) &&
            (identical(other.errorDetail, errorDetail) ||
                other.errorDetail == errorDetail) &&
            (identical(other.paymentSecrets, paymentSecrets) ||
                other.paymentSecrets == paymentSecrets) &&
            (identical(other.pmID, pmID) || other.pmID == pmID) &&
            (identical(
                    other.createSubscriptionModel, createSubscriptionModel) ||
                other.createSubscriptionModel == createSubscriptionModel) &&
            (identical(other.createStatus, createStatus) ||
                other.createStatus == createStatus) &&
            (identical(other.cardPayStatus, cardPayStatus) ||
                other.cardPayStatus == cardPayStatus) &&
            (identical(other.platformPayStatus, platformPayStatus) ||
                other.platformPayStatus == platformPayStatus));
  }

  @override
  int get hashCode => Object.hash(
      runtimeType,
      error,
      errorDetail,
      paymentSecrets,
      pmID,
      createSubscriptionModel,
      createStatus,
      cardPayStatus,
      platformPayStatus);

  @override
  String toString() {
    return 'CreateSubscriptionState(error: $error, errorDetail: $errorDetail, paymentSecrets: $paymentSecrets, pmID: $pmID, createSubscriptionModel: $createSubscriptionModel, createStatus: $createStatus, cardPayStatus: $cardPayStatus, platformPayStatus: $platformPayStatus)';
  }
}

/// @nodoc
abstract mixin class _$CreateSubscriptionStateCopyWith<$Res>
    implements $CreateSubscriptionStateCopyWith<$Res> {
  factory _$CreateSubscriptionStateCopyWith(_CreateSubscriptionState value,
          $Res Function(_CreateSubscriptionState) _then) =
      __$CreateSubscriptionStateCopyWithImpl;
  @override
  @useResult
  $Res call(
      {Failure? error,
      String? errorDetail,
      UserPaymentSecretsModel? paymentSecrets,
      String? pmID,
      CreateSubscriptionModel? createSubscriptionModel,
      Statuses createStatus,
      Statuses cardPayStatus,
      Statuses platformPayStatus});
}

/// @nodoc
class __$CreateSubscriptionStateCopyWithImpl<$Res>
    implements _$CreateSubscriptionStateCopyWith<$Res> {
  __$CreateSubscriptionStateCopyWithImpl(this._self, this._then);

  final _CreateSubscriptionState _self;
  final $Res Function(_CreateSubscriptionState) _then;

  /// Create a copy of CreateSubscriptionState
  /// with the given fields replaced by the non-null parameter values.
  @override
  @pragma('vm:prefer-inline')
  $Res call({
    Object? error = freezed,
    Object? errorDetail = freezed,
    Object? paymentSecrets = freezed,
    Object? pmID = freezed,
    Object? createSubscriptionModel = freezed,
    Object? createStatus = null,
    Object? cardPayStatus = null,
    Object? platformPayStatus = null,
  }) {
    return _then(_CreateSubscriptionState(
      error: freezed == error
          ? _self.error
          : error // ignore: cast_nullable_to_non_nullable
              as Failure?,
      errorDetail: freezed == errorDetail
          ? _self.errorDetail
          : errorDetail // ignore: cast_nullable_to_non_nullable
              as String?,
      paymentSecrets: freezed == paymentSecrets
          ? _self.paymentSecrets
          : paymentSecrets // ignore: cast_nullable_to_non_nullable
              as UserPaymentSecretsModel?,
      pmID: freezed == pmID
          ? _self.pmID
          : pmID // ignore: cast_nullable_to_non_nullable
              as String?,
      createSubscriptionModel: freezed == createSubscriptionModel
          ? _self.createSubscriptionModel
          : createSubscriptionModel // ignore: cast_nullable_to_non_nullable
              as CreateSubscriptionModel?,
      createStatus: null == createStatus
          ? _self.createStatus
          : createStatus // ignore: cast_nullable_to_non_nullable
              as Statuses,
      cardPayStatus: null == cardPayStatus
          ? _self.cardPayStatus
          : cardPayStatus // ignore: cast_nullable_to_non_nullable
              as Statuses,
      platformPayStatus: null == platformPayStatus
          ? _self.platformPayStatus
          : platformPayStatus // ignore: cast_nullable_to_non_nullable
              as Statuses,
    ));
  }
}

// dart format on
