// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'whoop_url_bloc.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// dart format off
T _$identity<T>(T value) => value;

/// @nodoc
mixin _$WhoopUrlState {
  Failure? get error;
  WhoopUrlModel? get url;
  Statuses get status;

  /// Create a copy of WhoopUrlState
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  @pragma('vm:prefer-inline')
  $WhoopUrlStateCopyWith<WhoopUrlState> get copyWith =>
      _$WhoopUrlStateCopyWithImpl<WhoopUrlState>(
          this as WhoopUrlState, _$identity);

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is WhoopUrlState &&
            (identical(other.error, error) || other.error == error) &&
            (identical(other.url, url) || other.url == url) &&
            (identical(other.status, status) || other.status == status));
  }

  @override
  int get hashCode => Object.hash(runtimeType, error, url, status);

  @override
  String toString() {
    return 'WhoopUrlState(error: $error, url: $url, status: $status)';
  }
}

/// @nodoc
abstract mixin class $WhoopUrlStateCopyWith<$Res> {
  factory $WhoopUrlStateCopyWith(
          WhoopUrlState value, $Res Function(WhoopUrlState) _then) =
      _$WhoopUrlStateCopyWithImpl;
  @useResult
  $Res call({Failure? error, WhoopUrlModel? url, Statuses status});
}

/// @nodoc
class _$WhoopUrlStateCopyWithImpl<$Res>
    implements $WhoopUrlStateCopyWith<$Res> {
  _$WhoopUrlStateCopyWithImpl(this._self, this._then);

  final WhoopUrlState _self;
  final $Res Function(WhoopUrlState) _then;

  /// Create a copy of WhoopUrlState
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
              as WhoopUrlModel?,
      status: null == status
          ? _self.status
          : status // ignore: cast_nullable_to_non_nullable
              as Statuses,
    ));
  }
}

/// Adds pattern-matching-related methods to [WhoopUrlState].
extension WhoopUrlStatePatterns on WhoopUrlState {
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
    TResult Function(_WhoopUrlState value)? $default, {
    required TResult orElse(),
  }) {
    final _that = this;
    switch (_that) {
      case _WhoopUrlState() when $default != null:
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
    TResult Function(_WhoopUrlState value) $default,
  ) {
    final _that = this;
    switch (_that) {
      case _WhoopUrlState():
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
    TResult? Function(_WhoopUrlState value)? $default,
  ) {
    final _that = this;
    switch (_that) {
      case _WhoopUrlState() when $default != null:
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
    TResult Function(Failure? error, WhoopUrlModel? url, Statuses status)?
        $default, {
    required TResult orElse(),
  }) {
    final _that = this;
    switch (_that) {
      case _WhoopUrlState() when $default != null:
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
    TResult Function(Failure? error, WhoopUrlModel? url, Statuses status)
        $default,
  ) {
    final _that = this;
    switch (_that) {
      case _WhoopUrlState():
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
    TResult? Function(Failure? error, WhoopUrlModel? url, Statuses status)?
        $default,
  ) {
    final _that = this;
    switch (_that) {
      case _WhoopUrlState() when $default != null:
        return $default(_that.error, _that.url, _that.status);
      case _:
        return null;
    }
  }
}

/// @nodoc

class _WhoopUrlState extends WhoopUrlState {
  const _WhoopUrlState({this.error, this.url, this.status = Statuses.initial})
      : super._();

  @override
  final Failure? error;
  @override
  final WhoopUrlModel? url;
  @override
  @JsonKey()
  final Statuses status;

  /// Create a copy of WhoopUrlState
  /// with the given fields replaced by the non-null parameter values.
  @override
  @JsonKey(includeFromJson: false, includeToJson: false)
  @pragma('vm:prefer-inline')
  _$WhoopUrlStateCopyWith<_WhoopUrlState> get copyWith =>
      __$WhoopUrlStateCopyWithImpl<_WhoopUrlState>(this, _$identity);

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _WhoopUrlState &&
            (identical(other.error, error) || other.error == error) &&
            (identical(other.url, url) || other.url == url) &&
            (identical(other.status, status) || other.status == status));
  }

  @override
  int get hashCode => Object.hash(runtimeType, error, url, status);

  @override
  String toString() {
    return 'WhoopUrlState(error: $error, url: $url, status: $status)';
  }
}

/// @nodoc
abstract mixin class _$WhoopUrlStateCopyWith<$Res>
    implements $WhoopUrlStateCopyWith<$Res> {
  factory _$WhoopUrlStateCopyWith(
          _WhoopUrlState value, $Res Function(_WhoopUrlState) _then) =
      __$WhoopUrlStateCopyWithImpl;
  @override
  @useResult
  $Res call({Failure? error, WhoopUrlModel? url, Statuses status});
}

/// @nodoc
class __$WhoopUrlStateCopyWithImpl<$Res>
    implements _$WhoopUrlStateCopyWith<$Res> {
  __$WhoopUrlStateCopyWithImpl(this._self, this._then);

  final _WhoopUrlState _self;
  final $Res Function(_WhoopUrlState) _then;

  /// Create a copy of WhoopUrlState
  /// with the given fields replaced by the non-null parameter values.
  @override
  @pragma('vm:prefer-inline')
  $Res call({
    Object? error = freezed,
    Object? url = freezed,
    Object? status = null,
  }) {
    return _then(_WhoopUrlState(
      error: freezed == error
          ? _self.error
          : error // ignore: cast_nullable_to_non_nullable
              as Failure?,
      url: freezed == url
          ? _self.url
          : url // ignore: cast_nullable_to_non_nullable
              as WhoopUrlModel?,
      status: null == status
          ? _self.status
          : status // ignore: cast_nullable_to_non_nullable
              as Statuses,
    ));
  }
}

// dart format on
