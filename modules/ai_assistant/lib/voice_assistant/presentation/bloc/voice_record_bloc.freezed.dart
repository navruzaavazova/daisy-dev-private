// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'voice_record_bloc.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// dart format off
T _$identity<T>(T value) => value;

/// @nodoc
mixin _$VoiceRecordState {
  VoiceStatus get status;
  Duration? get duration;
  String? get filePath;
  List<double>? get waveData;

  /// Create a copy of VoiceRecordState
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  @pragma('vm:prefer-inline')
  $VoiceRecordStateCopyWith<VoiceRecordState> get copyWith =>
      _$VoiceRecordStateCopyWithImpl<VoiceRecordState>(
          this as VoiceRecordState, _$identity);

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is VoiceRecordState &&
            (identical(other.status, status) || other.status == status) &&
            (identical(other.duration, duration) ||
                other.duration == duration) &&
            (identical(other.filePath, filePath) ||
                other.filePath == filePath) &&
            const DeepCollectionEquality().equals(other.waveData, waveData));
  }

  @override
  int get hashCode => Object.hash(runtimeType, status, duration, filePath,
      const DeepCollectionEquality().hash(waveData));

  @override
  String toString() {
    return 'VoiceRecordState(status: $status, duration: $duration, filePath: $filePath, waveData: $waveData)';
  }
}

/// @nodoc
abstract mixin class $VoiceRecordStateCopyWith<$Res> {
  factory $VoiceRecordStateCopyWith(
          VoiceRecordState value, $Res Function(VoiceRecordState) _then) =
      _$VoiceRecordStateCopyWithImpl;
  @useResult
  $Res call(
      {VoiceStatus status,
      Duration? duration,
      String? filePath,
      List<double>? waveData});
}

/// @nodoc
class _$VoiceRecordStateCopyWithImpl<$Res>
    implements $VoiceRecordStateCopyWith<$Res> {
  _$VoiceRecordStateCopyWithImpl(this._self, this._then);

  final VoiceRecordState _self;
  final $Res Function(VoiceRecordState) _then;

  /// Create a copy of VoiceRecordState
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? status = null,
    Object? duration = freezed,
    Object? filePath = freezed,
    Object? waveData = freezed,
  }) {
    return _then(_self.copyWith(
      status: null == status
          ? _self.status
          : status // ignore: cast_nullable_to_non_nullable
              as VoiceStatus,
      duration: freezed == duration
          ? _self.duration
          : duration // ignore: cast_nullable_to_non_nullable
              as Duration?,
      filePath: freezed == filePath
          ? _self.filePath
          : filePath // ignore: cast_nullable_to_non_nullable
              as String?,
      waveData: freezed == waveData
          ? _self.waveData
          : waveData // ignore: cast_nullable_to_non_nullable
              as List<double>?,
    ));
  }
}

