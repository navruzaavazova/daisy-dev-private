// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'calendar_bloc.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// dart format off
T _$identity<T>(T value) => value;

/// @nodoc
mixin _$CalendarState {
  DateTime? get currentMonth;
  List<DateTime>? get dates;
  DateTime? get selectedDate;
  bool get isYearPickerVisible;
  Failure? get error;

  /// Create a copy of CalendarState
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  @pragma('vm:prefer-inline')
  $CalendarStateCopyWith<CalendarState> get copyWith =>
      _$CalendarStateCopyWithImpl<CalendarState>(
          this as CalendarState, _$identity);

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is CalendarState &&
            (identical(other.currentMonth, currentMonth) ||
                other.currentMonth == currentMonth) &&
            const DeepCollectionEquality().equals(other.dates, dates) &&
            (identical(other.selectedDate, selectedDate) ||
                other.selectedDate == selectedDate) &&
            (identical(other.isYearPickerVisible, isYearPickerVisible) ||
                other.isYearPickerVisible == isYearPickerVisible) &&
            (identical(other.error, error) || other.error == error));
  }

  @override
  int get hashCode => Object.hash(
      runtimeType,
      currentMonth,
      const DeepCollectionEquality().hash(dates),
      selectedDate,
      isYearPickerVisible,
      error);

  @override
  String toString() {
    return 'CalendarState(currentMonth: $currentMonth, dates: $dates, selectedDate: $selectedDate, isYearPickerVisible: $isYearPickerVisible, error: $error)';
  }
}

/// @nodoc
abstract mixin class $CalendarStateCopyWith<$Res> {
  factory $CalendarStateCopyWith(
          CalendarState value, $Res Function(CalendarState) _then) =
      _$CalendarStateCopyWithImpl;
  @useResult
  $Res call(
      {DateTime? currentMonth,
      List<DateTime>? dates,
      DateTime? selectedDate,
      bool isYearPickerVisible,
      Failure? error});
}

/// @nodoc
class _$CalendarStateCopyWithImpl<$Res>
    implements $CalendarStateCopyWith<$Res> {
  _$CalendarStateCopyWithImpl(this._self, this._then);

  final CalendarState _self;
  final $Res Function(CalendarState) _then;

  /// Create a copy of CalendarState
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? currentMonth = freezed,
    Object? dates = freezed,
    Object? selectedDate = freezed,
    Object? isYearPickerVisible = null,
    Object? error = freezed,
  }) {
    return _then(_self.copyWith(
      currentMonth: freezed == currentMonth
          ? _self.currentMonth
          : currentMonth // ignore: cast_nullable_to_non_nullable
              as DateTime?,
      dates: freezed == dates
          ? _self.dates
          : dates // ignore: cast_nullable_to_non_nullable
              as List<DateTime>?,
      selectedDate: freezed == selectedDate
          ? _self.selectedDate
          : selectedDate // ignore: cast_nullable_to_non_nullable
              as DateTime?,
      isYearPickerVisible: null == isYearPickerVisible
          ? _self.isYearPickerVisible
          : isYearPickerVisible // ignore: cast_nullable_to_non_nullable
              as bool,
      error: freezed == error
          ? _self.error
          : error // ignore: cast_nullable_to_non_nullable
              as Failure?,
    ));
  }
}

