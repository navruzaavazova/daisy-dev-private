// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'get_interactions_bloc.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// dart format off
T _$identity<T>(T value) => value;

/// @nodoc
mixin _$GetInteractionsState {
  Statuses get status;
  GetInteractionsModel? get model;
  Failure? get error;

  /// Create a copy of GetInteractionsState
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  @pragma('vm:prefer-inline')
  $GetInteractionsStateCopyWith<GetInteractionsState> get copyWith =>
      _$GetInteractionsStateCopyWithImpl<GetInteractionsState>(
          this as GetInteractionsState, _$identity);

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is GetInteractionsState &&
            (identical(other.status, status) || other.status == status) &&
            (identical(other.model, model) || other.model == model) &&
            (identical(other.error, error) || other.error == error));
  }

  @override
  int get hashCode => Object.hash(runtimeType, status, model, error);

  @override
  String toString() {
    return 'GetInteractionsState(status: $status, model: $model, error: $error)';
  }
}

/// @nodoc
abstract mixin class $GetInteractionsStateCopyWith<$Res> {
  factory $GetInteractionsStateCopyWith(GetInteractionsState value,
          $Res Function(GetInteractionsState) _then) =
      _$GetInteractionsStateCopyWithImpl;
  @useResult
  $Res call({Statuses status, GetInteractionsModel? model, Failure? error});
}

/// @nodoc
class _$GetInteractionsStateCopyWithImpl<$Res>
    implements $GetInteractionsStateCopyWith<$Res> {
  _$GetInteractionsStateCopyWithImpl(this._self, this._then);

  final GetInteractionsState _self;
  final $Res Function(GetInteractionsState) _then;

  /// Create a copy of GetInteractionsState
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
              as GetInteractionsModel?,
      error: freezed == error
          ? _self.error
          : error // ignore: cast_nullable_to_non_nullable
              as Failure?,
    ));
  }
}

/// Adds pattern-matching-related methods to [GetInteractionsState].
extension GetInteractionsStatePatterns on GetInteractionsState {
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
    TResult Function(_GetInteractionsState value)? $default, {
    required TResult orElse(),
  }) {
    final _that = this;
    switch (_that) {
      case _GetInteractionsState() when $default != null:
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
    TResult Function(_GetInteractionsState value) $default,
  ) {
    final _that = this;
    switch (_that) {
      case _GetInteractionsState():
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
    TResult? Function(_GetInteractionsState value)? $default,
  ) {
    final _that = this;
    switch (_that) {
      case _GetInteractionsState() when $default != null:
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
            Statuses status, GetInteractionsModel? model, Failure? error)?
        $default, {
    required TResult orElse(),
  }) {
    final _that = this;
    switch (_that) {
      case _GetInteractionsState() when $default != null:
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
    TResult Function(
            Statuses status, GetInteractionsModel? model, Failure? error)
        $default,
  ) {
    final _that = this;
    switch (_that) {
      case _GetInteractionsState():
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
    TResult? Function(
            Statuses status, GetInteractionsModel? model, Failure? error)?
        $default,
  ) {
    final _that = this;
    switch (_that) {
      case _GetInteractionsState() when $default != null:
        return $default(_that.status, _that.model, _that.error);
      case _:
        return null;
    }
  }
}

/// @nodoc

class _GetInteractionsState extends GetInteractionsState {
  const _GetInteractionsState(
      {this.status = Statuses.initial, this.model, this.error})
      : super._();

  @override
  @JsonKey()
  final Statuses status;
  @override
  final GetInteractionsModel? model;
  @override
  final Failure? error;

  /// Create a copy of GetInteractionsState
  /// with the given fields replaced by the non-null parameter values.
  @override
  @JsonKey(includeFromJson: false, includeToJson: false)
  @pragma('vm:prefer-inline')
  _$GetInteractionsStateCopyWith<_GetInteractionsState> get copyWith =>
      __$GetInteractionsStateCopyWithImpl<_GetInteractionsState>(
          this, _$identity);

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _GetInteractionsState &&
            (identical(other.status, status) || other.status == status) &&
            (identical(other.model, model) || other.model == model) &&
            (identical(other.error, error) || other.error == error));
  }

  @override
  int get hashCode => Object.hash(runtimeType, status, model, error);

  @override
  String toString() {
    return 'GetInteractionsState(status: $status, model: $model, error: $error)';
  }
}

/// @nodoc
abstract mixin class _$GetInteractionsStateCopyWith<$Res>
    implements $GetInteractionsStateCopyWith<$Res> {
  factory _$GetInteractionsStateCopyWith(_GetInteractionsState value,
          $Res Function(_GetInteractionsState) _then) =
      __$GetInteractionsStateCopyWithImpl;
  @override
  @useResult
  $Res call({Statuses status, GetInteractionsModel? model, Failure? error});
}

/// @nodoc
class __$GetInteractionsStateCopyWithImpl<$Res>
    implements _$GetInteractionsStateCopyWith<$Res> {
  __$GetInteractionsStateCopyWithImpl(this._self, this._then);

  final _GetInteractionsState _self;
  final $Res Function(_GetInteractionsState) _then;

  /// Create a copy of GetInteractionsState
  /// with the given fields replaced by the non-null parameter values.
  @override
  @pragma('vm:prefer-inline')
  $Res call({
    Object? status = null,
    Object? model = freezed,
    Object? error = freezed,
  }) {
    return _then(_GetInteractionsState(
      status: null == status
          ? _self.status
          : status // ignore: cast_nullable_to_non_nullable
              as Statuses,
      model: freezed == model
          ? _self.model
          : model // ignore: cast_nullable_to_non_nullable
              as GetInteractionsModel?,
      error: freezed == error
          ? _self.error
          : error // ignore: cast_nullable_to_non_nullable
              as Failure?,
    ));
  }
}

// dart format on
