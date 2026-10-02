// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'documents_bloc.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// dart format off
T _$identity<T>(T value) => value;

/// @nodoc
mixin _$DocumentsState {
  DocumentModel? get document;
  Statuses get loadDocumentStatus;
  Statuses get submitDocumentStatus;
  bool get isRefreshing;
  Failure? get error;
  String? get errorMessage;

  /// Create a copy of DocumentsState
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  @pragma('vm:prefer-inline')
  $DocumentsStateCopyWith<DocumentsState> get copyWith =>
      _$DocumentsStateCopyWithImpl<DocumentsState>(
          this as DocumentsState, _$identity);

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is DocumentsState &&
            (identical(other.document, document) ||
                other.document == document) &&
            (identical(other.loadDocumentStatus, loadDocumentStatus) ||
                other.loadDocumentStatus == loadDocumentStatus) &&
            (identical(other.submitDocumentStatus, submitDocumentStatus) ||
                other.submitDocumentStatus == submitDocumentStatus) &&
            (identical(other.isRefreshing, isRefreshing) ||
                other.isRefreshing == isRefreshing) &&
            (identical(other.error, error) || other.error == error) &&
            (identical(other.errorMessage, errorMessage) ||
                other.errorMessage == errorMessage));
  }

  @override
  int get hashCode => Object.hash(runtimeType, document, loadDocumentStatus,
      submitDocumentStatus, isRefreshing, error, errorMessage);

  @override
  String toString() {
    return 'DocumentsState(document: $document, loadDocumentStatus: $loadDocumentStatus, submitDocumentStatus: $submitDocumentStatus, isRefreshing: $isRefreshing, error: $error, errorMessage: $errorMessage)';
  }
}

/// @nodoc
abstract mixin class $DocumentsStateCopyWith<$Res> {
  factory $DocumentsStateCopyWith(
          DocumentsState value, $Res Function(DocumentsState) _then) =
      _$DocumentsStateCopyWithImpl;
  @useResult
  $Res call(
      {DocumentModel? document,
      Statuses loadDocumentStatus,
      Statuses submitDocumentStatus,
      bool isRefreshing,
      Failure? error,
      String? errorMessage});
}