/// Adds pattern-matching-related methods to [VoiceRecordState].
extension VoiceRecordStatePatterns on VoiceRecordState {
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
    TResult Function(_VoiceRecordState value)? $default, {
    required TResult orElse(),
  }) {
    final _that = this;
    switch (_that) {
      case _VoiceRecordState() when $default != null:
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
    TResult Function(_VoiceRecordState value) $default,
  ) {
    final _that = this;
    switch (_that) {
      case _VoiceRecordState():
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
    TResult? Function(_VoiceRecordState value)? $default,
  ) {
    final _that = this;
    switch (_that) {
      case _VoiceRecordState() when $default != null:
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
    TResult Function(VoiceStatus status, Duration? duration, String? filePath,
            List<double>? waveData)?
        $default, {
    required TResult orElse(),
  }) {
    final _that = this;
    switch (_that) {
      case _VoiceRecordState() when $default != null:
        return $default(
            _that.status, _that.duration, _that.filePath, _that.waveData);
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
    TResult Function(VoiceStatus status, Duration? duration, String? filePath,
            List<double>? waveData)
        $default,
  ) {
    final _that = this;
    switch (_that) {
      case _VoiceRecordState():
        return $default(
            _that.status, _that.duration, _that.filePath, _that.waveData);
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
    TResult? Function(VoiceStatus status, Duration? duration, String? filePath,
            List<double>? waveData)?
        $default,
  ) {
    final _that = this;
    switch (_that) {
      case _VoiceRecordState() when $default != null:
        return $default(
            _that.status, _that.duration, _that.filePath, _that.waveData);
      case _:
        return null;
    }
  }
}

/// @nodoc

class _VoiceRecordState extends VoiceRecordState {
  const _VoiceRecordState(
      {this.status = VoiceStatus.idle,
      this.duration,
      this.filePath,
      final List<double>? waveData})
      : _waveData = waveData,
        super._();

  @override
  @JsonKey()
  final VoiceStatus status;
  @override
  final Duration? duration;
  @override
  final String? filePath;
  final List<double>? _waveData;
  @override
  List<double>? get waveData {
    final value = _waveData;
    if (value == null) return null;
    if (_waveData is EqualUnmodifiableListView) return _waveData;
    // ignore: implicit_dynamic_type
    return EqualUnmodifiableListView(value);
  }

  /// Create a copy of VoiceRecordState
  /// with the given fields replaced by the non-null parameter values.
  @override
  @JsonKey(includeFromJson: false, includeToJson: false)
  @pragma('vm:prefer-inline')
  _$VoiceRecordStateCopyWith<_VoiceRecordState> get copyWith =>
      __$VoiceRecordStateCopyWithImpl<_VoiceRecordState>(this, _$identity);

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _VoiceRecordState &&
            (identical(other.status, status) || other.status == status) &&
            (identical(other.duration, duration) ||
                other.duration == duration) &&
            (identical(other.filePath, filePath) ||
                other.filePath == filePath) &&
            const DeepCollectionEquality().equals(other._waveData, _waveData));
  }

  @override
  int get hashCode => Object.hash(runtimeType, status, duration, filePath,
      const DeepCollectionEquality().hash(_waveData));

  @override
  String toString() {
    return 'VoiceRecordState(status: $status, duration: $duration, filePath: $filePath, waveData: $waveData)';
  }
}

/// @nodoc
abstract mixin class _$VoiceRecordStateCopyWith<$Res>
    implements $VoiceRecordStateCopyWith<$Res> {
  factory _$VoiceRecordStateCopyWith(
          _VoiceRecordState value, $Res Function(_VoiceRecordState) _then) =
      __$VoiceRecordStateCopyWithImpl;
  @override
  @useResult
  $Res call(
      {VoiceStatus status,
      Duration? duration,
      String? filePath,
      List<double>? waveData});
}

/// @nodoc
class __$VoiceRecordStateCopyWithImpl<$Res>
    implements _$VoiceRecordStateCopyWith<$Res> {
  __$VoiceRecordStateCopyWithImpl(this._self, this._then);

  final _VoiceRecordState _self;
  final $Res Function(_VoiceRecordState) _then;

  /// Create a copy of VoiceRecordState
  /// with the given fields replaced by the non-null parameter values.
  @override
  @pragma('vm:prefer-inline')
  $Res call({
    Object? status = null,
    Object? duration = freezed,
    Object? filePath = freezed,
    Object? waveData = freezed,
  }) {
    return _then(_VoiceRecordState(
      status: null == status
          ? _self.status
          : status // ignore: cast_nullable_to_non_nullable
              as VoiceStatus,
      duration: freezed == duration
          ? _self.duration
          : duration // ignore: cast_nullable_to_non_nullable
              as Duration?,
      filePath: freezed == filePath
          ? _self.filePath
          : filePath // ignore: cast_nullable_to_non_nullable
              as String?,
      waveData: freezed == waveData
          ? _self._waveData
          : waveData // ignore: cast_nullable_to_non_nullable
              as List<double>?,
    ));
  }
}

// dart format on
