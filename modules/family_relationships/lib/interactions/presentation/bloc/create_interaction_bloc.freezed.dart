// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'create_interaction_bloc.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// dart format off
T _$identity<T>(T value) => value;

/// @nodoc
mixin _$CreateInteractionState {
  Statuses get status;
  InteractionModel? get model;
  Failure? get error;

  /// Create a copy of CreateInteractionState
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  @pragma('vm:prefer-inline')
  $CreateInteractionStateCopyWith<CreateInteractionState> get copyWith =>
      _$CreateInteractionStateCopyWithImpl<CreateInteractionState>(
          this as CreateInteractionState, _$identity);

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is CreateInteractionState &&
            (identical(other.status, status) || other.status == status) &&
            (identical(other.model, model) || other.model == model) &&
            (identical(other.error, error) || other.error == error));
  }

  @override
  int get hashCode => Object.hash(runtimeType, status, model, error);

  @override
  String toString() {
    return 'CreateInteractionState(status: $status, model: $model, error: $error)';
  }
}

/// @nodoc
abstract mixin class $CreateInteractionStateCopyWith<$Res> {
  factory $CreateInteractionStateCopyWith(CreateInteractionState value,
          $Res Function(CreateInteractionState) _then) =
      _$CreateInteractionStateCopyWithImpl;
  @useResult
  $Res call({Statuses status, InteractionModel? model, Failure? error});
}

/// @nodoc
class _$CreateInteractionStateCopyWithImpl<$Res>
    implements $CreateInteractionStateCopyWith<$Res> {
  _$CreateInteractionStateCopyWithImpl(this._self, this._then);

  final CreateInteractionState _self;
  final $Res Function(CreateInteractionState) _then;

  /// Create a copy of CreateInteractionState
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? status = null,
    Object? model = freezed,
    Object? error = freezed,
  }) {
    return _then(_self.copyWith(
      status: null == status
          ? _self.status
          : status // ignore: cast_nullable_to_non_nullable
              as Statuses,
      model: freezed == model
          ? _self.model
          : model // ignore: cast_nullable_to_non_nullable
              as InteractionModel?,
      error: freezed == error
          ? _self.error
          : error // ignore: cast_nullable_to_non_nullable
              as Failure?,
    ));
  }
}

/// Adds pattern-matching-related methods to [CreateInteractionState].
extension CreateInteractionStatePatterns on CreateInteractionState {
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
    TResult Function(_CreateInteractionState value)? $default, {
    required TResult orElse(),
  }) {
    final _that = this;
    switch (_that) {
      case _CreateInteractionState() when $default != null:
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
    TResult Function(_CreateInteractionState value) $default,
  ) {
    final _that = this;
    switch (_that) {
      case _CreateInteractionState():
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
    TResult? Function(_CreateInteractionState value)? $default,
  ) {
    final _that = this;
    switch (_that) {
      case _CreateInteractionState() when $default != null:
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
    TResult Function(Statuses status, InteractionModel? model, Failure? error)?
        $default, {
    required TResult orElse(),
  }) {
    final _that = this;
    switch (_that) {
      case _CreateInteractionState() when $default != null:
        return $default(_that.status, _that.model, _that.error);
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
    TResult Function(Statuses status, InteractionModel? model, Failure? error)
        $default,
  ) {
    final _that = this;
    switch (_that) {
      case _CreateInteractionState():
        return $default(_that.status, _that.model, _that.error);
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
    TResult? Function(Statuses status, InteractionModel? model, Failure? error)?
        $default,
  ) {
    final _that = this;
    switch (_that) {
      case _CreateInteractionState() when $default != null:
        return $default(_that.status, _that.model, _that.error);
      case _:
        return null;
    }
  }
}

/// @nodoc

class _CreateInteractionState extends CreateInteractionState {
  const _CreateInteractionState(
      {this.status = Statuses.initial, this.model, this.error})
      : super._();

  @override
  @JsonKey()
  final Statuses status;
  @override
  final InteractionModel? model;
  @override
  final Failure? error;

  /// Create a copy of CreateInteractionState
  /// with the given fields replaced by the non-null parameter values.
  @override
  @JsonKey(includeFromJson: false, includeToJson: false)
  @pragma('vm:prefer-inline')
  _$CreateInteractionStateCopyWith<_CreateInteractionState> get copyWith =>
      __$CreateInteractionStateCopyWithImpl<_CreateInteractionState>(
          this, _$identity);

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _CreateInteractionState &&
            (identical(other.status, status) || other.status == status) &&
            (identical(other.model, model) || other.model == model) &&
            (identical(other.error, error) || other.error == error));
  }

  @override
  int get hashCode => Object.hash(runtimeType, status, model, error);

  @override
  String toString() {
    return 'CreateInteractionState(status: $status, model: $model, error: $error)';
  }
}

/// @nodoc
abstract mixin class _$CreateInteractionStateCopyWith<$Res>
    implements $CreateInteractionStateCopyWith<$Res> {
  factory _$CreateInteractionStateCopyWith(_CreateInteractionState value,
          $Res Function(_CreateInteractionState) _then) =
      __$CreateInteractionStateCopyWithImpl;
  @override
  @useResult
  $Res call({Statuses status, InteractionModel? model, Failure? error});
}

/// @nodoc
class __$CreateInteractionStateCopyWithImpl<$Res>
    implements _$CreateInteractionStateCopyWith<$Res> {
  __$CreateInteractionStateCopyWithImpl(this._self, this._then);

  final _CreateInteractionState _self;
  final $Res Function(_CreateInteractionState) _then;

  /// Create a copy of CreateInteractionState
  /// with the given fields replaced by the non-null parameter values.
  @override
  @pragma('vm:prefer-inline')
  $Res call({
    Object? status = null,
    Object? model = freezed,
    Object? error = freezed,
  }) {
    return _then(_CreateInteractionState(
      status: null == status
          ? _self.status
          : status // ignore: cast_nullable_to_non_nullable
              as Statuses,
      model: freezed == model
          ? _self.model
          : model // ignore: cast_nullable_to_non_nullable
              as InteractionModel?,
      error: freezed == error
          ? _self.error
          : error // ignore: cast_nullable_to_non_nullable
              as Failure?,
    ));
  }
}

// dart format on
