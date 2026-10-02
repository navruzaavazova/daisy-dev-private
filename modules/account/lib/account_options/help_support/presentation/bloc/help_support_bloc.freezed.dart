// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'help_support_bloc.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// dart format off
T _$identity<T>(T value) => value;

/// @nodoc
mixin _$HelpSupportState {
  List<FaqItemModel> get faq;
  Statuses get loadFaqStatus;
  Statuses get sendRequestStatus;
  String? get contactEmail;
  Failure? get error;
  String? get errorMessage;

  /// Create a copy of HelpSupportState
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  @pragma('vm:prefer-inline')
  $HelpSupportStateCopyWith<HelpSupportState> get copyWith =>
      _$HelpSupportStateCopyWithImpl<HelpSupportState>(
          this as HelpSupportState, _$identity);

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is HelpSupportState &&
            const DeepCollectionEquality().equals(other.faq, faq) &&
            (identical(other.loadFaqStatus, loadFaqStatus) ||
                other.loadFaqStatus == loadFaqStatus) &&
            (identical(other.sendRequestStatus, sendRequestStatus) ||
                other.sendRequestStatus == sendRequestStatus) &&
            (identical(other.contactEmail, contactEmail) ||
                other.contactEmail == contactEmail) &&
            (identical(other.error, error) || other.error == error) &&
            (identical(other.errorMessage, errorMessage) ||
                other.errorMessage == errorMessage));
  }

  @override
  int get hashCode => Object.hash(
      runtimeType,
      const DeepCollectionEquality().hash(faq),
      loadFaqStatus,
      sendRequestStatus,
      contactEmail,
      error,
      errorMessage);

  @override
  String toString() {
    return 'HelpSupportState(faq: $faq, loadFaqStatus: $loadFaqStatus, sendRequestStatus: $sendRequestStatus, contactEmail: $contactEmail, error: $error, errorMessage: $errorMessage)';
  }
}

/// @nodoc
abstract mixin class $HelpSupportStateCopyWith<$Res> {
  factory $HelpSupportStateCopyWith(
          HelpSupportState value, $Res Function(HelpSupportState) _then) =
      _$HelpSupportStateCopyWithImpl;
  @useResult
  $Res call(
      {List<FaqItemModel> faq,
      Statuses loadFaqStatus,
      Statuses sendRequestStatus,
      String? contactEmail,
      Failure? error,
      String? errorMessage});
}

/// @nodoc
class _$HelpSupportStateCopyWithImpl<$Res>
    implements $HelpSupportStateCopyWith<$Res> {
  _$HelpSupportStateCopyWithImpl(this._self, this._then);

  final HelpSupportState _self;
  final $Res Function(HelpSupportState) _then;

  /// Create a copy of HelpSupportState
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? faq = null,
    Object? loadFaqStatus = null,
    Object? sendRequestStatus = null,
    Object? contactEmail = freezed,
    Object? error = freezed,
    Object? errorMessage = freezed,
  }) {
    return _then(_self.copyWith(
      faq: null == faq
          ? _self.faq
          : faq // ignore: cast_nullable_to_non_nullable
              as List<FaqItemModel>,
      loadFaqStatus: null == loadFaqStatus
          ? _self.loadFaqStatus
          : loadFaqStatus // ignore: cast_nullable_to_non_nullable
              as Statuses,
      sendRequestStatus: null == sendRequestStatus
          ? _self.sendRequestStatus
          : sendRequestStatus // ignore: cast_nullable_to_non_nullable
              as Statuses,
      contactEmail: freezed == contactEmail
          ? _self.contactEmail
          : contactEmail // ignore: cast_nullable_to_non_nullable
              as String?,
      error: freezed == error
          ? _self.error
          : error // ignore: cast_nullable_to_non_nullable
              as Failure?,
      errorMessage: freezed == errorMessage
          ? _self.errorMessage
          : errorMessage // ignore: cast_nullable_to_non_nullable
              as String?,
    ));
  }
}

