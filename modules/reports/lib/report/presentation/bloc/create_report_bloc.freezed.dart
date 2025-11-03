// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'create_report_bloc.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// dart format off
T _$identity<T>(T value) => value;

/// @nodoc
mixin _$CreateReportState {
  Statuses get status;
  List<ReportModel>? get reports;
  Failure? get error;

  /// Create a copy of CreateReportState
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  @pragma('vm:prefer-inline')
  $CreateReportStateCopyWith<CreateReportState> get copyWith =>
      _$CreateReportStateCopyWithImpl<CreateReportState>(
          this as CreateReportState, _$identity);

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is CreateReportState &&
            (identical(other.status, status) || other.status == status) &&
            const DeepCollectionEquality().equals(other.reports, reports) &&
            (identical(other.error, error) || other.error == error));
  }

  @override
  int get hashCode => Object.hash(
      runtimeType, status, const DeepCollectionEquality().hash(reports), error);

  @override
  String toString() {
    return 'CreateReportState(status: $status, reports: $reports, error: $error)';
  }
}

/// @nodoc
abstract mixin class $CreateReportStateCopyWith<$Res> {
  factory $CreateReportStateCopyWith(
          CreateReportState value, $Res Function(CreateReportState) _then) =
      _$CreateReportStateCopyWithImpl;
  @useResult
  $Res call({Statuses status, List<ReportModel>? reports, Failure? error});
}

/// @nodoc
class _$CreateReportStateCopyWithImpl<$Res>
    implements $CreateReportStateCopyWith<$Res> {
  _$CreateReportStateCopyWithImpl(this._self, this._then);

  final CreateReportState _self;
  final $Res Function(CreateReportState) _then;

  /// Create a copy of CreateReportState
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? status = null,
    Object? reports = freezed,
    Object? error = freezed,
  }) {
    return _then(_self.copyWith(
      status: null == status
          ? _self.status
          : status // ignore: cast_nullable_to_non_nullable
              as Statuses,
      reports: freezed == reports
          ? _self.reports
          : reports // ignore: cast_nullable_to_non_nullable
              as List<ReportModel>?,
      error: freezed == error
          ? _self.error
          : error // ignore: cast_nullable_to_non_nullable
              as Failure?,
    ));
  }
}

/// Adds pattern-matching-related methods to [CreateReportState].
extension CreateReportStatePatterns on CreateReportState {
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
    TResult Function(_CreateReportState value)? $default, {
    required TResult orElse(),
  }) {
    final _that = this;
    switch (_that) {
      case _CreateReportState() when $default != null:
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
    TResult Function(_CreateReportState value) $default,
  ) {
    final _that = this;
    switch (_that) {
      case _CreateReportState():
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
    TResult? Function(_CreateReportState value)? $default,
  ) {
    final _that = this;
    switch (_that) {
      case _CreateReportState() when $default != null:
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
    TResult Function(
            Statuses status, List<ReportModel>? reports, Failure? error)?
        $default, {
    required TResult orElse(),
  }) {
    final _that = this;
    switch (_that) {
      case _CreateReportState() when $default != null:
        return $default(_that.status, _that.reports, _that.error);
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
    TResult Function(
            Statuses status, List<ReportModel>? reports, Failure? error)
        $default,
  ) {
    final _that = this;
    switch (_that) {
      case _CreateReportState():
        return $default(_that.status, _that.reports, _that.error);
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
    TResult? Function(
            Statuses status, List<ReportModel>? reports, Failure? error)?
        $default,
  ) {
    final _that = this;
    switch (_that) {
      case _CreateReportState() when $default != null:
        return $default(_that.status, _that.reports, _that.error);
      case _:
        return null;
    }
  }
}

/// @nodoc

class _CreateReportState extends CreateReportState {
  const _CreateReportState(
      {this.status = Statuses.initial,
      final List<ReportModel>? reports,
      this.error})
      : _reports = reports,
        super._();

  @override
  @JsonKey()
  final Statuses status;
  final List<ReportModel>? _reports;
  @override
  List<ReportModel>? get reports {
    final value = _reports;
    if (value == null) return null;
    if (_reports is EqualUnmodifiableListView) return _reports;
    // ignore: implicit_dynamic_type
    return EqualUnmodifiableListView(value);
  }

  @override
  final Failure? error;

  /// Create a copy of CreateReportState
  /// with the given fields replaced by the non-null parameter values.
  @override
  @JsonKey(includeFromJson: false, includeToJson: false)
  @pragma('vm:prefer-inline')
  _$CreateReportStateCopyWith<_CreateReportState> get copyWith =>
      __$CreateReportStateCopyWithImpl<_CreateReportState>(this, _$identity);

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _CreateReportState &&
            (identical(other.status, status) || other.status == status) &&
            const DeepCollectionEquality().equals(other._reports, _reports) &&
            (identical(other.error, error) || other.error == error));
  }

  @override
  int get hashCode => Object.hash(runtimeType, status,
      const DeepCollectionEquality().hash(_reports), error);

  @override
  String toString() {
    return 'CreateReportState(status: $status, reports: $reports, error: $error)';
  }
}

/// @nodoc
abstract mixin class _$CreateReportStateCopyWith<$Res>
    implements $CreateReportStateCopyWith<$Res> {
  factory _$CreateReportStateCopyWith(
          _CreateReportState value, $Res Function(_CreateReportState) _then) =
      __$CreateReportStateCopyWithImpl;
  @override
  @useResult
  $Res call({Statuses status, List<ReportModel>? reports, Failure? error});
}

/// @nodoc
class __$CreateReportStateCopyWithImpl<$Res>
    implements _$CreateReportStateCopyWith<$Res> {
  __$CreateReportStateCopyWithImpl(this._self, this._then);

  final _CreateReportState _self;
  final $Res Function(_CreateReportState) _then;

  /// Create a copy of CreateReportState
  /// with the given fields replaced by the non-null parameter values.
  @override
  @pragma('vm:prefer-inline')
  $Res call({
    Object? status = null,
    Object? reports = freezed,
    Object? error = freezed,
  }) {
    return _then(_CreateReportState(
      status: null == status
          ? _self.status
          : status // ignore: cast_nullable_to_non_nullable
              as Statuses,
      reports: freezed == reports
          ? _self._reports
          : reports // ignore: cast_nullable_to_non_nullable
              as List<ReportModel>?,
      error: freezed == error
          ? _self.error
          : error // ignore: cast_nullable_to_non_nullable
              as Failure?,
    ));
  }
}

// dart format on
