// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'get_profile_info_bloc.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// dart format off
T _$identity<T>(T value) => value;

/// @nodoc
mixin _$GetProfileInfoState {
  Statuses get status;
  ProfileModel? get profile;
  Failure? get error;

  /// Create a copy of GetProfileInfoState
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  @pragma('vm:prefer-inline')
  $GetProfileInfoStateCopyWith<GetProfileInfoState> get copyWith =>
      _$GetProfileInfoStateCopyWithImpl<GetProfileInfoState>(
          this as GetProfileInfoState, _$identity);

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is GetProfileInfoState &&
            (identical(other.status, status) || other.status == status) &&
            (identical(other.profile, profile) || other.profile == profile) &&
            (identical(other.error, error) || other.error == error));
  }

  @override
  int get hashCode => Object.hash(runtimeType, status, profile, error);

  @override
  String toString() {
    return 'GetProfileInfoState(status: $status, profile: $profile, error: $error)';
  }
}

/// @nodoc
abstract mixin class $GetProfileInfoStateCopyWith<$Res> {
  factory $GetProfileInfoStateCopyWith(
          GetProfileInfoState value, $Res Function(GetProfileInfoState) _then) =
      _$GetProfileInfoStateCopyWithImpl;
  @useResult
  $Res call({Statuses status, ProfileModel? profile, Failure? error});
}

/// @nodoc
class _$GetProfileInfoStateCopyWithImpl<$Res>
    implements $GetProfileInfoStateCopyWith<$Res> {
  _$GetProfileInfoStateCopyWithImpl(this._self, this._then);

  final GetProfileInfoState _self;
  final $Res Function(GetProfileInfoState) _then;

  /// Create a copy of GetProfileInfoState
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? status = null,
    Object? profile = freezed,
    Object? error = freezed,
  }) {
    return _then(_self.copyWith(
      status: null == status
          ? _self.status
          : status // ignore: cast_nullable_to_non_nullable
              as Statuses,
      profile: freezed == profile
          ? _self.profile
          : profile // ignore: cast_nullable_to_non_nullable
              as ProfileModel?,
      error: freezed == error
          ? _self.error
          : error // ignore: cast_nullable_to_non_nullable
              as Failure?,
    ));
  }
}

/// Adds pattern-matching-related methods to [GetProfileInfoState].
extension GetProfileInfoStatePatterns on GetProfileInfoState {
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
    TResult Function(_GetProfileInfoState value)? $default, {
    required TResult orElse(),
  }) {
    final _that = this;
    switch (_that) {
      case _GetProfileInfoState() when $default != null:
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
    TResult Function(_GetProfileInfoState value) $default,
  ) {
    final _that = this;
    switch (_that) {
      case _GetProfileInfoState():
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
    TResult? Function(_GetProfileInfoState value)? $default,
  ) {
    final _that = this;
    switch (_that) {
      case _GetProfileInfoState() when $default != null:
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
    TResult Function(Statuses status, ProfileModel? profile, Failure? error)?
        $default, {
    required TResult orElse(),
  }) {
    final _that = this;
    switch (_that) {
      case _GetProfileInfoState() when $default != null:
        return $default(_that.status, _that.profile, _that.error);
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
    TResult Function(Statuses status, ProfileModel? profile, Failure? error)
        $default,
  ) {
    final _that = this;
    switch (_that) {
      case _GetProfileInfoState():
        return $default(_that.status, _that.profile, _that.error);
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
    TResult? Function(Statuses status, ProfileModel? profile, Failure? error)?
        $default,
  ) {
    final _that = this;
    switch (_that) {
      case _GetProfileInfoState() when $default != null:
        return $default(_that.status, _that.profile, _that.error);
      case _:
        return null;
    }
  }
}

/// @nodoc

class _GetProfileInfoState extends GetProfileInfoState {
  const _GetProfileInfoState(
      {this.status = Statuses.initial, this.profile, this.error})
      : super._();

  @override
  @JsonKey()
  final Statuses status;
  @override
  final ProfileModel? profile;
  @override
  final Failure? error;

  /// Create a copy of GetProfileInfoState
  /// with the given fields replaced by the non-null parameter values.
  @override
  @JsonKey(includeFromJson: false, includeToJson: false)
  @pragma('vm:prefer-inline')
  _$GetProfileInfoStateCopyWith<_GetProfileInfoState> get copyWith =>
      __$GetProfileInfoStateCopyWithImpl<_GetProfileInfoState>(
          this, _$identity);

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _GetProfileInfoState &&
            (identical(other.status, status) || other.status == status) &&
            (identical(other.profile, profile) || other.profile == profile) &&
            (identical(other.error, error) || other.error == error));
  }

  @override
  int get hashCode => Object.hash(runtimeType, status, profile, error);

  @override
  String toString() {
    return 'GetProfileInfoState(status: $status, profile: $profile, error: $error)';
  }
}

/// @nodoc
abstract mixin class _$GetProfileInfoStateCopyWith<$Res>
    implements $GetProfileInfoStateCopyWith<$Res> {
  factory _$GetProfileInfoStateCopyWith(_GetProfileInfoState value,
          $Res Function(_GetProfileInfoState) _then) =
      __$GetProfileInfoStateCopyWithImpl;
  @override
  @useResult
  $Res call({Statuses status, ProfileModel? profile, Failure? error});
}

/// @nodoc
class __$GetProfileInfoStateCopyWithImpl<$Res>
    implements _$GetProfileInfoStateCopyWith<$Res> {
  __$GetProfileInfoStateCopyWithImpl(this._self, this._then);

  final _GetProfileInfoState _self;
  final $Res Function(_GetProfileInfoState) _then;

  /// Create a copy of GetProfileInfoState
  /// with the given fields replaced by the non-null parameter values.
  @override
  @pragma('vm:prefer-inline')
  $Res call({
    Object? status = null,
    Object? profile = freezed,
    Object? error = freezed,
  }) {
    return _then(_GetProfileInfoState(
      status: null == status
          ? _self.status
          : status // ignore: cast_nullable_to_non_nullable
              as Statuses,
      profile: freezed == profile
          ? _self.profile
          : profile // ignore: cast_nullable_to_non_nullable
              as ProfileModel?,
      error: freezed == error
          ? _self.error
          : error // ignore: cast_nullable_to_non_nullable
              as Failure?,
    ));
  }
}

// dart format on
