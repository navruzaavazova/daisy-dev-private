// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'bluetooth_connection_bloc.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// dart format off
T _$identity<T>(T value) => value;

/// @nodoc
mixin _$BluetoothScanState {
  ScanPhase get phase;
  List<ScannedDevice> get devices;
  Map<String, BleConnectionStatus> get connectionStatuses;
  String? get connectionError;

  /// Create a copy of BluetoothScanState
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  @pragma('vm:prefer-inline')
  $BluetoothScanStateCopyWith<BluetoothScanState> get copyWith =>
      _$BluetoothScanStateCopyWithImpl<BluetoothScanState>(
          this as BluetoothScanState, _$identity);

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is BluetoothScanState &&
            (identical(other.phase, phase) || other.phase == phase) &&
            const DeepCollectionEquality().equals(other.devices, devices) &&
            const DeepCollectionEquality()
                .equals(other.connectionStatuses, connectionStatuses) &&
            (identical(other.connectionError, connectionError) ||
                other.connectionError == connectionError));
  }

  @override
  int get hashCode => Object.hash(
      runtimeType,
      phase,
      const DeepCollectionEquality().hash(devices),
      const DeepCollectionEquality().hash(connectionStatuses),
      connectionError);

  @override
  String toString() {
    return 'BluetoothScanState(phase: $phase, devices: $devices, connectionStatuses: $connectionStatuses, connectionError: $connectionError)';
  }
}

/// @nodoc
abstract mixin class $BluetoothScanStateCopyWith<$Res> {
  factory $BluetoothScanStateCopyWith(
          BluetoothScanState value, $Res Function(BluetoothScanState) _then) =
      _$BluetoothScanStateCopyWithImpl;
  @useResult
  $Res call(
      {ScanPhase phase,
      List<ScannedDevice> devices,
      Map<String, BleConnectionStatus> connectionStatuses,
      String? connectionError});
}

/// @nodoc
class _$BluetoothScanStateCopyWithImpl<$Res>
    implements $BluetoothScanStateCopyWith<$Res> {
  _$BluetoothScanStateCopyWithImpl(this._self, this._then);

  final BluetoothScanState _self;
  final $Res Function(BluetoothScanState) _then;

  /// Create a copy of BluetoothScanState
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? phase = null,
    Object? devices = null,
    Object? connectionStatuses = null,
    Object? connectionError = freezed,
  }) {
    return _then(_self.copyWith(
      phase: null == phase
          ? _self.phase
          : phase // ignore: cast_nullable_to_non_nullable
              as ScanPhase,
      devices: null == devices
          ? _self.devices
          : devices // ignore: cast_nullable_to_non_nullable
              as List<ScannedDevice>,
      connectionStatuses: null == connectionStatuses
          ? _self.connectionStatuses
          : connectionStatuses // ignore: cast_nullable_to_non_nullable
              as Map<String, BleConnectionStatus>,
      connectionError: freezed == connectionError
          ? _self.connectionError
          : connectionError // ignore: cast_nullable_to_non_nullable
              as String?,
    ));
  }
}

