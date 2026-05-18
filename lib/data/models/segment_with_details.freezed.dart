// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'segment_with_details.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// dart format off
T _$identity<T>(T value) => value;
/// @nodoc
mixin _$SegmentWithDetails {





@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is SegmentWithDetails);
}


@override
int get hashCode => runtimeType.hashCode;

@override
String toString() {
  return 'SegmentWithDetails()';
}


}

/// @nodoc
class $SegmentWithDetailsCopyWith<$Res>  {
$SegmentWithDetailsCopyWith(SegmentWithDetails _, $Res Function(SegmentWithDetails) __);
}


/// Adds pattern-matching-related methods to [SegmentWithDetails].
extension SegmentWithDetailsPatterns on SegmentWithDetails {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>({TResult Function( MeasurementSegment value)?  measurement,TResult Function( TimerSegment value)?  timer,TResult Function( NoteSegment value)?  note,required TResult orElse(),}){
final _that = this;
switch (_that) {
case MeasurementSegment() when measurement != null:
return measurement(_that);case TimerSegment() when timer != null:
return timer(_that);case NoteSegment() when note != null:
return note(_that);case _:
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

@optionalTypeArgs TResult map<TResult extends Object?>({required TResult Function( MeasurementSegment value)  measurement,required TResult Function( TimerSegment value)  timer,required TResult Function( NoteSegment value)  note,}){
final _that = this;
switch (_that) {
case MeasurementSegment():
return measurement(_that);case TimerSegment():
return timer(_that);case NoteSegment():
return note(_that);}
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>({TResult? Function( MeasurementSegment value)?  measurement,TResult? Function( TimerSegment value)?  timer,TResult? Function( NoteSegment value)?  note,}){
final _that = this;
switch (_that) {
case MeasurementSegment() when measurement != null:
return measurement(_that);case TimerSegment() when timer != null:
return timer(_that);case NoteSegment() when note != null:
return note(_that);case _:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>({TResult Function( MeasurementDetail measurement)?  measurement,TResult Function( TimerDetail timer)?  timer,TResult Function( NoteDetail note)?  note,required TResult orElse(),}) {final _that = this;
switch (_that) {
case MeasurementSegment() when measurement != null:
return measurement(_that.measurement);case TimerSegment() when timer != null:
return timer(_that.timer);case NoteSegment() when note != null:
return note(_that.note);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>({required TResult Function( MeasurementDetail measurement)  measurement,required TResult Function( TimerDetail timer)  timer,required TResult Function( NoteDetail note)  note,}) {final _that = this;
switch (_that) {
case MeasurementSegment():
return measurement(_that.measurement);case TimerSegment():
return timer(_that.timer);case NoteSegment():
return note(_that.note);}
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>({TResult? Function( MeasurementDetail measurement)?  measurement,TResult? Function( TimerDetail timer)?  timer,TResult? Function( NoteDetail note)?  note,}) {final _that = this;
switch (_that) {
case MeasurementSegment() when measurement != null:
return measurement(_that.measurement);case TimerSegment() when timer != null:
return timer(_that.timer);case NoteSegment() when note != null:
return note(_that.note);case _:
  return null;

}
}

}

/// @nodoc


class MeasurementSegment implements SegmentWithDetails {
  const MeasurementSegment(this.measurement);
  

 final  MeasurementDetail measurement;

/// Create a copy of SegmentWithDetails
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$MeasurementSegmentCopyWith<MeasurementSegment> get copyWith => _$MeasurementSegmentCopyWithImpl<MeasurementSegment>(this, _$identity);



@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is MeasurementSegment&&const DeepCollectionEquality().equals(other.measurement, measurement));
}


@override
int get hashCode => Object.hash(runtimeType,const DeepCollectionEquality().hash(measurement));

@override
String toString() {
  return 'SegmentWithDetails.measurement(measurement: $measurement)';
}


}

/// @nodoc
abstract mixin class $MeasurementSegmentCopyWith<$Res> implements $SegmentWithDetailsCopyWith<$Res> {
  factory $MeasurementSegmentCopyWith(MeasurementSegment value, $Res Function(MeasurementSegment) _then) = _$MeasurementSegmentCopyWithImpl;
@useResult
$Res call({
 MeasurementDetail measurement
});




}
/// @nodoc
class _$MeasurementSegmentCopyWithImpl<$Res>
    implements $MeasurementSegmentCopyWith<$Res> {
  _$MeasurementSegmentCopyWithImpl(this._self, this._then);

  final MeasurementSegment _self;
  final $Res Function(MeasurementSegment) _then;

/// Create a copy of SegmentWithDetails
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') $Res call({Object? measurement = freezed,}) {
  return _then(MeasurementSegment(
freezed == measurement ? _self.measurement : measurement // ignore: cast_nullable_to_non_nullable
as MeasurementDetail,
  ));
}


}

/// @nodoc


class TimerSegment implements SegmentWithDetails {
  const TimerSegment(this.timer);
  

 final  TimerDetail timer;

/// Create a copy of SegmentWithDetails
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$TimerSegmentCopyWith<TimerSegment> get copyWith => _$TimerSegmentCopyWithImpl<TimerSegment>(this, _$identity);



@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is TimerSegment&&const DeepCollectionEquality().equals(other.timer, timer));
}


@override
int get hashCode => Object.hash(runtimeType,const DeepCollectionEquality().hash(timer));

@override
String toString() {
  return 'SegmentWithDetails.timer(timer: $timer)';
}


}

/// @nodoc
abstract mixin class $TimerSegmentCopyWith<$Res> implements $SegmentWithDetailsCopyWith<$Res> {
  factory $TimerSegmentCopyWith(TimerSegment value, $Res Function(TimerSegment) _then) = _$TimerSegmentCopyWithImpl;
@useResult
$Res call({
 TimerDetail timer
});




}
/// @nodoc
class _$TimerSegmentCopyWithImpl<$Res>
    implements $TimerSegmentCopyWith<$Res> {
  _$TimerSegmentCopyWithImpl(this._self, this._then);

  final TimerSegment _self;
  final $Res Function(TimerSegment) _then;

/// Create a copy of SegmentWithDetails
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') $Res call({Object? timer = freezed,}) {
  return _then(TimerSegment(
freezed == timer ? _self.timer : timer // ignore: cast_nullable_to_non_nullable
as TimerDetail,
  ));
}


}

/// @nodoc


class NoteSegment implements SegmentWithDetails {
  const NoteSegment(this.note);
  

