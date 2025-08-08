// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'upcoming_expense_bloc.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// dart format off
T _$identity<T>(T value) => value;

/// @nodoc
mixin _$UpcomingExpenseState {
  Failure? get error;
  List<UpcomingExpenseModel>? get expenses;
  Statuses get status;

  /// Create a copy of UpcomingExpenseState
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  @pragma('vm:prefer-inline')
  $UpcomingExpenseStateCopyWith<UpcomingExpenseState> get copyWith =>
      _$UpcomingExpenseStateCopyWithImpl<UpcomingExpenseState>(
          this as UpcomingExpenseState, _$identity);

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is UpcomingExpenseState &&
            (identical(other.error, error) || other.error == error) &&
            const DeepCollectionEquality().equals(other.expenses, expenses) &&
            (identical(other.status, status) || other.status == status));
  }

  @override
  int get hashCode => Object.hash(runtimeType, error,
      const DeepCollectionEquality().hash(expenses), status);

  @override
  String toString() {
    return 'UpcomingExpenseState(error: $error, expenses: $expenses, status: $status)';
  }
}

/// @nodoc
abstract mixin class $UpcomingExpenseStateCopyWith<$Res> {
  factory $UpcomingExpenseStateCopyWith(UpcomingExpenseState value,
          $Res Function(UpcomingExpenseState) _then) =
      _$UpcomingExpenseStateCopyWithImpl;
  @useResult
  $Res call(
      {Failure? error, List<UpcomingExpenseModel>? expenses, Statuses status});
}

/// @nodoc
class _$UpcomingExpenseStateCopyWithImpl<$Res>
    implements $UpcomingExpenseStateCopyWith<$Res> {
  _$UpcomingExpenseStateCopyWithImpl(this._self, this._then);

  final UpcomingExpenseState _self;
  final $Res Function(UpcomingExpenseState) _then;

  /// Create a copy of UpcomingExpenseState
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? error = freezed,
    Object? expenses = freezed,
    Object? status = null,
  }) {
    return _then(_self.copyWith(
      error: freezed == error
          ? _self.error
          : error // ignore: cast_nullable_to_non_nullable
              as Failure?,
      expenses: freezed == expenses
          ? _self.expenses
          : expenses // ignore: cast_nullable_to_non_nullable
              as List<UpcomingExpenseModel>?,
      status: null == status
          ? _self.status
          : status // ignore: cast_nullable_to_non_nullable
              as Statuses,
    ));
  }
}

/// Adds pattern-matching-related methods to [UpcomingExpenseState].
extension UpcomingExpenseStatePatterns on UpcomingExpenseState {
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
    TResult Function(_UpcomingExpenseState value)? $default, {
    required TResult orElse(),
  }) {
    final _that = this;
    switch (_that) {
      case _UpcomingExpenseState() when $default != null:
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
    TResult Function(_UpcomingExpenseState value) $default,
  ) {
    final _that = this;
    switch (_that) {
      case _UpcomingExpenseState():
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
    TResult? Function(_UpcomingExpenseState value)? $default,
  ) {
    final _that = this;
    switch (_that) {
      case _UpcomingExpenseState() when $default != null:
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
    TResult Function(Failure? error, List<UpcomingExpenseModel>? expenses,
            Statuses status)?
        $default, {
    required TResult orElse(),
  }) {
    final _that = this;
    switch (_that) {
      case _UpcomingExpenseState() when $default != null:
        return $default(_that.error, _that.expenses, _that.status);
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
    TResult Function(Failure? error, List<UpcomingExpenseModel>? expenses,
            Statuses status)
        $default,
  ) {
    final _that = this;
    switch (_that) {
      case _UpcomingExpenseState():
        return $default(_that.error, _that.expenses, _that.status);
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
    TResult? Function(Failure? error, List<UpcomingExpenseModel>? expenses,
            Statuses status)?
        $default,
  ) {
    final _that = this;
    switch (_that) {
      case _UpcomingExpenseState() when $default != null:
        return $default(_that.error, _that.expenses, _that.status);
      case _:
        return null;
    }
  }
}

/// @nodoc

class _UpcomingExpenseState extends UpcomingExpenseState {
  const _UpcomingExpenseState(
      {this.error,
      final List<UpcomingExpenseModel>? expenses,
      this.status = Statuses.initial})
      : _expenses = expenses,
        super._();

  @override
  final Failure? error;
  final List<UpcomingExpenseModel>? _expenses;
  @override
  List<UpcomingExpenseModel>? get expenses {
    final value = _expenses;
    if (value == null) return null;
    if (_expenses is EqualUnmodifiableListView) return _expenses;
    // ignore: implicit_dynamic_type
    return EqualUnmodifiableListView(value);
  }

  @override
  @JsonKey()
  final Statuses status;

  /// Create a copy of UpcomingExpenseState
  /// with the given fields replaced by the non-null parameter values.
  @override
  @JsonKey(includeFromJson: false, includeToJson: false)
  @pragma('vm:prefer-inline')
  _$UpcomingExpenseStateCopyWith<_UpcomingExpenseState> get copyWith =>
      __$UpcomingExpenseStateCopyWithImpl<_UpcomingExpenseState>(
          this, _$identity);

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _UpcomingExpenseState &&
            (identical(other.error, error) || other.error == error) &&
            const DeepCollectionEquality().equals(other._expenses, _expenses) &&
            (identical(other.status, status) || other.status == status));
  }

  @override
  int get hashCode => Object.hash(runtimeType, error,
      const DeepCollectionEquality().hash(_expenses), status);

  @override
  String toString() {
    return 'UpcomingExpenseState(error: $error, expenses: $expenses, status: $status)';
  }
}

/// @nodoc
abstract mixin class _$UpcomingExpenseStateCopyWith<$Res>
    implements $UpcomingExpenseStateCopyWith<$Res> {
  factory _$UpcomingExpenseStateCopyWith(_UpcomingExpenseState value,
          $Res Function(_UpcomingExpenseState) _then) =
      __$UpcomingExpenseStateCopyWithImpl;
  @override
  @useResult
  $Res call(
      {Failure? error, List<UpcomingExpenseModel>? expenses, Statuses status});
}

/// @nodoc
class __$UpcomingExpenseStateCopyWithImpl<$Res>
    implements _$UpcomingExpenseStateCopyWith<$Res> {
  __$UpcomingExpenseStateCopyWithImpl(this._self, this._then);

  final _UpcomingExpenseState _self;
  final $Res Function(_UpcomingExpenseState) _then;

  /// Create a copy of UpcomingExpenseState
  /// with the given fields replaced by the non-null parameter values.
  @override
  @pragma('vm:prefer-inline')
  $Res call({
    Object? error = freezed,
    Object? expenses = freezed,
    Object? status = null,
  }) {
    return _then(_UpcomingExpenseState(
      error: freezed == error
          ? _self.error
          : error // ignore: cast_nullable_to_non_nullable
              as Failure?,
      expenses: freezed == expenses
          ? _self._expenses
          : expenses // ignore: cast_nullable_to_non_nullable
              as List<UpcomingExpenseModel>?,
      status: null == status
          ? _self.status
          : status // ignore: cast_nullable_to_non_nullable
              as Statuses,
    ));
  }
}

// dart format on
