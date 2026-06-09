// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'get_health_providers_bloc.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// dart format off
T _$identity<T>(T value) => value;

/// @nodoc
mixin _$GetHealthProvidersState {
  Statuses get status;
  Statuses get patchStatus;
  List<HealthProviderModel>? get providers;
  String? get patchedProvider;
  Failure? get error;

  /// Create a copy of GetHealthProvidersState
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  @pragma('vm:prefer-inline')
  $GetHealthProvidersStateCopyWith<GetHealthProvidersState> get copyWith =>
      _$GetHealthProvidersStateCopyWithImpl<GetHealthProvidersState>(
          this as GetHealthProvidersState, _$identity);

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is GetHealthProvidersState &&
            (identical(other.status, status) || other.status == status) &&
            (identical(other.patchStatus, patchStatus) ||
                other.patchStatus == patchStatus) &&
            const DeepCollectionEquality().equals(other.providers, providers) &&
            (identical(other.patchedProvider, patchedProvider) ||
                other.patchedProvider == patchedProvider) &&
            (identical(other.error, error) || other.error == error));
  }

  @override
  int get hashCode => Object.hash(runtimeType, status, patchStatus,
      const DeepCollectionEquality().hash(providers), patchedProvider, error);

  @override
  String toString() {
    return 'GetHealthProvidersState(status: $status, patchStatus: $patchStatus, providers: $providers, patchedProvider: $patchedProvider, error: $error)';
  }
}

/// @nodoc
abstract mixin class $GetHealthProvidersStateCopyWith<$Res> {
  factory $GetHealthProvidersStateCopyWith(GetHealthProvidersState value,
          $Res Function(GetHealthProvidersState) _then) =
      _$GetHealthProvidersStateCopyWithImpl;
  @useResult
  $Res call(
      {Statuses status,
      Statuses patchStatus,
      List<HealthProviderModel>? providers,
      String? patchedProvider,
      Failure? error});
}

/// @nodoc
class _$GetHealthProvidersStateCopyWithImpl<$Res>
    implements $GetHealthProvidersStateCopyWith<$Res> {
  _$GetHealthProvidersStateCopyWithImpl(this._self, this._then);

  final GetHealthProvidersState _self;
  final $Res Function(GetHealthProvidersState) _then;

  /// Create a copy of GetHealthProvidersState
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? status = null,
    Object? patchStatus = null,
    Object? providers = freezed,
    Object? patchedProvider = freezed,
    Object? error = freezed,
  }) {
    return _then(_self.copyWith(
      status: null == status
          ? _self.status
          : status // ignore: cast_nullable_to_non_nullable
              as Statuses,
      patchStatus: null == patchStatus
          ? _self.patchStatus
          : patchStatus // ignore: cast_nullable_to_non_nullable
              as Statuses,
      providers: freezed == providers
          ? _self.providers
          : providers // ignore: cast_nullable_to_non_nullable
              as List<HealthProviderModel>?,
      patchedProvider: freezed == patchedProvider
          ? _self.patchedProvider
          : patchedProvider // ignore: cast_nullable_to_non_nullable
              as String?,
      error: freezed == error
          ? _self.error
          : error // ignore: cast_nullable_to_non_nullable
              as Failure?,
    ));
  }
}

