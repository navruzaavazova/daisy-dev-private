// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'text_crud_bloc.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// dart format off
T _$identity<T>(T value) => value;

/// @nodoc
mixin _$TextCrudState {
  Statuses get status;
  AiCrudModel? get aiData;
  Failure? get error;

  /// Create a copy of TextCrudState
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  @pragma('vm:prefer-inline')
  $TextCrudStateCopyWith<TextCrudState> get copyWith =>
      _$TextCrudStateCopyWithImpl<TextCrudState>(
          this as TextCrudState, _$identity);

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is TextCrudState &&
            (identical(other.status, status) || other.status == status) &&
            (identical(other.aiData, aiData) || other.aiData == aiData) &&
            (identical(other.error, error) || other.error == error));
  }

  @override
  int get hashCode => Object.hash(runtimeType, status, aiData, error);

  @override
  String toString() {
    return 'TextCrudState(status: $status, aiData: $aiData, error: $error)';
  }
}

/// @nodoc
abstract mixin class $TextCrudStateCopyWith<$Res> {
  factory $TextCrudStateCopyWith(
          TextCrudState value, $Res Function(TextCrudState) _then) =
      _$TextCrudStateCopyWithImpl;
  @useResult
  $Res call({Statuses status, AiCrudModel? aiData, Failure? error});
}

/// @nodoc
class _$TextCrudStateCopyWithImpl<$Res>
    implements $TextCrudStateCopyWith<$Res> {
  _$TextCrudStateCopyWithImpl(this._self, this._then);

  final TextCrudState _self;
  final $Res Function(TextCrudState) _then;

  /// Create a copy of TextCrudState
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? status = null,
    Object? aiData = freezed,
    Object? error = freezed,
  }) {
    return _then(_self.copyWith(
      status: null == status
          ? _self.status
          : status // ignore: cast_nullable_to_non_nullable
              as Statuses,
      aiData: freezed == aiData
          ? _self.aiData
          : aiData // ignore: cast_nullable_to_non_nullable
              as AiCrudModel?,
      error: freezed == error
          ? _self.error
          : error // ignore: cast_nullable_to_non_nullable
              as Failure?,
    ));
  }
}

/// Adds pattern-matching-related methods to [TextCrudState].
extension TextCrudStatePatterns on TextCrudState {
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
    TResult Function(_TextCrudState value)? $default, {
    required TResult orElse(),
  }) {
    final _that = this;
    switch (_that) {
      case _TextCrudState() when $default != null:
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
    TResult Function(_TextCrudState value) $default,
  ) {
    final _that = this;
    switch (_that) {
      case _TextCrudState():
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
    TResult? Function(_TextCrudState value)? $default,
  ) {
    final _that = this;
    switch (_that) {
      case _TextCrudState() when $default != null:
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
    TResult Function(Statuses status, AiCrudModel? aiData, Failure? error)?
        $default, {
    required TResult orElse(),
  }) {
    final _that = this;
    switch (_that) {
      case _TextCrudState() when $default != null:
        return $default(_that.status, _that.aiData, _that.error);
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
    TResult Function(Statuses status, AiCrudModel? aiData, Failure? error)
        $default,
  ) {
    final _that = this;
    switch (_that) {
      case _TextCrudState():
        return $default(_that.status, _that.aiData, _that.error);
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
    TResult? Function(Statuses status, AiCrudModel? aiData, Failure? error)?
        $default,
  ) {
    final _that = this;
    switch (_that) {
      case _TextCrudState() when $default != null:
        return $default(_that.status, _that.aiData, _that.error);
      case _:
        return null;
    }
  }
}

/// @nodoc

class _TextCrudState extends TextCrudState {
  const _TextCrudState(
      {this.status = Statuses.initial, this.aiData, this.error})
      : super._();

  @override
  @JsonKey()
  final Statuses status;
  @override
  final AiCrudModel? aiData;
  @override
  final Failure? error;

  /// Create a copy of TextCrudState
  /// with the given fields replaced by the non-null parameter values.
  @override
  @JsonKey(includeFromJson: false, includeToJson: false)
  @pragma('vm:prefer-inline')
  _$TextCrudStateCopyWith<_TextCrudState> get copyWith =>
      __$TextCrudStateCopyWithImpl<_TextCrudState>(this, _$identity);

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _TextCrudState &&
            (identical(other.status, status) || other.status == status) &&
            (identical(other.aiData, aiData) || other.aiData == aiData) &&
            (identical(other.error, error) || other.error == error));
  }

  @override
  int get hashCode => Object.hash(runtimeType, status, aiData, error);

  @override
  String toString() {
    return 'TextCrudState(status: $status, aiData: $aiData, error: $error)';
  }
}

/// @nodoc
abstract mixin class _$TextCrudStateCopyWith<$Res>
    implements $TextCrudStateCopyWith<$Res> {
  factory _$TextCrudStateCopyWith(
          _TextCrudState value, $Res Function(_TextCrudState) _then) =
      __$TextCrudStateCopyWithImpl;
  @override
  @useResult
  $Res call({Statuses status, AiCrudModel? aiData, Failure? error});
}

/// @nodoc
class __$TextCrudStateCopyWithImpl<$Res>
    implements _$TextCrudStateCopyWith<$Res> {
  __$TextCrudStateCopyWithImpl(this._self, this._then);

  final _TextCrudState _self;
  final $Res Function(_TextCrudState) _then;

  /// Create a copy of TextCrudState
  /// with the given fields replaced by the non-null parameter values.
  @override
  @pragma('vm:prefer-inline')
  $Res call({
    Object? status = null,
    Object? aiData = freezed,
    Object? error = freezed,
  }) {
    return _then(_TextCrudState(
      status: null == status
          ? _self.status
          : status // ignore: cast_nullable_to_non_nullable
              as Statuses,
      aiData: freezed == aiData
          ? _self.aiData
          : aiData // ignore: cast_nullable_to_non_nullable
              as AiCrudModel?,
      error: freezed == error
          ? _self.error
          : error // ignore: cast_nullable_to_non_nullable
              as Failure?,
    ));
  }
}

// dart format on
