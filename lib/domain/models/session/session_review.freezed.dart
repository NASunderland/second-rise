// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'session_review.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// dart format off
T _$identity<T>(T value) => value;
/// @nodoc
mixin _$SessionReview {

 int get overallRating; Map<String, int> get aspectRating; List<String> get tags; String? get notes; DateTime get createdAt; DateTime? get updatedAt;
/// Create a copy of SessionReview
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$SessionReviewCopyWith<SessionReview> get copyWith => _$SessionReviewCopyWithImpl<SessionReview>(this as SessionReview, _$identity);



@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is SessionReview&&(identical(other.overallRating, overallRating) || other.overallRating == overallRating)&&const DeepCollectionEquality().equals(other.aspectRating, aspectRating)&&const DeepCollectionEquality().equals(other.tags, tags)&&(identical(other.notes, notes) || other.notes == notes)&&(identical(other.createdAt, createdAt) || other.createdAt == createdAt)&&(identical(other.updatedAt, updatedAt) || other.updatedAt == updatedAt));
}


@override
int get hashCode => Object.hash(runtimeType,overallRating,const DeepCollectionEquality().hash(aspectRating),const DeepCollectionEquality().hash(tags),notes,createdAt,updatedAt);

@override
String toString() {
  return 'SessionReview(overallRating: $overallRating, aspectRating: $aspectRating, tags: $tags, notes: $notes, createdAt: $createdAt, updatedAt: $updatedAt)';
}


}

/// @nodoc
abstract mixin class $SessionReviewCopyWith<$Res>  {
  factory $SessionReviewCopyWith(SessionReview value, $Res Function(SessionReview) _then) = _$SessionReviewCopyWithImpl;
@useResult
$Res call({
 int overallRating, Map<String, int> aspectRating, List<String> tags, String? notes, DateTime createdAt, DateTime? updatedAt
});




}
/// @nodoc
class _$SessionReviewCopyWithImpl<$Res>
    implements $SessionReviewCopyWith<$Res> {
  _$SessionReviewCopyWithImpl(this._self, this._then);

  final SessionReview _self;
  final $Res Function(SessionReview) _then;

/// Create a copy of SessionReview
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? overallRating = null,Object? aspectRating = null,Object? tags = null,Object? notes = freezed,Object? createdAt = null,Object? updatedAt = freezed,}) {
  return _then(_self.copyWith(
overallRating: null == overallRating ? _self.overallRating : overallRating // ignore: cast_nullable_to_non_nullable
as int,aspectRating: null == aspectRating ? _self.aspectRating : aspectRating // ignore: cast_nullable_to_non_nullable
as Map<String, int>,tags: null == tags ? _self.tags : tags // ignore: cast_nullable_to_non_nullable
as List<String>,notes: freezed == notes ? _self.notes : notes // ignore: cast_nullable_to_non_nullable
as String?,createdAt: null == createdAt ? _self.createdAt : createdAt // ignore: cast_nullable_to_non_nullable
as DateTime,updatedAt: freezed == updatedAt ? _self.updatedAt : updatedAt // ignore: cast_nullable_to_non_nullable
as DateTime?,
  ));
}

}


/// Adds pattern-matching-related methods to [SessionReview].
extension SessionReviewPatterns on SessionReview {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _SessionReview value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _SessionReview() when $default != null:
return $default(_that);case _:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _SessionReview value)  $default,){
final _that = this;
switch (_that) {
case _SessionReview():
return $default(_that);}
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _SessionReview value)?  $default,){
final _that = this;
switch (_that) {
case _SessionReview() when $default != null:
return $default(_that);case _:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( int overallRating,  Map<String, int> aspectRating,  List<String> tags,  String? notes,  DateTime createdAt,  DateTime? updatedAt)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _SessionReview() when $default != null:
return $default(_that.overallRating,_that.aspectRating,_that.tags,_that.notes,_that.createdAt,_that.updatedAt);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( int overallRating,  Map<String, int> aspectRating,  List<String> tags,  String? notes,  DateTime createdAt,  DateTime? updatedAt)  $default,) {final _that = this;
switch (_that) {
case _SessionReview():
return $default(_that.overallRating,_that.aspectRating,_that.tags,_that.notes,_that.createdAt,_that.updatedAt);}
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( int overallRating,  Map<String, int> aspectRating,  List<String> tags,  String? notes,  DateTime createdAt,  DateTime? updatedAt)?  $default,) {final _that = this;
switch (_that) {
case _SessionReview() when $default != null:
return $default(_that.overallRating,_that.aspectRating,_that.tags,_that.notes,_that.createdAt,_that.updatedAt);case _:
  return null;

}
}

}