/// Adds pattern-matching-related methods to [CalendarState].
extension CalendarStatePatterns on CalendarState {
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
    TResult Function(_CalendarState value)? $default, {
    required TResult orElse(),
  }) {
    final _that = this;
    switch (_that) {
      case _CalendarState() when $default != null:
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
    TResult Function(_CalendarState value) $default,
  ) {
    final _that = this;
    switch (_that) {
      case _CalendarState():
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
    TResult? Function(_CalendarState value)? $default,
  ) {
    final _that = this;
    switch (_that) {
      case _CalendarState() when $default != null:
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
    TResult Function(DateTime? currentMonth, List<DateTime>? dates,
            DateTime? selectedDate, bool isYearPickerVisible, Failure? error)?
        $default, {
    required TResult orElse(),
  }) {
    final _that = this;
    switch (_that) {
      case _CalendarState() when $default != null:
        return $default(_that.currentMonth, _that.dates, _that.selectedDate,
            _that.isYearPickerVisible, _that.error);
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
    TResult Function(DateTime? currentMonth, List<DateTime>? dates,
            DateTime? selectedDate, bool isYearPickerVisible, Failure? error)
        $default,
  ) {
    final _that = this;
    switch (_that) {
      case _CalendarState():
        return $default(_that.currentMonth, _that.dates, _that.selectedDate,
            _that.isYearPickerVisible, _that.error);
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
    TResult? Function(DateTime? currentMonth, List<DateTime>? dates,
            DateTime? selectedDate, bool isYearPickerVisible, Failure? error)?
        $default,
  ) {
    final _that = this;
    switch (_that) {
      case _CalendarState() when $default != null:
        return $default(_that.currentMonth, _that.dates, _that.selectedDate,
            _that.isYearPickerVisible, _that.error);
      case _:
        return null;
    }
  }
}

/// @nodoc

class _CalendarState extends CalendarState {
  const _CalendarState(
      {this.currentMonth,
      final List<DateTime>? dates,
      this.selectedDate,
      this.isYearPickerVisible = false,
      this.error})
      : _dates = dates,
        super._();

  @override
  final DateTime? currentMonth;
  final List<DateTime>? _dates;
  @override
  List<DateTime>? get dates {
    final value = _dates;
    if (value == null) return null;
    if (_dates is EqualUnmodifiableListView) return _dates;
    // ignore: implicit_dynamic_type
    return EqualUnmodifiableListView(value);
  }

  @override
  final DateTime? selectedDate;
  @override
  @JsonKey()
  final bool isYearPickerVisible;
  @override
  final Failure? error;

  /// Create a copy of CalendarState
  /// with the given fields replaced by the non-null parameter values.
  @override
  @JsonKey(includeFromJson: false, includeToJson: false)
  @pragma('vm:prefer-inline')
  _$CalendarStateCopyWith<_CalendarState> get copyWith =>
      __$CalendarStateCopyWithImpl<_CalendarState>(this, _$identity);

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _CalendarState &&
            (identical(other.currentMonth, currentMonth) ||
                other.currentMonth == currentMonth) &&
            const DeepCollectionEquality().equals(other._dates, _dates) &&
            (identical(other.selectedDate, selectedDate) ||
                other.selectedDate == selectedDate) &&
            (identical(other.isYearPickerVisible, isYearPickerVisible) ||
                other.isYearPickerVisible == isYearPickerVisible) &&
            (identical(other.error, error) || other.error == error));
  }

  @override
  int get hashCode => Object.hash(
      runtimeType,
      currentMonth,
      const DeepCollectionEquality().hash(_dates),
      selectedDate,
      isYearPickerVisible,
      error);

  @override
  String toString() {
    return 'CalendarState(currentMonth: $currentMonth, dates: $dates, selectedDate: $selectedDate, isYearPickerVisible: $isYearPickerVisible, error: $error)';
  }
}

/// @nodoc
abstract mixin class _$CalendarStateCopyWith<$Res>
    implements $CalendarStateCopyWith<$Res> {
  factory _$CalendarStateCopyWith(
          _CalendarState value, $Res Function(_CalendarState) _then) =
      __$CalendarStateCopyWithImpl;
  @override
  @useResult
  $Res call(
      {DateTime? currentMonth,
      List<DateTime>? dates,
      DateTime? selectedDate,
      bool isYearPickerVisible,
      Failure? error});
}

/// @nodoc
class __$CalendarStateCopyWithImpl<$Res>
    implements _$CalendarStateCopyWith<$Res> {
  __$CalendarStateCopyWithImpl(this._self, this._then);

  final _CalendarState _self;
  final $Res Function(_CalendarState) _then;

  /// Create a copy of CalendarState
  /// with the given fields replaced by the non-null parameter values.
  @override
  @pragma('vm:prefer-inline')
  $Res call({
    Object? currentMonth = freezed,
    Object? dates = freezed,
    Object? selectedDate = freezed,
    Object? isYearPickerVisible = null,
    Object? error = freezed,
  }) {
    return _then(_CalendarState(
      currentMonth: freezed == currentMonth
          ? _self.currentMonth
          : currentMonth // ignore: cast_nullable_to_non_nullable
              as DateTime?,
      dates: freezed == dates
          ? _self._dates
          : dates // ignore: cast_nullable_to_non_nullable
              as List<DateTime>?,
      selectedDate: freezed == selectedDate
          ? _self.selectedDate
          : selectedDate // ignore: cast_nullable_to_non_nullable
              as DateTime?,
      isYearPickerVisible: null == isYearPickerVisible
          ? _self.isYearPickerVisible
          : isYearPickerVisible // ignore: cast_nullable_to_non_nullable
              as bool,
      error: freezed == error
          ? _self.error
          : error // ignore: cast_nullable_to_non_nullable
              as Failure?,
    ));
  }
}

// dart format on
