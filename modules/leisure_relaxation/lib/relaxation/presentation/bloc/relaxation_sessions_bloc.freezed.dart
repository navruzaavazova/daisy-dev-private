// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'relaxation_sessions_bloc.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// dart format off
T _$identity<T>(T value) => value;

/// @nodoc
mixin _$RelaxationSessionsState {
  Statuses get status;
  RelaxationSessionsListModel? get sessions;

  /// Фильтр, с которым сделан последний запрос первой страницы.
  RelaxationKind? get kind;
  Failure? get error;

  /// Create a copy of RelaxationSessionsState
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  @pragma('vm:prefer-inline')
  $RelaxationSessionsStateCopyWith<RelaxationSessionsState> get copyWith =>
      _$RelaxationSessionsStateCopyWithImpl<RelaxationSessionsState>(this as RelaxationSessionsState, _$identity);

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is RelaxationSessionsState &&
            (identical(other.status, status) || other.status == status) &&
            (identical(other.sessions, sessions) || other.sessions == sessions) &&
            (identical(other.kind, kind) || other.kind == kind) &&
            (identical(other.error, error) || other.error == error));
  }

  @override
  int get hashCode => Object.hash(runtimeType, status, sessions, kind, error);

  @override
  String toString() {
    return 'RelaxationSessionsState(status: $status, sessions: $sessions, kind: $kind, error: $error)';
  }
}

/// @nodoc
abstract mixin class $RelaxationSessionsStateCopyWith<$Res> {
  factory $RelaxationSessionsStateCopyWith(
          RelaxationSessionsState value, $Res Function(RelaxationSessionsState) _then) =
      _$RelaxationSessionsStateCopyWithImpl;
  @useResult
  $Res call({Statuses status, RelaxationSessionsListModel? sessions, RelaxationKind? kind, Failure? error});
}

/// @nodoc
class _$RelaxationSessionsStateCopyWithImpl<$Res> implements $RelaxationSessionsStateCopyWith<$Res> {
  _$RelaxationSessionsStateCopyWithImpl(this._self, this._then);

  final RelaxationSessionsState _self;
  final $Res Function(RelaxationSessionsState) _then;

  /// Create a copy of RelaxationSessionsState
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? status = null,
    Object? sessions = freezed,
    Object? kind = freezed,
    Object? error = freezed,
  }) {
    return _then(_self.copyWith(
      status: null == status
          ? _self.status
          : status // ignore: cast_nullable_to_non_nullable
              as Statuses,
      sessions: freezed == sessions
          ? _self.sessions
          : sessions // ignore: cast_nullable_to_non_nullable
              as RelaxationSessionsListModel?,
      kind: freezed == kind
          ? _self.kind
          : kind // ignore: cast_nullable_to_non_nullable
              as RelaxationKind?,
      error: freezed == error
          ? _self.error
          : error // ignore: cast_nullable_to_non_nullable
              as Failure?,
    ));
  }
}

