// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'resume_subscription_bloc.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// dart format off
T _$identity<T>(T value) => value;

/// @nodoc
mixin _$ResumeSubscriptionState {
  Failure? get error;
  Statuses get status;
  ResumeSubscriptionModel? get resumeSubscriptionModel;

  /// Create a copy of ResumeSubscriptionState
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  @pragma('vm:prefer-inline')
  $ResumeSubscriptionStateCopyWith<ResumeSubscriptionState> get copyWith =>
      _$ResumeSubscriptionStateCopyWithImpl<ResumeSubscriptionState>(
          this as ResumeSubscriptionState, _$identity);

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is ResumeSubscriptionState &&
            (identical(other.error, error) || other.error == error) &&
            (identical(other.status, status) || other.status == status) &&
            (identical(
                    other.resumeSubscriptionModel, resumeSubscriptionModel) ||
                other.resumeSubscriptionModel == resumeSubscriptionModel));
  }

  @override
  int get hashCode =>
      Object.hash(runtimeType, error, status, resumeSubscriptionModel);

  @override
  String toString() {
    return 'ResumeSubscriptionState(error: $error, status: $status, resumeSubscriptionModel: $resumeSubscriptionModel)';
  }
}

/// @nodoc
abstract mixin class $ResumeSubscriptionStateCopyWith<$Res> {
  factory $ResumeSubscriptionStateCopyWith(ResumeSubscriptionState value,
          $Res Function(ResumeSubscriptionState) _then) =
      _$ResumeSubscriptionStateCopyWithImpl;
  @useResult
  $Res call(
      {Failure? error,
      Statuses status,
      ResumeSubscriptionModel? resumeSubscriptionModel});
}

/// @nodoc
class _$ResumeSubscriptionStateCopyWithImpl<$Res>
    implements $ResumeSubscriptionStateCopyWith<$Res> {
  _$ResumeSubscriptionStateCopyWithImpl(this._self, this._then);

  final ResumeSubscriptionState _self;
  final $Res Function(ResumeSubscriptionState) _then;

  /// Create a copy of ResumeSubscriptionState
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? error = freezed,
    Object? status = null,
    Object? resumeSubscriptionModel = freezed,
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
      resumeSubscriptionModel: freezed == resumeSubscriptionModel
          ? _self.resumeSubscriptionModel
          : resumeSubscriptionModel // ignore: cast_nullable_to_non_nullable
              as ResumeSubscriptionModel?,
    ));
  }
}

/// Adds pattern-matching-related methods to [ResumeSubscriptionState].
extension ResumeSubscriptionStatePatterns on ResumeSubscriptionState {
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
    TResult Function(_ResumeSubscriptionState value)? $default, {
    required TResult orElse(),
  }) {
    final _that = this;
    switch (_that) {
      case _ResumeSubscriptionState() when $default != null:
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
    TResult Function(_ResumeSubscriptionState value) $default,
  ) {
    final _that = this;
    switch (_that) {
      case _ResumeSubscriptionState():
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
    TResult? Function(_ResumeSubscriptionState value)? $default,
  ) {
    final _that = this;
    switch (_that) {
      case _ResumeSubscriptionState() when $default != null:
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
    TResult Function(Failure? error, Statuses status,
            ResumeSubscriptionModel? resumeSubscriptionModel)?
        $default, {
    required TResult orElse(),
  }) {
    final _that = this;
    switch (_that) {
      case _ResumeSubscriptionState() when $default != null:
        return $default(
            _that.error, _that.status, _that.resumeSubscriptionModel);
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
    TResult Function(Failure? error, Statuses status,
            ResumeSubscriptionModel? resumeSubscriptionModel)
        $default,
  ) {
    final _that = this;
    switch (_that) {
      case _ResumeSubscriptionState():
        return $default(
            _that.error, _that.status, _that.resumeSubscriptionModel);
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
    TResult? Function(Failure? error, Statuses status,
            ResumeSubscriptionModel? resumeSubscriptionModel)?
        $default,
  ) {
    final _that = this;
    switch (_that) {
      case _ResumeSubscriptionState() when $default != null:
        return $default(
            _that.error, _that.status, _that.resumeSubscriptionModel);
      case _:
        return null;
    }
  }
}

/// @nodoc

class _ResumeSubscriptionState extends ResumeSubscriptionState {
  const _ResumeSubscriptionState(
      {this.error,
      this.status = Statuses.initial,
      this.resumeSubscriptionModel})
      : super._();

  @override
  final Failure? error;
  @override
  @JsonKey()
  final Statuses status;
  @override
  final ResumeSubscriptionModel? resumeSubscriptionModel;

  /// Create a copy of ResumeSubscriptionState
  /// with the given fields replaced by the non-null parameter values.
  @override
  @JsonKey(includeFromJson: false, includeToJson: false)
  @pragma('vm:prefer-inline')
  _$ResumeSubscriptionStateCopyWith<_ResumeSubscriptionState> get copyWith =>
      __$ResumeSubscriptionStateCopyWithImpl<_ResumeSubscriptionState>(
          this, _$identity);

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _ResumeSubscriptionState &&
            (identical(other.error, error) || other.error == error) &&
            (identical(other.status, status) || other.status == status) &&
            (identical(
                    other.resumeSubscriptionModel, resumeSubscriptionModel) ||
                other.resumeSubscriptionModel == resumeSubscriptionModel));
  }

  @override
  int get hashCode =>
      Object.hash(runtimeType, error, status, resumeSubscriptionModel);

  @override
  String toString() {
    return 'ResumeSubscriptionState(error: $error, status: $status, resumeSubscriptionModel: $resumeSubscriptionModel)';
  }
}

/// @nodoc
abstract mixin class _$ResumeSubscriptionStateCopyWith<$Res>
    implements $ResumeSubscriptionStateCopyWith<$Res> {
  factory _$ResumeSubscriptionStateCopyWith(_ResumeSubscriptionState value,
          $Res Function(_ResumeSubscriptionState) _then) =
      __$ResumeSubscriptionStateCopyWithImpl;
  @override
  @useResult
  $Res call(
      {Failure? error,
      Statuses status,
      ResumeSubscriptionModel? resumeSubscriptionModel});
}

/// @nodoc
class __$ResumeSubscriptionStateCopyWithImpl<$Res>
    implements _$ResumeSubscriptionStateCopyWith<$Res> {
  __$ResumeSubscriptionStateCopyWithImpl(this._self, this._then);

  final _ResumeSubscriptionState _self;
  final $Res Function(_ResumeSubscriptionState) _then;

  /// Create a copy of ResumeSubscriptionState
  /// with the given fields replaced by the non-null parameter values.
  @override
  @pragma('vm:prefer-inline')
  $Res call({
    Object? error = freezed,
    Object? status = null,
    Object? resumeSubscriptionModel = freezed,
  }) {
    return _then(_ResumeSubscriptionState(
      error: freezed == error
          ? _self.error
          : error // ignore: cast_nullable_to_non_nullable
              as Failure?,
      status: null == status
          ? _self.status
          : status // ignore: cast_nullable_to_non_nullable
              as Statuses,
      resumeSubscriptionModel: freezed == resumeSubscriptionModel
          ? _self.resumeSubscriptionModel
          : resumeSubscriptionModel // ignore: cast_nullable_to_non_nullable
              as ResumeSubscriptionModel?,
    ));
  }
}

// dart format on
