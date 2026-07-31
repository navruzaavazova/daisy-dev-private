// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'edit_relaxation_session_bloc.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// dart format off
T _$identity<T>(T value) => value;

/// @nodoc
mixin _$EditRelaxationSessionState {
  Statuses get status;
  RelaxationSessionModel? get session;
  String? get message;
  Failure? get error;

  /// Create a copy of EditRelaxationSessionState
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  @pragma('vm:prefer-inline')
  $EditRelaxationSessionStateCopyWith<EditRelaxationSessionState> get copyWith =>
      _$EditRelaxationSessionStateCopyWithImpl<EditRelaxationSessionState>(
          this as EditRelaxationSessionState, _$identity);

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is EditRelaxationSessionState &&
            (identical(other.status, status) || other.status == status) &&
            (identical(other.session, session) || other.session == session) &&
            (identical(other.message, message) || other.message == message) &&
            (identical(other.error, error) || other.error == error));
  }

  @override
  int get hashCode => Object.hash(runtimeType, status, session, message, error);

  @override
  String toString() {
    return 'EditRelaxationSessionState(status: $status, session: $session, message: $message, error: $error)';
  }
}

/// @nodoc
abstract mixin class $EditRelaxationSessionStateCopyWith<$Res> {
  factory $EditRelaxationSessionStateCopyWith(
          EditRelaxationSessionState value, $Res Function(EditRelaxationSessionState) _then) =
      _$EditRelaxationSessionStateCopyWithImpl;
  @useResult
  $Res call({Statuses status, RelaxationSessionModel? session, String? message, Failure? error});
}

/// @nodoc
class _$EditRelaxationSessionStateCopyWithImpl<$Res> implements $EditRelaxationSessionStateCopyWith<$Res> {
  _$EditRelaxationSessionStateCopyWithImpl(this._self, this._then);

  final EditRelaxationSessionState _self;
  final $Res Function(EditRelaxationSessionState) _then;

  /// Create a copy of EditRelaxationSessionState
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? status = null,
    Object? session = freezed,
    Object? message = freezed,
    Object? error = freezed,
  }) {
    return _then(_self.copyWith(
      status: null == status
          ? _self.status
          : status // ignore: cast_nullable_to_non_nullable
              as Statuses,
      session: freezed == session
          ? _self.session
          : session // ignore: cast_nullable_to_non_nullable
              as RelaxationSessionModel?,
      message: freezed == message
          ? _self.message
          : message // ignore: cast_nullable_to_non_nullable
              as String?,
      error: freezed == error
          ? _self.error
          : error // ignore: cast_nullable_to_non_nullable
              as Failure?,
    ));
  }
}

/// Adds pattern-matching-related methods to [EditRelaxationSessionState].
extension EditRelaxationSessionStatePatterns on EditRelaxationSessionState {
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
    TResult Function(_EditRelaxationSessionState value)? $default, {
    required TResult orElse(),
  }) {
    final _that = this;
    switch (_that) {
      case _EditRelaxationSessionState() when $default != null:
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
    TResult Function(_EditRelaxationSessionState value) $default,
  ) {
    final _that = this;
    switch (_that) {
      case _EditRelaxationSessionState():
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
    TResult? Function(_EditRelaxationSessionState value)? $default,
  ) {
    final _that = this;
    switch (_that) {
      case _EditRelaxationSessionState() when $default != null:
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
    TResult Function(Statuses status, RelaxationSessionModel? session, String? message, Failure? error)? $default, {
    required TResult orElse(),
  }) {
    final _that = this;
    switch (_that) {
      case _EditRelaxationSessionState() when $default != null:
        return $default(_that.status, _that.session, _that.message, _that.error);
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
    TResult Function(Statuses status, RelaxationSessionModel? session, String? message, Failure? error) $default,
  ) {
    final _that = this;
    switch (_that) {
      case _EditRelaxationSessionState():
        return $default(_that.status, _that.session, _that.message, _that.error);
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
    TResult? Function(Statuses status, RelaxationSessionModel? session, String? message, Failure? error)? $default,
  ) {
    final _that = this;
    switch (_that) {
      case _EditRelaxationSessionState() when $default != null:
        return $default(_that.status, _that.session, _that.message, _that.error);
      case _:
        return null;
    }
  }
}

/// @nodoc

class _EditRelaxationSessionState extends EditRelaxationSessionState {
  const _EditRelaxationSessionState({this.status = Statuses.initial, this.session, this.message, this.error})
      : super._();

  @override
  @JsonKey()
  final Statuses status;
  @override
  final RelaxationSessionModel? session;
  @override
  final String? message;
  @override
  final Failure? error;

  /// Create a copy of EditRelaxationSessionState
  /// with the given fields replaced by the non-null parameter values.
  @override
  @JsonKey(includeFromJson: false, includeToJson: false)
  @pragma('vm:prefer-inline')
  _$EditRelaxationSessionStateCopyWith<_EditRelaxationSessionState> get copyWith =>
      __$EditRelaxationSessionStateCopyWithImpl<_EditRelaxationSessionState>(this, _$identity);

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _EditRelaxationSessionState &&
            (identical(other.status, status) || other.status == status) &&
            (identical(other.session, session) || other.session == session) &&
            (identical(other.message, message) || other.message == message) &&
            (identical(other.error, error) || other.error == error));
  }

  @override
  int get hashCode => Object.hash(runtimeType, status, session, message, error);

  @override
  String toString() {
    return 'EditRelaxationSessionState(status: $status, session: $session, message: $message, error: $error)';
  }
}

/// @nodoc
abstract mixin class _$EditRelaxationSessionStateCopyWith<$Res> implements $EditRelaxationSessionStateCopyWith<$Res> {
  factory _$EditRelaxationSessionStateCopyWith(
          _EditRelaxationSessionState value, $Res Function(_EditRelaxationSessionState) _then) =
      __$EditRelaxationSessionStateCopyWithImpl;
  @override
  @useResult
  $Res call({Statuses status, RelaxationSessionModel? session, String? message, Failure? error});
}

/// @nodoc
class __$EditRelaxationSessionStateCopyWithImpl<$Res> implements _$EditRelaxationSessionStateCopyWith<$Res> {
  __$EditRelaxationSessionStateCopyWithImpl(this._self, this._then);

  final _EditRelaxationSessionState _self;
  final $Res Function(_EditRelaxationSessionState) _then;

  /// Create a copy of EditRelaxationSessionState
  /// with the given fields replaced by the non-null parameter values.
  @override
  @pragma('vm:prefer-inline')
  $Res call({
    Object? status = null,
    Object? session = freezed,
    Object? message = freezed,
    Object? error = freezed,
  }) {
    return _then(_EditRelaxationSessionState(
      status: null == status
          ? _self.status
          : status // ignore: cast_nullable_to_non_nullable
              as Statuses,
      session: freezed == session
          ? _self.session
          : session // ignore: cast_nullable_to_non_nullable
              as RelaxationSessionModel?,
      message: freezed == message
          ? _self.message
          : message // ignore: cast_nullable_to_non_nullable
              as String?,
      error: freezed == error
          ? _self.error
          : error // ignore: cast_nullable_to_non_nullable
              as Failure?,
    ));
  }
}

// dart format on