/// Adds pattern-matching-related methods to [RelaxationSessionsState].
extension RelaxationSessionsStatePatterns on RelaxationSessionsState {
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
    TResult Function(_RelaxationSessionsState value)? $default, {
    required TResult orElse(),
  }) {
    final _that = this;
    switch (_that) {
      case _RelaxationSessionsState() when $default != null:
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
    TResult Function(_RelaxationSessionsState value) $default,
  ) {
    final _that = this;
    switch (_that) {
      case _RelaxationSessionsState():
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
    TResult? Function(_RelaxationSessionsState value)? $default,
  ) {
    final _that = this;
    switch (_that) {
      case _RelaxationSessionsState() when $default != null:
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
    TResult Function(Statuses status, RelaxationSessionsListModel? sessions, RelaxationKind? kind, Failure? error)?
        $default, {
    required TResult orElse(),
  }) {
    final _that = this;
    switch (_that) {
      case _RelaxationSessionsState() when $default != null:
        return $default(_that.status, _that.sessions, _that.kind, _that.error);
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
    TResult Function(Statuses status, RelaxationSessionsListModel? sessions, RelaxationKind? kind, Failure? error)
        $default,
  ) {
    final _that = this;
    switch (_that) {
      case _RelaxationSessionsState():
        return $default(_that.status, _that.sessions, _that.kind, _that.error);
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
    TResult? Function(Statuses status, RelaxationSessionsListModel? sessions, RelaxationKind? kind, Failure? error)?
        $default,
  ) {
    final _that = this;
    switch (_that) {
      case _RelaxationSessionsState() when $default != null:
        return $default(_that.status, _that.sessions, _that.kind, _that.error);
      case _:
        return null;
    }
  }
}

/// @nodoc

class _RelaxationSessionsState extends RelaxationSessionsState {
  const _RelaxationSessionsState({this.status = Statuses.initial, this.sessions, this.kind, this.error}) : super._();

  @override
  @JsonKey()
  final Statuses status;
  @override
  final RelaxationSessionsListModel? sessions;

  /// Фильтр, с которым сделан последний запрос первой страницы.
  @override
  final RelaxationKind? kind;
  @override
  final Failure? error;

  /// Create a copy of RelaxationSessionsState
  /// with the given fields replaced by the non-null parameter values.
  @override
  @JsonKey(includeFromJson: false, includeToJson: false)
  @pragma('vm:prefer-inline')
  _$RelaxationSessionsStateCopyWith<_RelaxationSessionsState> get copyWith =>
      __$RelaxationSessionsStateCopyWithImpl<_RelaxationSessionsState>(this, _$identity);

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _RelaxationSessionsState &&
            (identical(other.status, status) || other.status == status) &&
            (identical(other.sessions, sessions) || other.sessions == sessions) &&
            (identical(other.kind, kind) || other.kind == kind) &&
            (identical(other.error, error) || other.error == error));
  }

  @override
  int get hashCode => Object.hash(runtimeType, status, sessions, kind, error);

  @override
  String toString() {
    return 'RelaxationSessionsState(status: $status, sessions: $sessions, kind: $kind, error: $error)';
  }
}

/// @nodoc
abstract mixin class _$RelaxationSessionsStateCopyWith<$Res> implements $RelaxationSessionsStateCopyWith<$Res> {
  factory _$RelaxationSessionsStateCopyWith(
          _RelaxationSessionsState value, $Res Function(_RelaxationSessionsState) _then) =
      __$RelaxationSessionsStateCopyWithImpl;
  @override
  @useResult
  $Res call({Statuses status, RelaxationSessionsListModel? sessions, RelaxationKind? kind, Failure? error});
}

/// @nodoc
class __$RelaxationSessionsStateCopyWithImpl<$Res> implements _$RelaxationSessionsStateCopyWith<$Res> {
  __$RelaxationSessionsStateCopyWithImpl(this._self, this._then);

  final _RelaxationSessionsState _self;
  final $Res Function(_RelaxationSessionsState) _then;

  /// Create a copy of RelaxationSessionsState
  /// with the given fields replaced by the non-null parameter values.
  @override
  @pragma('vm:prefer-inline')
  $Res call({
    Object? status = null,
    Object? sessions = freezed,
    Object? kind = freezed,
    Object? error = freezed,
  }) {
    return _then(_RelaxationSessionsState(
      status: null == status
          ? _self.status
          : status // ignore: cast_nullable_to_non_nullable
              as Statuses,
      sessions: freezed == sessions
          ? _self.sessions
          : sessions // ignore: cast_nullable_to_non_nullable
              as RelaxationSessionsListModel?,
      kind: freezed == kind
          ? _self.kind
          : kind // ignore: cast_nullable_to_non_nullable
              as RelaxationKind?,
      error: freezed == error
          ? _self.error
          : error // ignore: cast_nullable_to_non_nullable
              as Failure?,
    ));
  }
}

// dart format on