/// Adds pattern-matching-related methods to [HelpSupportState].
extension HelpSupportStatePatterns on HelpSupportState {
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
    TResult Function(_HelpSupportState value)? $default, {
    required TResult orElse(),
  }) {
    final _that = this;
    switch (_that) {
      case _HelpSupportState() when $default != null:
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
    TResult Function(_HelpSupportState value) $default,
  ) {
    final _that = this;
    switch (_that) {
      case _HelpSupportState():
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
    TResult? Function(_HelpSupportState value)? $default,
  ) {
    final _that = this;
    switch (_that) {
      case _HelpSupportState() when $default != null:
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
            List<FaqItemModel> faq,
            Statuses loadFaqStatus,
            Statuses sendRequestStatus,
            String? contactEmail,
            Failure? error,
            String? errorMessage)?
        $default, {
    required TResult orElse(),
  }) {
    final _that = this;
    switch (_that) {
      case _HelpSupportState() when $default != null:
        return $default(_that.faq, _that.loadFaqStatus, _that.sendRequestStatus,
            _that.contactEmail, _that.error, _that.errorMessage);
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
            List<FaqItemModel> faq,
            Statuses loadFaqStatus,
            Statuses sendRequestStatus,
            String? contactEmail,
            Failure? error,
            String? errorMessage)
        $default,
  ) {
    final _that = this;
    switch (_that) {
      case _HelpSupportState():
        return $default(_that.faq, _that.loadFaqStatus, _that.sendRequestStatus,
            _that.contactEmail, _that.error, _that.errorMessage);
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
            List<FaqItemModel> faq,
            Statuses loadFaqStatus,
            Statuses sendRequestStatus,
            String? contactEmail,
            Failure? error,
            String? errorMessage)?
        $default,
  ) {
    final _that = this;
    switch (_that) {
      case _HelpSupportState() when $default != null:
        return $default(_that.faq, _that.loadFaqStatus, _that.sendRequestStatus,
            _that.contactEmail, _that.error, _that.errorMessage);
      case _:
        return null;
    }
  }
}

/// @nodoc

class _HelpSupportState extends HelpSupportState {
  const _HelpSupportState(
      {final List<FaqItemModel> faq = const <FaqItemModel>[],
      this.loadFaqStatus = Statuses.initial,
      this.sendRequestStatus = Statuses.initial,
      this.contactEmail,
      this.error,
      this.errorMessage})
      : _faq = faq,
        super._();

  final List<FaqItemModel> _faq;
  @override
  @JsonKey()
  List<FaqItemModel> get faq {
    if (_faq is EqualUnmodifiableListView) return _faq;
    // ignore: implicit_dynamic_type
    return EqualUnmodifiableListView(_faq);
  }

  @override
  @JsonKey()
  final Statuses loadFaqStatus;
  @override
  @JsonKey()
  final Statuses sendRequestStatus;
  @override
  final String? contactEmail;
  @override
  final Failure? error;
  @override
  final String? errorMessage;

  /// Create a copy of HelpSupportState
  /// with the given fields replaced by the non-null parameter values.
  @override
  @JsonKey(includeFromJson: false, includeToJson: false)
  @pragma('vm:prefer-inline')
  _$HelpSupportStateCopyWith<_HelpSupportState> get copyWith =>
      __$HelpSupportStateCopyWithImpl<_HelpSupportState>(this, _$identity);

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _HelpSupportState &&
            const DeepCollectionEquality().equals(other._faq, _faq) &&
            (identical(other.loadFaqStatus, loadFaqStatus) ||
                other.loadFaqStatus == loadFaqStatus) &&
            (identical(other.sendRequestStatus, sendRequestStatus) ||
                other.sendRequestStatus == sendRequestStatus) &&
            (identical(other.contactEmail, contactEmail) ||
                other.contactEmail == contactEmail) &&
            (identical(other.error, error) || other.error == error) &&
            (identical(other.errorMessage, errorMessage) ||
                other.errorMessage == errorMessage));
  }

  @override
  int get hashCode => Object.hash(
      runtimeType,
      const DeepCollectionEquality().hash(_faq),
      loadFaqStatus,
      sendRequestStatus,
      contactEmail,
      error,
      errorMessage);

  @override
  String toString() {
    return 'HelpSupportState(faq: $faq, loadFaqStatus: $loadFaqStatus, sendRequestStatus: $sendRequestStatus, contactEmail: $contactEmail, error: $error, errorMessage: $errorMessage)';
  }
}

/// @nodoc
abstract mixin class _$HelpSupportStateCopyWith<$Res>
    implements $HelpSupportStateCopyWith<$Res> {
  factory _$HelpSupportStateCopyWith(
          _HelpSupportState value, $Res Function(_HelpSupportState) _then) =
      __$HelpSupportStateCopyWithImpl;
  @override
  @useResult
  $Res call(
      {List<FaqItemModel> faq,
      Statuses loadFaqStatus,
      Statuses sendRequestStatus,
      String? contactEmail,
      Failure? error,
      String? errorMessage});
}

/// @nodoc
class __$HelpSupportStateCopyWithImpl<$Res>
    implements _$HelpSupportStateCopyWith<$Res> {
  __$HelpSupportStateCopyWithImpl(this._self, this._then);

  final _HelpSupportState _self;
  final $Res Function(_HelpSupportState) _then;

  /// Create a copy of HelpSupportState
  /// with the given fields replaced by the non-null parameter values.
  @override
  @pragma('vm:prefer-inline')
  $Res call({
    Object? faq = null,
    Object? loadFaqStatus = null,
    Object? sendRequestStatus = null,
    Object? contactEmail = freezed,
    Object? error = freezed,
    Object? errorMessage = freezed,
  }) {
    return _then(_HelpSupportState(
      faq: null == faq
          ? _self._faq
          : faq // ignore: cast_nullable_to_non_nullable
              as List<FaqItemModel>,
      loadFaqStatus: null == loadFaqStatus
          ? _self.loadFaqStatus
          : loadFaqStatus // ignore: cast_nullable_to_non_nullable
              as Statuses,
      sendRequestStatus: null == sendRequestStatus
          ? _self.sendRequestStatus
          : sendRequestStatus // ignore: cast_nullable_to_non_nullable
              as Statuses,
      contactEmail: freezed == contactEmail
          ? _self.contactEmail
          : contactEmail // ignore: cast_nullable_to_non_nullable
              as String?,
      error: freezed == error
          ? _self.error
          : error // ignore: cast_nullable_to_non_nullable
              as Failure?,
      errorMessage: freezed == errorMessage
          ? _self.errorMessage
          : errorMessage // ignore: cast_nullable_to_non_nullable
              as String?,
    ));
  }
}

// dart format on