/// @nodoc


class _SessionReview implements SessionReview {
   _SessionReview({required this.overallRating, required final  Map<String, int> aspectRating, required final  List<String> tags, required this.notes, required this.createdAt, required this.updatedAt}): _aspectRating = aspectRating,_tags = tags;
  

@override final  int overallRating;
 final  Map<String, int> _aspectRating;
@override Map<String, int> get aspectRating {
  if (_aspectRating is EqualUnmodifiableMapView) return _aspectRating;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableMapView(_aspectRating);
}

 final  List<String> _tags;
@override List<String> get tags {
  if (_tags is EqualUnmodifiableListView) return _tags;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableListView(_tags);
}

@override final  String? notes;
@override final  DateTime createdAt;
@override final  DateTime? updatedAt;

/// Create a copy of SessionReview
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$SessionReviewCopyWith<_SessionReview> get copyWith => __$SessionReviewCopyWithImpl<_SessionReview>(this, _$identity);



@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is _SessionReview&&(identical(other.overallRating, overallRating) || other.overallRating == overallRating)&&const DeepCollectionEquality().equals(other._aspectRating, _aspectRating)&&const DeepCollectionEquality().equals(other._tags, _tags)&&(identical(other.notes, notes) || other.notes == notes)&&(identical(other.createdAt, createdAt) || other.createdAt == createdAt)&&(identical(other.updatedAt, updatedAt) || other.updatedAt == updatedAt));
}


@override
int get hashCode => Object.hash(runtimeType,overallRating,const DeepCollectionEquality().hash(_aspectRating),const DeepCollectionEquality().hash(_tags),notes,createdAt,updatedAt);

@override
String toString() {
  return 'SessionReview(overallRating: $overallRating, aspectRating: $aspectRating, tags: $tags, notes: $notes, createdAt: $createdAt, updatedAt: $updatedAt)';
}


}

/// @nodoc
abstract mixin class _$SessionReviewCopyWith<$Res> implements $SessionReviewCopyWith<$Res> {
  factory _$SessionReviewCopyWith(_SessionReview value, $Res Function(_SessionReview) _then) = __$SessionReviewCopyWithImpl;
@override @useResult
$Res call({
 int overallRating, Map<String, int> aspectRating, List<String> tags, String? notes, DateTime createdAt, DateTime? updatedAt
});




}
/// @nodoc
class __$SessionReviewCopyWithImpl<$Res>
    implements _$SessionReviewCopyWith<$Res> {
  __$SessionReviewCopyWithImpl(this._self, this._then);

  final _SessionReview _self;
  final $Res Function(_SessionReview) _then;

/// Create a copy of SessionReview
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? overallRating = null,Object? aspectRating = null,Object? tags = null,Object? notes = freezed,Object? createdAt = null,Object? updatedAt = freezed,}) {
  return _then(_SessionReview(
overallRating: null == overallRating ? _self.overallRating : overallRating // ignore: cast_nullable_to_non_nullable
as int,aspectRating: null == aspectRating ? _self._aspectRating : aspectRating // ignore: cast_nullable_to_non_nullable
as Map<String, int>,tags: null == tags ? _self._tags : tags // ignore: cast_nullable_to_non_nullable
as List<String>,notes: freezed == notes ? _self.notes : notes // ignore: cast_nullable_to_non_nullable
as String?,createdAt: null == createdAt ? _self.createdAt : createdAt // ignore: cast_nullable_to_non_nullable
as DateTime,updatedAt: freezed == updatedAt ? _self.updatedAt : updatedAt // ignore: cast_nullable_to_non_nullable
as DateTime?,
  ));
}


}

// dart format on