/// @nodoc
class _$DocumentsStateCopyWithImpl<$Res>
    implements $DocumentsStateCopyWith<$Res> {
  _$DocumentsStateCopyWithImpl(this._self, this._then);

  final DocumentsState _self;
  final $Res Function(DocumentsState) _then;

  /// Create a copy of DocumentsState
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? document = freezed,
    Object? loadDocumentStatus = null,
    Object? submitDocumentStatus = null,
    Object? isRefreshing = null,
    Object? error = freezed,
    Object? errorMessage = freezed,
  }) {
    return _then(_self.copyWith(
      document: freezed == document
          ? _self.document
          : document // ignore: cast_nullable_to_non_nullable
              as DocumentModel?,
      loadDocumentStatus: null == loadDocumentStatus
          ? _self.loadDocumentStatus
          : loadDocumentStatus // ignore: cast_nullable_to_non_nullable
              as Statuses,
      submitDocumentStatus: null == submitDocumentStatus
          ? _self.submitDocumentStatus
          : submitDocumentStatus // ignore: cast_nullable_to_non_nullable
              as Statuses,
      isRefreshing: null == isRefreshing
          ? _self.isRefreshing
          : isRefreshing // ignore: cast_nullable_to_non_nullable
              as bool,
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

/// Adds pattern-matching-related methods to [DocumentsState].
extension DocumentsStatePatterns on DocumentsState {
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
    TResult Function(_DocumentsState value)? $default, {
    required TResult orElse(),
  }) {
    final _that = this;
    switch (_that) {
      case _DocumentsState() when $default != null:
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
    TResult Function(_DocumentsState value) $default,
  ) {
    final _that = this;
    switch (_that) {
      case _DocumentsState():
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
    TResult? Function(_DocumentsState value)? $default,
  ) {
    final _that = this;
    switch (_that) {
      case _DocumentsState() when $default != null:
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
            DocumentModel? document,
            Statuses loadDocumentStatus,
            Statuses submitDocumentStatus,
            bool isRefreshing,
            Failure? error,
            String? errorMessage)?
        $default, {
    required TResult orElse(),
  }) {
    final _that = this;
    switch (_that) {
      case _DocumentsState() when $default != null:
        return $default(
            _that.document,
            _that.loadDocumentStatus,
            _that.submitDocumentStatus,
            _that.isRefreshing,
            _that.error,
            _that.errorMessage);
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
            DocumentModel? document,
            Statuses loadDocumentStatus,
            Statuses submitDocumentStatus,
            bool isRefreshing,
            Failure? error,
            String? errorMessage)
        $default,
  ) {
    final _that = this;
    switch (_that) {
      case _DocumentsState():
        return $default(
            _that.document,
            _that.loadDocumentStatus,
            _that.submitDocumentStatus,
            _that.isRefreshing,
            _that.error,
            _that.errorMessage);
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
            DocumentModel? document,
            Statuses loadDocumentStatus,
            Statuses submitDocumentStatus,
            bool isRefreshing,
            Failure? error,
            String? errorMessage)?
        $default,
  ) {
    final _that = this;
    switch (_that) {
      case _DocumentsState() when $default != null:
        return $default(
            _that.document,
            _that.loadDocumentStatus,
            _that.submitDocumentStatus,
            _that.isRefreshing,
            _that.error,
            _that.errorMessage);
      case _:
        return null;
    }
  }
}

/// @nodoc

class _DocumentsState extends DocumentsState {
  const _DocumentsState(
      {this.document,
      this.loadDocumentStatus = Statuses.initial,
      this.submitDocumentStatus = Statuses.initial,
      this.isRefreshing = false,
      this.error,
      this.errorMessage})
      : super._();

  @override
  final DocumentModel? document;
  @override
  @JsonKey()
  final Statuses loadDocumentStatus;
  @override
  @JsonKey()
  final Statuses submitDocumentStatus;
  @override
  @JsonKey()
  final bool isRefreshing;
  @override
  final Failure? error;
  @override
  final String? errorMessage;

  /// Create a copy of DocumentsState
  /// with the given fields replaced by the non-null parameter values.
  @override
  @JsonKey(includeFromJson: false, includeToJson: false)
  @pragma('vm:prefer-inline')
  _$DocumentsStateCopyWith<_DocumentsState> get copyWith =>
      __$DocumentsStateCopyWithImpl<_DocumentsState>(this, _$identity);

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _DocumentsState &&
            (identical(other.document, document) ||
                other.document == document) &&
            (identical(other.loadDocumentStatus, loadDocumentStatus) ||
                other.loadDocumentStatus == loadDocumentStatus) &&
            (identical(other.submitDocumentStatus, submitDocumentStatus) ||
                other.submitDocumentStatus == submitDocumentStatus) &&
            (identical(other.isRefreshing, isRefreshing) ||
                other.isRefreshing == isRefreshing) &&
            (identical(other.error, error) || other.error == error) &&
            (identical(other.errorMessage, errorMessage) ||
                other.errorMessage == errorMessage));
  }

  @override
  int get hashCode => Object.hash(runtimeType, document, loadDocumentStatus,
      submitDocumentStatus, isRefreshing, error, errorMessage);

  @override
  String toString() {
    return 'DocumentsState(document: $document, loadDocumentStatus: $loadDocumentStatus, submitDocumentStatus: $submitDocumentStatus, isRefreshing: $isRefreshing, error: $error, errorMessage: $errorMessage)';
  }
}

/// @nodoc
abstract mixin class _$DocumentsStateCopyWith<$Res>
    implements $DocumentsStateCopyWith<$Res> {
  factory _$DocumentsStateCopyWith(
          _DocumentsState value, $Res Function(_DocumentsState) _then) =
      __$DocumentsStateCopyWithImpl;
  @override
  @useResult
  $Res call(
      {DocumentModel? document,
      Statuses loadDocumentStatus,
      Statuses submitDocumentStatus,
      bool isRefreshing,
      Failure? error,
      String? errorMessage});
}

/// @nodoc
class __$DocumentsStateCopyWithImpl<$Res>
    implements _$DocumentsStateCopyWith<$Res> {
  __$DocumentsStateCopyWithImpl(this._self, this._then);

  final _DocumentsState _self;
  final $Res Function(_DocumentsState) _then;

  /// Create a copy of DocumentsState
  /// with the given fields replaced by the non-null parameter values.
  @override
  @pragma('vm:prefer-inline')
  $Res call({
    Object? document = freezed,
    Object? loadDocumentStatus = null,
    Object? submitDocumentStatus = null,
    Object? isRefreshing = null,
    Object? error = freezed,
    Object? errorMessage = freezed,
  }) {
    return _then(_DocumentsState(
      document: freezed == document
          ? _self.document
          : document // ignore: cast_nullable_to_non_nullable
              as DocumentModel?,
      loadDocumentStatus: null == loadDocumentStatus
          ? _self.loadDocumentStatus
          : loadDocumentStatus // ignore: cast_nullable_to_non_nullable
              as Statuses,
      submitDocumentStatus: null == submitDocumentStatus
          ? _self.submitDocumentStatus
          : submitDocumentStatus // ignore: cast_nullable_to_non_nullable
              as Statuses,
      isRefreshing: null == isRefreshing
          ? _self.isRefreshing
          : isRefreshing // ignore: cast_nullable_to_non_nullable
              as bool,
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
