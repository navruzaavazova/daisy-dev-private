// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'export_report_bloc.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// dart format off
T _$identity<T>(T value) => value;

/// @nodoc
mixin _$ExportReportState {
  Statuses get status;

  /// Итог последнего экспорта. `null`, пока экспорт идёт или упал.
  ExportOutcome? get outcome;
  Failure? get error;

  /// Create a copy of ExportReportState
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  @pragma('vm:prefer-inline')
  $ExportReportStateCopyWith<ExportReportState> get copyWith =>
      _$ExportReportStateCopyWithImpl<ExportReportState>(
          this as ExportReportState, _$identity);

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is ExportReportState &&
            (identical(other.status, status) || other.status == status) &&
            (identical(other.outcome, outcome) || other.outcome == outcome) &&
            (identical(other.error, error) || other.error == error));
  }

  @override
  int get hashCode => Object.hash(runtimeType, status, outcome, error);

  @override
  String toString() {
    return 'ExportReportState(status: $status, outcome: $outcome, error: $error)';
  }
}

/// @nodoc
abstract mixin class $ExportReportStateCopyWith<$Res> {
  factory $ExportReportStateCopyWith(
          ExportReportState value, $Res Function(ExportReportState) _then) =
      _$ExportReportStateCopyWithImpl;
  @useResult
  $Res call({Statuses status, ExportOutcome? outcome, Failure? error});
}

/// @nodoc
class _$ExportReportStateCopyWithImpl<$Res>
    implements $ExportReportStateCopyWith<$Res> {
  _$ExportReportStateCopyWithImpl(this._self, this._then);

  final ExportReportState _self;
  final $Res Function(ExportReportState) _then;

  /// Create a copy of ExportReportState
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? status = null,
    Object? outcome = freezed,
    Object? error = freezed,
  }) {
    return _then(_self.copyWith(
      status: null == status
          ? _self.status
          : status // ignore: cast_nullable_to_non_nullable
              as Statuses,
      outcome: freezed == outcome
          ? _self.outcome
          : outcome // ignore: cast_nullable_to_non_nullable
              as ExportOutcome?,
      error: freezed == error
          ? _self.error
          : error // ignore: cast_nullable_to_non_nullable
              as Failure?,
    ));
  }
}

/// Adds pattern-matching-related methods to [ExportReportState].
extension ExportReportStatePatterns on ExportReportState {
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
    TResult Function(_ExportReportState value)? $default, {
    required TResult orElse(),
  }) {
    final _that = this;
    switch (_that) {
      case _ExportReportState() when $default != null:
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
    TResult Function(_ExportReportState value) $default,
  ) {
    final _that = this;
    switch (_that) {
      case _ExportReportState():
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
    TResult? Function(_ExportReportState value)? $default,
  ) {
    final _that = this;
    switch (_that) {
      case _ExportReportState() when $default != null:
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
    TResult Function(Statuses status, ExportOutcome? outcome, Failure? error)?
        $default, {
    required TResult orElse(),
  }) {
    final _that = this;
    switch (_that) {
      case _ExportReportState() when $default != null:
        return $default(_that.status, _that.outcome, _that.error);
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
    TResult Function(Statuses status, ExportOutcome? outcome, Failure? error)
        $default,
  ) {
    final _that = this;
    switch (_that) {
      case _ExportReportState():
        return $default(_that.status, _that.outcome, _that.error);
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
    TResult? Function(Statuses status, ExportOutcome? outcome, Failure? error)?
        $default,
  ) {
    final _that = this;
    switch (_that) {
      case _ExportReportState() when $default != null:
        return $default(_that.status, _that.outcome, _that.error);
      case _:
        return null;
    }
  }
}

/// @nodoc

class _ExportReportState implements ExportReportState {
  const _ExportReportState(
      {this.status = Statuses.initial, this.outcome, this.error});

  @override
  @JsonKey()
  final Statuses status;

  /// Итог последнего экспорта. `null`, пока экспорт идёт или упал.
  @override
  final ExportOutcome? outcome;
  @override
  final Failure? error;

  /// Create a copy of ExportReportState
  /// with the given fields replaced by the non-null parameter values.
  @override
  @JsonKey(includeFromJson: false, includeToJson: false)
  @pragma('vm:prefer-inline')
  _$ExportReportStateCopyWith<_ExportReportState> get copyWith =>
      __$ExportReportStateCopyWithImpl<_ExportReportState>(this, _$identity);

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _ExportReportState &&
            (identical(other.status, status) || other.status == status) &&
            (identical(other.outcome, outcome) || other.outcome == outcome) &&
            (identical(other.error, error) || other.error == error));
  }

  @override
  int get hashCode => Object.hash(runtimeType, status, outcome, error);

  @override
  String toString() {
    return 'ExportReportState(status: $status, outcome: $outcome, error: $error)';
  }
}

/// @nodoc
abstract mixin class _$ExportReportStateCopyWith<$Res>
    implements $ExportReportStateCopyWith<$Res> {
  factory _$ExportReportStateCopyWith(
          _ExportReportState value, $Res Function(_ExportReportState) _then) =
      __$ExportReportStateCopyWithImpl;
  @override
  @useResult
  $Res call({Statuses status, ExportOutcome? outcome, Failure? error});
}

/// @nodoc
class __$ExportReportStateCopyWithImpl<$Res>
    implements _$ExportReportStateCopyWith<$Res> {
  __$ExportReportStateCopyWithImpl(this._self, this._then);

  final _ExportReportState _self;
  final $Res Function(_ExportReportState) _then;

  /// Create a copy of ExportReportState
  /// with the given fields replaced by the non-null parameter values.
  @override
  @pragma('vm:prefer-inline')
  $Res call({
    Object? status = null,
    Object? outcome = freezed,
    Object? error = freezed,
  }) {
    return _then(_ExportReportState(
      status: null == status
          ? _self.status
          : status // ignore: cast_nullable_to_non_nullable
              as Statuses,
      outcome: freezed == outcome
          ? _self.outcome
          : outcome // ignore: cast_nullable_to_non_nullable
              as ExportOutcome?,
      error: freezed == error
          ? _self.error
          : error // ignore: cast_nullable_to_non_nullable
              as Failure?,
    ));
  }
}

// dart format on
