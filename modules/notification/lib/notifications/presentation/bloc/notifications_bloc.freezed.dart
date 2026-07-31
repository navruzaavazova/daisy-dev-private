// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'notifications_bloc.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// dart format off
T _$identity<T>(T value) => value;

/// @nodoc
mixin _$NotificationsState {
  Statuses get status;
  bool get isLoadingMore;
  NotificationsPageModel? get page;
  NotificationCategory? get category;
  int? get limit;
  String? get tz;
  Failure? get error;

  /// Create a copy of NotificationsState
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  @pragma('vm:prefer-inline')
  $NotificationsStateCopyWith<NotificationsState> get copyWith =>
      _$NotificationsStateCopyWithImpl<NotificationsState>(
          this as NotificationsState, _$identity);

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is NotificationsState &&
            (identical(other.status, status) || other.status == status) &&
            (identical(other.isLoadingMore, isLoadingMore) ||
                other.isLoadingMore == isLoadingMore) &&
            (identical(other.page, page) || other.page == page) &&
            (identical(other.category, category) ||
                other.category == category) &&
            (identical(other.limit, limit) || other.limit == limit) &&
            (identical(other.tz, tz) || other.tz == tz) &&
            (identical(other.error, error) || other.error == error));
  }

  @override
  int get hashCode => Object.hash(
      runtimeType, status, isLoadingMore, page, category, limit, tz, error);

  @override
  String toString() {
    return 'NotificationsState(status: $status, isLoadingMore: $isLoadingMore, page: $page, category: $category, limit: $limit, tz: $tz, error: $error)';
  }
}

/// @nodoc
abstract mixin class $NotificationsStateCopyWith<$Res> {
  factory $NotificationsStateCopyWith(
          NotificationsState value, $Res Function(NotificationsState) _then) =
      _$NotificationsStateCopyWithImpl;
  @useResult
  $Res call(
      {Statuses status,
      bool isLoadingMore,
      NotificationsPageModel? page,
      NotificationCategory? category,
      int? limit,
      String? tz,
      Failure? error});
}

/// @nodoc
class _$NotificationsStateCopyWithImpl<$Res>
    implements $NotificationsStateCopyWith<$Res> {
  _$NotificationsStateCopyWithImpl(this._self, this._then);

  final NotificationsState _self;
  final $Res Function(NotificationsState) _then;

  /// Create a copy of NotificationsState
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? status = null,
    Object? isLoadingMore = null,
    Object? page = freezed,
    Object? category = freezed,
    Object? limit = freezed,
    Object? tz = freezed,
    Object? error = freezed,
  }) {
    return _then(_self.copyWith(
      status: null == status
          ? _self.status
          : status // ignore: cast_nullable_to_non_nullable
              as Statuses,
      isLoadingMore: null == isLoadingMore
          ? _self.isLoadingMore
          : isLoadingMore // ignore: cast_nullable_to_non_nullable
              as bool,
      page: freezed == page
          ? _self.page
          : page // ignore: cast_nullable_to_non_nullable
              as NotificationsPageModel?,
      category: freezed == category
          ? _self.category
          : category // ignore: cast_nullable_to_non_nullable
              as NotificationCategory?,
      limit: freezed == limit
          ? _self.limit
          : limit // ignore: cast_nullable_to_non_nullable
              as int?,
      tz: freezed == tz
          ? _self.tz
          : tz // ignore: cast_nullable_to_non_nullable
              as String?,
      error: freezed == error
          ? _self.error
          : error // ignore: cast_nullable_to_non_nullable
              as Failure?,
    ));
  }
}

