// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'unread_count_bloc.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// dart format off
T _$identity<T>(T value) => value;

/// @nodoc
mixin _$UnreadCountState {
  Statuses get status;
  int get count;
  Failure? get error;

  /// Create a copy of UnreadCountState
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  @pragma('vm:prefer-inline')
  $UnreadCountStateCopyWith<UnreadCountState> get copyWith =>
      _$UnreadCountStateCopyWithImpl<UnreadCountState>(
          this as UnreadCountState, _$identity);

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is UnreadCountState &&
            (identical(other.status, status) || other.status == status) &&
            (identical(other.count, count) || other.count == count) &&
            (identical(other.error, error) || other.error == error));
  }

  @override
  int get hashCode => Object.hash(runtimeType, status, count, error);

  @override
  String toString() {
    return 'UnreadCountState(status: $status, count: $count, error: $error)';
  }
}

/// @nodoc
abstract mixin class $UnreadCountStateCopyWith<$Res> {
  factory $UnreadCountStateCopyWith(
          UnreadCountState value, $Res Function(UnreadCountState) _then) =
      _$UnreadCountStateCopyWithImpl;
  @useResult
  $Res call({Statuses status, int count, Failure? error});
}

/// @nodoc
class _$UnreadCountStateCopyWithImpl<$Res>
    implements $UnreadCountStateCopyWith<$Res> {
  _$UnreadCountStateCopyWithImpl(this._self, this._then);

  final UnreadCountState _self;
  final $Res Function(UnreadCountState) _then;

  /// Create a copy of UnreadCountState
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? status = null,
    Object? count = null,
    Object? error = freezed,
  }) {
    return _then(_self.copyWith(
      status: null == status
          ? _self.status
          : status // ignore: cast_nullable_to_non_nullable
              as Statuses,
      count: null == count
          ? _self.count
          : count // ignore: cast_nullable_to_non_nullable
              as int,
      error: freezed == error
          ? _self.error
          : error // ignore: cast_nullable_to_non_nullable
              as Failure?,
    ));
  }
}

/// Adds pattern-matching-related methods to [UnreadCountState].
extension UnreadCountStatePatterns on UnreadCountState {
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
    TResult Function(_UnreadCountState value)? $default, {
    required TResult orElse(),
  }) {
    final _that = this;
    switch (_that) {
      case _UnreadCountState() when $default != null:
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
    TResult Function(_UnreadCountState value) $default,
  ) {
    final _that = this;
    switch (_that) {
      case _UnreadCountState():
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
    TResult? Function(_UnreadCountState value)? $default,
  ) {
    final _that = this;
    switch (_that) {
      case _UnreadCountState() when $default != null:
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
    TResult Function(Statuses status, int count, Failure? error)? $default, {
    required TResult orElse(),
  }) {
    final _that = this;
    switch (_that) {
      case _UnreadCountState() when $default != null:
        return $default(_that.status, _that.count, _that.error);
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
    TResult Function(Statuses status, int count, Failure? error) $default,
  ) {
    final _that = this;
    switch (_that) {
      case _UnreadCountState():
        return $default(_that.status, _that.count, _that.error);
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
    TResult? Function(Statuses status, int count, Failure? error)? $default,
  ) {
    final _that = this;
    switch (_that) {
      case _UnreadCountState() when $default != null:
        return $default(_that.status, _that.count, _that.error);
      case _:
        return null;
    }
  }
}

/// @nodoc

class _UnreadCountState extends UnreadCountState {
  const _UnreadCountState(
      {this.status = Statuses.initial, this.count = 0, this.error})
      : super._();

  @override
  @JsonKey()
  final Statuses status;
  @override
  @JsonKey()
  final int count;
  @override
  final Failure? error;

  /// Create a copy of UnreadCountState
  /// with the given fields replaced by the non-null parameter values.
  @override
  @JsonKey(includeFromJson: false, includeToJson: false)
  @pragma('vm:prefer-inline')
  _$UnreadCountStateCopyWith<_UnreadCountState> get copyWith =>
      __$UnreadCountStateCopyWithImpl<_UnreadCountState>(this, _$identity);

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _UnreadCountState &&
            (identical(other.status, status) || other.status == status) &&
            (identical(other.count, count) || other.count == count) &&
            (identical(other.error, error) || other.error == error));
  }

  @override
  int get hashCode => Object.hash(runtimeType, status, count, error);

  @override
  String toString() {
    return 'UnreadCountState(status: $status, count: $count, error: $error)';
  }
}

/// @nodoc
abstract mixin class _$UnreadCountStateCopyWith<$Res>
    implements $UnreadCountStateCopyWith<$Res> {
  factory _$UnreadCountStateCopyWith(
          _UnreadCountState value, $Res Function(_UnreadCountState) _then) =
      __$UnreadCountStateCopyWithImpl;
  @override
  @useResult
  $Res call({Statuses status, int count, Failure? error});
}

/// @nodoc
class __$UnreadCountStateCopyWithImpl<$Res>
    implements _$UnreadCountStateCopyWith<$Res> {
  __$UnreadCountStateCopyWithImpl(this._self, this._then);

  final _UnreadCountState _self;
  final $Res Function(_UnreadCountState) _then;

  /// Create a copy of UnreadCountState
  /// with the given fields replaced by the non-null parameter values.
  @override
  @pragma('vm:prefer-inline')
  $Res call({
    Object? status = null,
    Object? count = null,
    Object? error = freezed,
  }) {
    return _then(_UnreadCountState(
      status: null == status
          ? _self.status
          : status // ignore: cast_nullable_to_non_nullable
              as Statuses,
      count: null == count
          ? _self.count
          : count // ignore: cast_nullable_to_non_nullable
              as int,
      error: freezed == error
          ? _self.error
          : error // ignore: cast_nullable_to_non_nullable
              as Failure?,
    ));
  }
}

// dart format on
