// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'garmin_auth_url_bloc.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// dart format off
T _$identity<T>(T value) => value;

/// @nodoc
mixin _$GarminAuthUrlState {
  Failure? get error;
  GarminUrlModel? get url;
  Statuses get status;

  /// Create a copy of GarminAuthUrlState
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  @pragma('vm:prefer-inline')
  $GarminAuthUrlStateCopyWith<GarminAuthUrlState> get copyWith =>
      _$GarminAuthUrlStateCopyWithImpl<GarminAuthUrlState>(
          this as GarminAuthUrlState, _$identity);

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is GarminAuthUrlState &&
            (identical(other.error, error) || other.error == error) &&
            (identical(other.url, url) || other.url == url) &&
            (identical(other.status, status) || other.status == status));
  }

  @override
  int get hashCode => Object.hash(runtimeType, error, url, status);

  @override
  String toString() {
    return 'GarminAuthUrlState(error: $error, url: $url, status: $status)';
  }
}

/// @nodoc
abstract mixin class $GarminAuthUrlStateCopyWith<$Res> {
  factory $GarminAuthUrlStateCopyWith(
          GarminAuthUrlState value, $Res Function(GarminAuthUrlState) _then) =
      _$GarminAuthUrlStateCopyWithImpl;
  @useResult
  $Res call({Failure? error, GarminUrlModel? url, Statuses status});
}

/// @nodoc
class _$GarminAuthUrlStateCopyWithImpl<$Res>
    implements $GarminAuthUrlStateCopyWith<$Res> {
  _$GarminAuthUrlStateCopyWithImpl(this._self, this._then);

  final GarminAuthUrlState _self;
  final $Res Function(GarminAuthUrlState) _then;

  /// Create a copy of GarminAuthUrlState
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? error = freezed,
    Object? url = freezed,
    Object? status = null,
  }) {
    return _then(_self.copyWith(
      error: freezed == error
          ? _self.error
          : error // ignore: cast_nullable_to_non_nullable
              as Failure?,
      url: freezed == url
          ? _self.url
          : url // ignore: cast_nullable_to_non_nullable
              as GarminUrlModel?,
      status: null == status
          ? _self.status
          : status // ignore: cast_nullable_to_non_nullable
              as Statuses,
    ));
  }
}

/// Adds pattern-matching-related methods to [GarminAuthUrlState].
extension GarminAuthUrlStatePatterns on GarminAuthUrlState {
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
    TResult Function(_GarminAuthUrlState value)? $default, {
    required TResult orElse(),
  }) {
    final _that = this;
    switch (_that) {
      case _GarminAuthUrlState() when $default != null:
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
    TResult Function(_GarminAuthUrlState value) $default,
  ) {
    final _that = this;
    switch (_that) {
      case _GarminAuthUrlState():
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
    TResult? Function(_GarminAuthUrlState value)? $default,
  ) {
    final _that = this;
    switch (_that) {
      case _GarminAuthUrlState() when $default != null:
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
    TResult Function(Failure? error, GarminUrlModel? url, Statuses status)?
        $default, {
    required TResult orElse(),
  }) {
    final _that = this;
    switch (_that) {
      case _GarminAuthUrlState() when $default != null:
        return $default(_that.error, _that.url, _that.status);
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
    TResult Function(Failure? error, GarminUrlModel? url, Statuses status)
        $default,
  ) {
    final _that = this;
    switch (_that) {
      case _GarminAuthUrlState():
        return $default(_that.error, _that.url, _that.status);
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
    TResult? Function(Failure? error, GarminUrlModel? url, Statuses status)?
        $default,
  ) {
    final _that = this;
    switch (_that) {
      case _GarminAuthUrlState() when $default != null:
        return $default(_that.error, _that.url, _that.status);
      case _:
        return null;
    }
  }
}

/// @nodoc

class _GarminAuthUrlState extends GarminAuthUrlState {
  const _GarminAuthUrlState(
      {this.error, this.url, this.status = Statuses.initial})
      : super._();

  @override
  final Failure? error;
  @override
  final GarminUrlModel? url;
  @override
  @JsonKey()
  final Statuses status;

  /// Create a copy of GarminAuthUrlState
  /// with the given fields replaced by the non-null parameter values.
  @override
  @JsonKey(includeFromJson: false, includeToJson: false)
  @pragma('vm:prefer-inline')
  _$GarminAuthUrlStateCopyWith<_GarminAuthUrlState> get copyWith =>
      __$GarminAuthUrlStateCopyWithImpl<_GarminAuthUrlState>(this, _$identity);

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _GarminAuthUrlState &&
            (identical(other.error, error) || other.error == error) &&
            (identical(other.url, url) || other.url == url) &&
            (identical(other.status, status) || other.status == status));
  }

  @override
  int get hashCode => Object.hash(runtimeType, error, url, status);

  @override
  String toString() {
    return 'GarminAuthUrlState(error: $error, url: $url, status: $status)';
  }
}

/// @nodoc
abstract mixin class _$GarminAuthUrlStateCopyWith<$Res>
    implements $GarminAuthUrlStateCopyWith<$Res> {
  factory _$GarminAuthUrlStateCopyWith(
          _GarminAuthUrlState value, $Res Function(_GarminAuthUrlState) _then) =
      __$GarminAuthUrlStateCopyWithImpl;
  @override
  @useResult
  $Res call({Failure? error, GarminUrlModel? url, Statuses status});
}

/// @nodoc
class __$GarminAuthUrlStateCopyWithImpl<$Res>
    implements _$GarminAuthUrlStateCopyWith<$Res> {
  __$GarminAuthUrlStateCopyWithImpl(this._self, this._then);

  final _GarminAuthUrlState _self;
  final $Res Function(_GarminAuthUrlState) _then;

  /// Create a copy of GarminAuthUrlState
  /// with the given fields replaced by the non-null parameter values.
  @override
  @pragma('vm:prefer-inline')
  $Res call({
    Object? error = freezed,
    Object? url = freezed,
    Object? status = null,
  }) {
    return _then(_GarminAuthUrlState(
      error: freezed == error
          ? _self.error
          : error // ignore: cast_nullable_to_non_nullable
              as Failure?,
      url: freezed == url
          ? _self.url
          : url // ignore: cast_nullable_to_non_nullable
              as GarminUrlModel?,
      status: null == status
          ? _self.status
          : status // ignore: cast_nullable_to_non_nullable
              as Statuses,
    ));
  }
}

// dart format on
