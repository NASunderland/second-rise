// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'segment_summary.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// dart format off
T _$identity<T>(T value) => value;
/// @nodoc
mixin _$SegmentSummary {

 int get segmentId; String get label; String get value;
/// Create a copy of SegmentSummary
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$SegmentSummaryCopyWith<SegmentSummary> get copyWith => _$SegmentSummaryCopyWithImpl<SegmentSummary>(this as SegmentSummary, _$identity);



@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is SegmentSummary&&(identical(other.segmentId, segmentId) || other.segmentId == segmentId)&&(identical(other.label, label) || other.label == label)&&(identical(other.value, value) || other.value == value));
}


@override
int get hashCode => Object.hash(runtimeType,segmentId,label,value);

@override
String toString() {
  return 'SegmentSummary(segmentId: $segmentId, label: $label, value: $value)';
}


}

/// @nodoc
abstract mixin class $SegmentSummaryCopyWith<$Res>  {
  factory $SegmentSummaryCopyWith(SegmentSummary value, $Res Function(SegmentSummary) _then) = _$SegmentSummaryCopyWithImpl;
@useResult
$Res call({
 int segmentId, String label, String value
});




}
/// @nodoc
class _$SegmentSummaryCopyWithImpl<$Res>
    implements $SegmentSummaryCopyWith<$Res> {
  _$SegmentSummaryCopyWithImpl(this._self, this._then);

  final SegmentSummary _self;
  final $Res Function(SegmentSummary) _then;

/// Create a copy of SegmentSummary
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? segmentId = null,Object? label = null,Object? value = null,}) {
  return _then(_self.copyWith(
segmentId: null == segmentId ? _self.segmentId : segmentId // ignore: cast_nullable_to_non_nullable
as int,label: null == label ? _self.label : label // ignore: cast_nullable_to_non_nullable
as String,value: null == value ? _self.value : value // ignore: cast_nullable_to_non_nullable
as String,
  ));
}

}


/// Adds pattern-matching-related methods to [SegmentSummary].
extension SegmentSummaryPatterns on SegmentSummary {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _SegmentSummary value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _SegmentSummary() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _SegmentSummary value)  $default,){
final _that = this;
switch (_that) {
case _SegmentSummary():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _SegmentSummary value)?  $default,){
final _that = this;
switch (_that) {
case _SegmentSummary() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( int segmentId,  String label,  String value)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _SegmentSummary() when $default != null:
return $default(_that.segmentId,_that.label,_that.value);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( int segmentId,  String label,  String value)  $default,) {final _that = this;
switch (_that) {
case _SegmentSummary():
return $default(_that.segmentId,_that.label,_that.value);}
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( int segmentId,  String label,  String value)?  $default,) {final _that = this;
switch (_that) {
case _SegmentSummary() when $default != null:
return $default(_that.segmentId,_that.label,_that.value);case _:
  return null;

}
}

}

/// @nodoc


class _SegmentSummary implements SegmentSummary {
   _SegmentSummary({required this.segmentId, required this.label, required this.value});
  

@override final  int segmentId;
@override final  String label;
@override final  String value;

/// Create a copy of SegmentSummary
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$SegmentSummaryCopyWith<_SegmentSummary> get copyWith => __$SegmentSummaryCopyWithImpl<_SegmentSummary>(this, _$identity);



@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is _SegmentSummary&&(identical(other.segmentId, segmentId) || other.segmentId == segmentId)&&(identical(other.label, label) || other.label == label)&&(identical(other.value, value) || other.value == value));
}


@override
int get hashCode => Object.hash(runtimeType,segmentId,label,value);

@override
String toString() {
  return 'SegmentSummary(segmentId: $segmentId, label: $label, value: $value)';
}


}

/// @nodoc
abstract mixin class _$SegmentSummaryCopyWith<$Res> implements $SegmentSummaryCopyWith<$Res> {
  factory _$SegmentSummaryCopyWith(_SegmentSummary value, $Res Function(_SegmentSummary) _then) = __$SegmentSummaryCopyWithImpl;
@override @useResult
$Res call({
 int segmentId, String label, String value
});




}
/// @nodoc
class __$SegmentSummaryCopyWithImpl<$Res>
    implements _$SegmentSummaryCopyWith<$Res> {
  __$SegmentSummaryCopyWithImpl(this._self, this._then);

  final _SegmentSummary _self;
  final $Res Function(_SegmentSummary) _then;

/// Create a copy of SegmentSummary
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? segmentId = null,Object? label = null,Object? value = null,}) {
  return _then(_SegmentSummary(
segmentId: null == segmentId ? _self.segmentId : segmentId // ignore: cast_nullable_to_non_nullable
as int,label: null == label ? _self.label : label // ignore: cast_nullable_to_non_nullable
as String,value: null == value ? _self.value : value // ignore: cast_nullable_to_non_nullable
as String,
  ));
}


}

// dart format on