/// Adds pattern-matching-related methods to [BluetoothScanState].
extension BluetoothScanStatePatterns on BluetoothScanState {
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
    TResult Function(_BluetoothScanState value)? $default, {
    required TResult orElse(),
  }) {
    final _that = this;
    switch (_that) {
      case _BluetoothScanState() when $default != null:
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
    TResult Function(_BluetoothScanState value) $default,
  ) {
    final _that = this;
    switch (_that) {
      case _BluetoothScanState():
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
    TResult? Function(_BluetoothScanState value)? $default,
  ) {
    final _that = this;
    switch (_that) {
      case _BluetoothScanState() when $default != null:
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
            ScanPhase phase,
            List<ScannedDevice> devices,
            Map<String, BleConnectionStatus> connectionStatuses,
            String? connectionError)?
        $default, {
    required TResult orElse(),
  }) {
    final _that = this;
    switch (_that) {
      case _BluetoothScanState() when $default != null:
        return $default(_that.phase, _that.devices, _that.connectionStatuses,
            _that.connectionError);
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
            ScanPhase phase,
            List<ScannedDevice> devices,
            Map<String, BleConnectionStatus> connectionStatuses,
            String? connectionError)
        $default,
  ) {
    final _that = this;
    switch (_that) {
      case _BluetoothScanState():
        return $default(_that.phase, _that.devices, _that.connectionStatuses,
            _that.connectionError);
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
            ScanPhase phase,
            List<ScannedDevice> devices,
            Map<String, BleConnectionStatus> connectionStatuses,
            String? connectionError)?
        $default,
  ) {
    final _that = this;
    switch (_that) {
      case _BluetoothScanState() when $default != null:
        return $default(_that.phase, _that.devices, _that.connectionStatuses,
            _that.connectionError);
      case _:
        return null;
    }
  }
}

/// @nodoc

class _BluetoothScanState extends BluetoothScanState {
  const _BluetoothScanState(
      {this.phase = ScanPhase.checking,
      final List<ScannedDevice> devices = const [],
      final Map<String, BleConnectionStatus> connectionStatuses = const {},
      this.connectionError})
      : _devices = devices,
        _connectionStatuses = connectionStatuses,
        super._();

  @override
  @JsonKey()
  final ScanPhase phase;
  final List<ScannedDevice> _devices;
  @override
  @JsonKey()
  List<ScannedDevice> get devices {
    if (_devices is EqualUnmodifiableListView) return _devices;
    // ignore: implicit_dynamic_type
    return EqualUnmodifiableListView(_devices);
  }

  final Map<String, BleConnectionStatus> _connectionStatuses;
  @override
  @JsonKey()
  Map<String, BleConnectionStatus> get connectionStatuses {
    if (_connectionStatuses is EqualUnmodifiableMapView)
      return _connectionStatuses;
    // ignore: implicit_dynamic_type
    return EqualUnmodifiableMapView(_connectionStatuses);
  }

  @override
  final String? connectionError;

  /// Create a copy of BluetoothScanState
  /// with the given fields replaced by the non-null parameter values.
  @override
  @JsonKey(includeFromJson: false, includeToJson: false)
  @pragma('vm:prefer-inline')
  _$BluetoothScanStateCopyWith<_BluetoothScanState> get copyWith =>
      __$BluetoothScanStateCopyWithImpl<_BluetoothScanState>(this, _$identity);

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _BluetoothScanState &&
            (identical(other.phase, phase) || other.phase == phase) &&
            const DeepCollectionEquality().equals(other._devices, _devices) &&
            const DeepCollectionEquality()
                .equals(other._connectionStatuses, _connectionStatuses) &&
            (identical(other.connectionError, connectionError) ||
                other.connectionError == connectionError));
  }

  @override
  int get hashCode => Object.hash(
      runtimeType,
      phase,
      const DeepCollectionEquality().hash(_devices),
      const DeepCollectionEquality().hash(_connectionStatuses),
      connectionError);

  @override
  String toString() {
    return 'BluetoothScanState(phase: $phase, devices: $devices, connectionStatuses: $connectionStatuses, connectionError: $connectionError)';
  }
}

/// @nodoc
abstract mixin class _$BluetoothScanStateCopyWith<$Res>
    implements $BluetoothScanStateCopyWith<$Res> {
  factory _$BluetoothScanStateCopyWith(
          _BluetoothScanState value, $Res Function(_BluetoothScanState) _then) =
      __$BluetoothScanStateCopyWithImpl;
  @override
  @useResult
  $Res call(
      {ScanPhase phase,
      List<ScannedDevice> devices,
      Map<String, BleConnectionStatus> connectionStatuses,
      String? connectionError});
}

/// @nodoc
class __$BluetoothScanStateCopyWithImpl<$Res>
    implements _$BluetoothScanStateCopyWith<$Res> {
  __$BluetoothScanStateCopyWithImpl(this._self, this._then);

  final _BluetoothScanState _self;
  final $Res Function(_BluetoothScanState) _then;

  /// Create a copy of BluetoothScanState
  /// with the given fields replaced by the non-null parameter values.
  @override
  @pragma('vm:prefer-inline')
  $Res call({
    Object? phase = null,
    Object? devices = null,
    Object? connectionStatuses = null,
    Object? connectionError = freezed,
  }) {
    return _then(_BluetoothScanState(
      phase: null == phase
          ? _self.phase
          : phase // ignore: cast_nullable_to_non_nullable
              as ScanPhase,
      devices: null == devices
          ? _self._devices
          : devices // ignore: cast_nullable_to_non_nullable
              as List<ScannedDevice>,
      connectionStatuses: null == connectionStatuses
          ? _self._connectionStatuses
          : connectionStatuses // ignore: cast_nullable_to_non_nullable
              as Map<String, BleConnectionStatus>,
      connectionError: freezed == connectionError
          ? _self.connectionError
          : connectionError // ignore: cast_nullable_to_non_nullable
              as String?,
    ));
  }
}

// dart format on
