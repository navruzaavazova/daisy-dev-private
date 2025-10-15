// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'ai_insights_bloc.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// dart format off
T _$identity<T>(T value) => value;

/// @nodoc
mixin _$AiInsightsState {
  Statuses get status;
  AiInsightsModel? get data;
  Failure? get error;

  /// Create a copy of AiInsightsState
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  @pragma('vm:prefer-inline')
  $AiInsightsStateCopyWith<AiInsightsState> get copyWith =>
      _$AiInsightsStateCopyWithImpl<AiInsightsState>(
          this as AiInsightsState, _$identity);

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is AiInsightsState &&
            (identical(other.status, status) || other.status == status) &&
            (identical(other.data, data) || other.data == data) &&
            (identical(other.error, error) || other.error == error));
  }

  @override
  int get hashCode => Object.hash(runtimeType, status, data, error);

  @override
  String toString() {
    return 'AiInsightsState(status: $status, data: $data, error: $error)';
  }
}

/// @nodoc
abstract mixin class $AiInsightsStateCopyWith<$Res> {
  factory $AiInsightsStateCopyWith(
          AiInsightsState value, $Res Function(AiInsightsState) _then) =
      _$AiInsightsStateCopyWithImpl;
  @useResult
  $Res call({Statuses status, AiInsightsModel? data, Failure? error});
}

/// @nodoc
class _$AiInsightsStateCopyWithImpl<$Res>
    implements $AiInsightsStateCopyWith<$Res> {
  _$AiInsightsStateCopyWithImpl(this._self, this._then);

  final AiInsightsState _self;
  final $Res Function(AiInsightsState) _then;

  /// Create a copy of AiInsightsState
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? status = null,
    Object? data = freezed,
    Object? error = freezed,
  }) {
    return _then(_self.copyWith(
      status: null == status
          ? _self.status
          : status // ignore: cast_nullable_to_non_nullable
              as Statuses,
      data: freezed == data
          ? _self.data
          : data // ignore: cast_nullable_to_non_nullable
              as AiInsightsModel?,
      error: freezed == error
          ? _self.error
          : error // ignore: cast_nullable_to_non_nullable
              as Failure?,
    ));
  }
}

/// Adds pattern-matching-related methods to [AiInsightsState].
extension AiInsightsStatePatterns on AiInsightsState {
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
    TResult Function(_AiInsightsState value)? $default, {
    required TResult orElse(),
  }) {
    final _that = this;
    switch (_that) {
      case _AiInsightsState() when $default != null:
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
    TResult Function(_AiInsightsState value) $default,
  ) {
    final _that = this;
    switch (_that) {
      case _AiInsightsState():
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
    TResult? Function(_AiInsightsState value)? $default,
  ) {
    final _that = this;
    switch (_that) {
      case _AiInsightsState() when $default != null:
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
    TResult Function(Statuses status, AiInsightsModel? data, Failure? error)?
        $default, {
    required TResult orElse(),
  }) {
    final _that = this;
    switch (_that) {
      case _AiInsightsState() when $default != null:
        return $default(_that.status, _that.data, _that.error);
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
    TResult Function(Statuses status, AiInsightsModel? data, Failure? error)
        $default,
  ) {
    final _that = this;
    switch (_that) {
      case _AiInsightsState():
        return $default(_that.status, _that.data, _that.error);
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
    TResult? Function(Statuses status, AiInsightsModel? data, Failure? error)?
        $default,
  ) {
    final _that = this;
    switch (_that) {
      case _AiInsightsState() when $default != null:
        return $default(_that.status, _that.data, _that.error);
      case _:
        return null;
    }
  }
}

/// @nodoc

class _AiInsightsState extends AiInsightsState {
  const _AiInsightsState(
      {this.status = Statuses.initial, this.data, this.error})
      : super._();

  @override
  @JsonKey()
  final Statuses status;
  @override
  final AiInsightsModel? data;
  @override
  final Failure? error;

  /// Create a copy of AiInsightsState
  /// with the given fields replaced by the non-null parameter values.
  @override
  @JsonKey(includeFromJson: false, includeToJson: false)
  @pragma('vm:prefer-inline')
  _$AiInsightsStateCopyWith<_AiInsightsState> get copyWith =>
      __$AiInsightsStateCopyWithImpl<_AiInsightsState>(this, _$identity);

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _AiInsightsState &&
            (identical(other.status, status) || other.status == status) &&
            (identical(other.data, data) || other.data == data) &&
            (identical(other.error, error) || other.error == error));
  }

  @override
  int get hashCode => Object.hash(runtimeType, status, data, error);

  @override
  String toString() {
    return 'AiInsightsState(status: $status, data: $data, error: $error)';
  }
}

/// @nodoc
abstract mixin class _$AiInsightsStateCopyWith<$Res>
    implements $AiInsightsStateCopyWith<$Res> {
  factory _$AiInsightsStateCopyWith(
          _AiInsightsState value, $Res Function(_AiInsightsState) _then) =
      __$AiInsightsStateCopyWithImpl;
  @override
  @useResult
  $Res call({Statuses status, AiInsightsModel? data, Failure? error});
}

/// @nodoc
class __$AiInsightsStateCopyWithImpl<$Res>
    implements _$AiInsightsStateCopyWith<$Res> {
  __$AiInsightsStateCopyWithImpl(this._self, this._then);

  final _AiInsightsState _self;
  final $Res Function(_AiInsightsState) _then;

  /// Create a copy of AiInsightsState
  /// with the given fields replaced by the non-null parameter values.
  @override
  @pragma('vm:prefer-inline')
  $Res call({
    Object? status = null,
    Object? data = freezed,
    Object? error = freezed,
  }) {
    return _then(_AiInsightsState(
      status: null == status
          ? _self.status
          : status // ignore: cast_nullable_to_non_nullable
              as Statuses,
      data: freezed == data
          ? _self.data
          : data // ignore: cast_nullable_to_non_nullable
              as AiInsightsModel?,
      error: freezed == error
          ? _self.error
          : error // ignore: cast_nullable_to_non_nullable
              as Failure?,
    ));
  }
}

// dart format on