/// Adds pattern-matching-related methods to [GetHealthProvidersState].
extension GetHealthProvidersStatePatterns on GetHealthProvidersState {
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
    TResult Function(_GetHealthProvidersState value)? $default, {
    required TResult orElse(),
  }) {
    final _that = this;
    switch (_that) {
      case _GetHealthProvidersState() when $default != null:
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
    TResult Function(_GetHealthProvidersState value) $default,
  ) {
    final _that = this;
    switch (_that) {
      case _GetHealthProvidersState():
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
    TResult? Function(_GetHealthProvidersState value)? $default,
  ) {
    final _that = this;
    switch (_that) {
      case _GetHealthProvidersState() when $default != null:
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
            Statuses status,
            Statuses patchStatus,
            List<HealthProviderModel>? providers,
            String? patchedProvider,
            Failure? error)?
        $default, {
    required TResult orElse(),
  }) {
    final _that = this;
    switch (_that) {
      case _GetHealthProvidersState() when $default != null:
        return $default(_that.status, _that.patchStatus, _that.providers,
            _that.patchedProvider, _that.error);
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
            Statuses status,
            Statuses patchStatus,
            List<HealthProviderModel>? providers,
            String? patchedProvider,
            Failure? error)
        $default,
  ) {
    final _that = this;
    switch (_that) {
      case _GetHealthProvidersState():
        return $default(_that.status, _that.patchStatus, _that.providers,
            _that.patchedProvider, _that.error);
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
            Statuses status,
            Statuses patchStatus,
            List<HealthProviderModel>? providers,
            String? patchedProvider,
            Failure? error)?
        $default,
  ) {
    final _that = this;
    switch (_that) {
      case _GetHealthProvidersState() when $default != null:
        return $default(_that.status, _that.patchStatus, _that.providers,
            _that.patchedProvider, _that.error);
      case _:
        return null;
    }
  }
}

/// @nodoc

class _GetHealthProvidersState extends GetHealthProvidersState {
  const _GetHealthProvidersState(
      {this.status = Statuses.initial,
      this.patchStatus = Statuses.initial,
      final List<HealthProviderModel>? providers,
      this.patchedProvider,
      this.error})
      : _providers = providers,
        super._();

  @override
  @JsonKey()
  final Statuses status;
  @override
  @JsonKey()
  final Statuses patchStatus;
  final List<HealthProviderModel>? _providers;
  @override
  List<HealthProviderModel>? get providers {
    final value = _providers;
    if (value == null) return null;
    if (_providers is EqualUnmodifiableListView) return _providers;
    // ignore: implicit_dynamic_type
    return EqualUnmodifiableListView(value);
  }

  @override
  final String? patchedProvider;
  @override
  final Failure? error;

  /// Create a copy of GetHealthProvidersState
  /// with the given fields replaced by the non-null parameter values.
  @override
  @JsonKey(includeFromJson: false, includeToJson: false)
  @pragma('vm:prefer-inline')
  _$GetHealthProvidersStateCopyWith<_GetHealthProvidersState> get copyWith =>
      __$GetHealthProvidersStateCopyWithImpl<_GetHealthProvidersState>(
          this, _$identity);

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _GetHealthProvidersState &&
            (identical(other.status, status) || other.status == status) &&
            (identical(other.patchStatus, patchStatus) ||
                other.patchStatus == patchStatus) &&
            const DeepCollectionEquality()
                .equals(other._providers, _providers) &&
            (identical(other.patchedProvider, patchedProvider) ||
                other.patchedProvider == patchedProvider) &&
            (identical(other.error, error) || other.error == error));
  }

  @override
  int get hashCode => Object.hash(runtimeType, status, patchStatus,
      const DeepCollectionEquality().hash(_providers), patchedProvider, error);

  @override
  String toString() {
    return 'GetHealthProvidersState(status: $status, patchStatus: $patchStatus, providers: $providers, patchedProvider: $patchedProvider, error: $error)';
  }
}

/// @nodoc
abstract mixin class _$GetHealthProvidersStateCopyWith<$Res>
    implements $GetHealthProvidersStateCopyWith<$Res> {
  factory _$GetHealthProvidersStateCopyWith(_GetHealthProvidersState value,
          $Res Function(_GetHealthProvidersState) _then) =
      __$GetHealthProvidersStateCopyWithImpl;
  @override
  @useResult
  $Res call(
      {Statuses status,
      Statuses patchStatus,
      List<HealthProviderModel>? providers,
      String? patchedProvider,
      Failure? error});
}

/// @nodoc
class __$GetHealthProvidersStateCopyWithImpl<$Res>
    implements _$GetHealthProvidersStateCopyWith<$Res> {
  __$GetHealthProvidersStateCopyWithImpl(this._self, this._then);

  final _GetHealthProvidersState _self;
  final $Res Function(_GetHealthProvidersState) _then;

  /// Create a copy of GetHealthProvidersState
  /// with the given fields replaced by the non-null parameter values.
  @override
  @pragma('vm:prefer-inline')
  $Res call({
    Object? status = null,
    Object? patchStatus = null,
    Object? providers = freezed,
    Object? patchedProvider = freezed,
    Object? error = freezed,
  }) {
    return _then(_GetHealthProvidersState(
      status: null == status
          ? _self.status
          : status // ignore: cast_nullable_to_non_nullable
              as Statuses,
      patchStatus: null == patchStatus
          ? _self.patchStatus
          : patchStatus // ignore: cast_nullable_to_non_nullable
              as Statuses,
      providers: freezed == providers
          ? _self._providers
          : providers // ignore: cast_nullable_to_non_nullable
              as List<HealthProviderModel>?,
      patchedProvider: freezed == patchedProvider
          ? _self.patchedProvider
          : patchedProvider // ignore: cast_nullable_to_non_nullable
              as String?,
      error: freezed == error
          ? _self.error
          : error // ignore: cast_nullable_to_non_nullable
              as Failure?,
    ));
  }
}

// dart format on