 final  NoteDetail note;

/// Create a copy of SegmentWithDetails
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$NoteSegmentCopyWith<NoteSegment> get copyWith => _$NoteSegmentCopyWithImpl<NoteSegment>(this, _$identity);



@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is NoteSegment&&const DeepCollectionEquality().equals(other.note, note));
}


@override
int get hashCode => Object.hash(runtimeType,const DeepCollectionEquality().hash(note));

@override
String toString() {
  return 'SegmentWithDetails.note(note: $note)';
}


}

/// @nodoc
abstract mixin class $NoteSegmentCopyWith<$Res> implements $SegmentWithDetailsCopyWith<$Res> {
  factory $NoteSegmentCopyWith(NoteSegment value, $Res Function(NoteSegment) _then) = _$NoteSegmentCopyWithImpl;
@useResult
$Res call({
 NoteDetail note
});




}
/// @nodoc
class _$NoteSegmentCopyWithImpl<$Res>
    implements $NoteSegmentCopyWith<$Res> {
  _$NoteSegmentCopyWithImpl(this._self, this._then);

  final NoteSegment _self;
  final $Res Function(NoteSegment) _then;

/// Create a copy of SegmentWithDetails
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') $Res call({Object? note = freezed,}) {
  return _then(NoteSegment(
freezed == note ? _self.note : note // ignore: cast_nullable_to_non_nullable
as NoteDetail,
  ));
}


}

// dart format on