/// Adds pattern-matching-related methods to [NotificationsState].
extension NotificationsStatePatterns on NotificationsState {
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
    TResult Function(_NotificationsState value)? $default, {
    required TResult orElse(),
  }) {
    final _that = this;
    switch (_that) {
      case _NotificationsState() when $default != null:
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
    TResult Function(_NotificationsState value) $default,
  ) {
    final _that = this;
    switch (_that) {
      case _NotificationsState():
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
    TResult? Function(_NotificationsState value)? $default,
  ) {
    final _that = this;
    switch (_that) {
      case _NotificationsState() when $default != null:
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
            bool isLoadingMore,
            NotificationsPageModel? page,
            NotificationCategory? category,
            int? limit,
            String? tz,
            Failure? error)?
        $default, {
    required TResult orElse(),
  }) {
    final _that = this;
    switch (_that) {
      case _NotificationsState() when $default != null:
        return $default(_that.status, _that.isLoadingMore, _that.page,
            _that.category, _that.limit, _that.tz, _that.error);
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
            bool isLoadingMore,
            NotificationsPageModel? page,
            NotificationCategory? category,
            int? limit,
            String? tz,
            Failure? error)
        $default,
  ) {
    final _that = this;
    switch (_that) {
      case _NotificationsState():
        return $default(_that.status, _that.isLoadingMore, _that.page,
            _that.category, _that.limit, _that.tz, _that.error);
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
            bool isLoadingMore,
            NotificationsPageModel? page,
            NotificationCategory? category,
            int? limit,
            String? tz,
            Failure? error)?
        $default,
  ) {
    final _that = this;
    switch (_that) {
      case _NotificationsState() when $default != null:
        return $default(_that.status, _that.isLoadingMore, _that.page,
            _that.category, _that.limit, _that.tz, _that.error);
      case _:
        return null;
    }
  }
}

/// @nodoc

class _NotificationsState extends NotificationsState {
  const _NotificationsState(
      {this.status = Statuses.initial,
      this.isLoadingMore = false,
      this.page,
      this.category,
      this.limit,
      this.tz,
      this.error})
      : super._();

  @override
  @JsonKey()
  final Statuses status;
  @override
  @JsonKey()
  final bool isLoadingMore;
  @override
  final NotificationsPageModel? page;
  @override
  final NotificationCategory? category;
  @override
  final int? limit;
  @override
  final String? tz;
  @override
  final Failure? error;

  /// Create a copy of NotificationsState
  /// with the given fields replaced by the non-null parameter values.
  @override
  @JsonKey(includeFromJson: false, includeToJson: false)
  @pragma('vm:prefer-inline')
  _$NotificationsStateCopyWith<_NotificationsState> get copyWith =>
      __$NotificationsStateCopyWithImpl<_NotificationsState>(this, _$identity);

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _NotificationsState &&
            (identical(other.status, status) || other.status == status) &&
            (identical(other.isLoadingMore, isLoadingMore) ||
                other.isLoadingMore == isLoadingMore) &&
            (identical(other.page, page) || other.page == page) &&
            (identical(other.category, category) ||
                other.category == category) &&
            (identical(other.limit, limit) || other.limit == limit) &&
            (identical(other.tz, tz) || other.tz == tz) &&
            (identical(other.error, error) || other.error == error));
  }

  @override
  int get hashCode => Object.hash(
      runtimeType, status, isLoadingMore, page, category, limit, tz, error);

  @override
  String toString() {
    return 'NotificationsState(status: $status, isLoadingMore: $isLoadingMore, page: $page, category: $category, limit: $limit, tz: $tz, error: $error)';
  }
}

/// @nodoc
abstract mixin class _$NotificationsStateCopyWith<$Res>
    implements $NotificationsStateCopyWith<$Res> {
  factory _$NotificationsStateCopyWith(
          _NotificationsState value, $Res Function(_NotificationsState) _then) =
      __$NotificationsStateCopyWithImpl;
  @override
  @useResult
  $Res call(
      {Statuses status,
      bool isLoadingMore,
      NotificationsPageModel? page,
      NotificationCategory? category,
      int? limit,
      String? tz,
      Failure? error});
}

/// @nodoc
class __$NotificationsStateCopyWithImpl<$Res>
    implements _$NotificationsStateCopyWith<$Res> {
  __$NotificationsStateCopyWithImpl(this._self, this._then);

  final _NotificationsState _self;
  final $Res Function(_NotificationsState) _then;

  /// Create a copy of NotificationsState
  /// with the given fields replaced by the non-null parameter values.
  @override
  @pragma('vm:prefer-inline')
  $Res call({
    Object? status = null,
    Object? isLoadingMore = null,
    Object? page = freezed,
    Object? category = freezed,
    Object? limit = freezed,
    Object? tz = freezed,
    Object? error = freezed,
  }) {
    return _then(_NotificationsState(
      status: null == status
          ? _self.status
          : status // ignore: cast_nullable_to_non_nullable
              as Statuses,
      isLoadingMore: null == isLoadingMore
          ? _self.isLoadingMore
          : isLoadingMore // ignore: cast_nullable_to_non_nullable
              as bool,
      page: freezed == page
          ? _self.page
          : page // ignore: cast_nullable_to_non_nullable
              as NotificationsPageModel?,
      category: freezed == category
          ? _self.category
          : category // ignore: cast_nullable_to_non_nullable
              as NotificationCategory?,
      limit: freezed == limit
          ? _self.limit
          : limit // ignore: cast_nullable_to_non_nullable
              as int?,
      tz: freezed == tz
          ? _self.tz
          : tz // ignore: cast_nullable_to_non_nullable
              as String?,
      error: freezed == error
          ? _self.error
          : error // ignore: cast_nullable_to_non_nullable
              as Failure?,
    ));
  }
}

// dart format on
