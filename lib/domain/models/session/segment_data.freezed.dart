// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'segment_data.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// dart format off
T _$identity<T>(T value) => value;
/// @nodoc
mixin _$SegmentData {

 int? get segmentId; String get stageId; String get label;
/// Create a copy of SegmentData
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$SegmentDataCopyWith<SegmentData> get copyWith => _$SegmentDataCopyWithImpl<SegmentData>(this as SegmentData, _$identity);



@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is SegmentData&&(identical(other.segmentId, segmentId) || other.segmentId == segmentId)&&(identical(other.stageId, stageId) || other.stageId == stageId)&&(identical(other.label, label) || other.label == label));
}


@override
int get hashCode => Object.hash(runtimeType,segmentId,stageId,label);

@override
String toString() {
  return 'SegmentData(segmentId: $segmentId, stageId: $stageId, label: $label)';
}


}

/// @nodoc
abstract mixin class $SegmentDataCopyWith<$Res>  {
  factory $SegmentDataCopyWith(SegmentData value, $Res Function(SegmentData) _then) = _$SegmentDataCopyWithImpl;
@useResult
$Res call({
 int? segmentId, String stageId, String label
});




}
/// @nodoc
class _$SegmentDataCopyWithImpl<$Res>
    implements $SegmentDataCopyWith<$Res> {
  _$SegmentDataCopyWithImpl(this._self, this._then);

  final SegmentData _self;
  final $Res Function(SegmentData) _then;

/// Create a copy of SegmentData
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? segmentId = freezed,Object? stageId = null,Object? label = null,}) {
  return _then(_self.copyWith(
segmentId: freezed == segmentId ? _self.segmentId : segmentId // ignore: cast_nullable_to_non_nullable
as int?,stageId: null == stageId ? _self.stageId : stageId // ignore: cast_nullable_to_non_nullable
as String,label: null == label ? _self.label : label // ignore: cast_nullable_to_non_nullable
as String,
  ));
}

}


/// Adds pattern-matching-related methods to [SegmentData].
extension SegmentDataPatterns on SegmentData {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>({TResult Function( MeasurementData value)?  measurement,TResult Function( TimerData value)?  timer,TResult Function( NoteData value)?  note,required TResult orElse(),}){
final _that = this;
switch (_that) {
case MeasurementData() when measurement != null:
return measurement(_that);case TimerData() when timer != null:
return timer(_that);case NoteData() when note != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>({required TResult Function( MeasurementData value)  measurement,required TResult Function( TimerData value)  timer,required TResult Function( NoteData value)  note,}){
final _that = this;
switch (_that) {
case MeasurementData():
return measurement(_that);case TimerData():
return timer(_that);case NoteData():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>({TResult? Function( MeasurementData value)?  measurement,TResult? Function( TimerData value)?  timer,TResult? Function( NoteData value)?  note,}){
final _that = this;
switch (_that) {
case MeasurementData() when measurement != null:
return measurement(_that);case TimerData() when timer != null:
return timer(_that);case NoteData() when note != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>({TResult Function( int? segmentId,  String stageId,  String label,  String value,  MeasurementUnit measurementUnit,  LoggedIngredient? loggedIngredient)?  measurement,TResult Function( int? segmentId,  String stageId,  String label,  Duration duration)?  timer,TResult Function( int? segmentId,  String stageId,  String label,  String value)?  note,required TResult orElse(),}) {final _that = this;
switch (_that) {
case MeasurementData() when measurement != null:
return measurement(_that.segmentId,_that.stageId,_that.label,_that.value,_that.measurementUnit,_that.loggedIngredient);case TimerData() when timer != null:
return timer(_that.segmentId,_that.stageId,_that.label,_that.duration);case NoteData() when note != null:
return note(_that.segmentId,_that.stageId,_that.label,_that.value);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>({required TResult Function( int? segmentId,  String stageId,  String label,  String value,  MeasurementUnit measurementUnit,  LoggedIngredient? loggedIngredient)  measurement,required TResult Function( int? segmentId,  String stageId,  String label,  Duration duration)  timer,required TResult Function( int? segmentId,  String stageId,  String label,  String value)  note,}) {final _that = this;
switch (_that) {
case MeasurementData():
return measurement(_that.segmentId,_that.stageId,_that.label,_that.value,_that.measurementUnit,_that.loggedIngredient);case TimerData():
return timer(_that.segmentId,_that.stageId,_that.label,_that.duration);case NoteData():
return note(_that.segmentId,_that.stageId,_that.label,_that.value);}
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>({TResult? Function( int? segmentId,  String stageId,  String label,  String value,  MeasurementUnit measurementUnit,  LoggedIngredient? loggedIngredient)?  measurement,TResult? Function( int? segmentId,  String stageId,  String label,  Duration duration)?  timer,TResult? Function( int? segmentId,  String stageId,  String label,  String value)?  note,}) {final _that = this;
switch (_that) {
case MeasurementData() when measurement != null:
return measurement(_that.segmentId,_that.stageId,_that.label,_that.value,_that.measurementUnit,_that.loggedIngredient);case TimerData() when timer != null:
return timer(_that.segmentId,_that.stageId,_that.label,_that.duration);case NoteData() when note != null:
return note(_that.segmentId,_that.stageId,_that.label,_that.value);case _:
  return null;

}
}

}

/// @nodoc


class MeasurementData extends SegmentData {
   MeasurementData({this.segmentId, this.stageId = '', this.label = '', this.value = '', this.measurementUnit = MeasurementUnit.grams, this.loggedIngredient}): super._();
  

@override final  int? segmentId;
@override@JsonKey() final  String stageId;
@override@JsonKey() final  String label;
@JsonKey() final  String value;
@JsonKey() final  MeasurementUnit measurementUnit;
 final  LoggedIngredient? loggedIngredient;

/// Create a copy of SegmentData
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$MeasurementDataCopyWith<MeasurementData> get copyWith => _$MeasurementDataCopyWithImpl<MeasurementData>(this, _$identity);



@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is MeasurementData&&(identical(other.segmentId, segmentId) || other.segmentId == segmentId)&&(identical(other.stageId, stageId) || other.stageId == stageId)&&(identical(other.label, label) || other.label == label)&&(identical(other.value, value) || other.value == value)&&(identical(other.measurementUnit, measurementUnit) || other.measurementUnit == measurementUnit)&&(identical(other.loggedIngredient, loggedIngredient) || other.loggedIngredient == loggedIngredient));
}


@override
int get hashCode => Object.hash(runtimeType,segmentId,stageId,label,value,measurementUnit,loggedIngredient);

@override
String toString() {
  return 'SegmentData.measurement(segmentId: $segmentId, stageId: $stageId, label: $label, value: $value, measurementUnit: $measurementUnit, loggedIngredient: $loggedIngredient)';
}


}

/// @nodoc
abstract mixin class $MeasurementDataCopyWith<$Res> implements $SegmentDataCopyWith<$Res> {
  factory $MeasurementDataCopyWith(MeasurementData value, $Res Function(MeasurementData) _then) = _$MeasurementDataCopyWithImpl;
@override @useResult
$Res call({
 int? segmentId, String stageId, String label, String value, MeasurementUnit measurementUnit, LoggedIngredient? loggedIngredient
});




}
/// @nodoc
class _$MeasurementDataCopyWithImpl<$Res>
    implements $MeasurementDataCopyWith<$Res> {
  _$MeasurementDataCopyWithImpl(this._self, this._then);

  final MeasurementData _self;
  final $Res Function(MeasurementData) _then;

/// Create a copy of SegmentData
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? segmentId = freezed,Object? stageId = null,Object? label = null,Object? value = null,Object? measurementUnit = null,Object? loggedIngredient = freezed,}) {
  return _then(MeasurementData(
segmentId: freezed == segmentId ? _self.segmentId : segmentId // ignore: cast_nullable_to_non_nullable
as int?,stageId: null == stageId ? _self.stageId : stageId // ignore: cast_nullable_to_non_nullable
as String,label: null == label ? _self.label : label // ignore: cast_nullable_to_non_nullable
as String,value: null == value ? _self.value : value // ignore: cast_nullable_to_non_nullable
as String,measurementUnit: null == measurementUnit ? _self.measurementUnit : measurementUnit // ignore: cast_nullable_to_non_nullable
as MeasurementUnit,loggedIngredient: freezed == loggedIngredient ? _self.loggedIngredient : loggedIngredient // ignore: cast_nullable_to_non_nullable
as LoggedIngredient?,
  ));
}


}

/// @nodoc


class TimerData extends SegmentData {
   TimerData({this.segmentId, this.stageId = '', this.label = '', this.duration = Duration.zero}): super._();
  

@override final  int? segmentId;
@override@JsonKey() final  String stageId;
@override@JsonKey() final  String label;
@JsonKey() final  Duration duration;

/// Create a copy of SegmentData
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$TimerDataCopyWith<TimerData> get copyWith => _$TimerDataCopyWithImpl<TimerData>(this, _$identity);



@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is TimerData&&(identical(other.segmentId, segmentId) || other.segmentId == segmentId)&&(identical(other.stageId, stageId) || other.stageId == stageId)&&(identical(other.label, label) || other.label == label)&&(identical(other.duration, duration) || other.duration == duration));
}


@override
int get hashCode => Object.hash(runtimeType,segmentId,stageId,label,duration);

@override
String toString() {
  return 'SegmentData.timer(segmentId: $segmentId, stageId: $stageId, label: $label, duration: $duration)';
}


}

/// @nodoc
abstract mixin class $TimerDataCopyWith<$Res> implements $SegmentDataCopyWith<$Res> {
  factory $TimerDataCopyWith(TimerData value, $Res Function(TimerData) _then) = _$TimerDataCopyWithImpl;
@override @useResult
$Res call({
 int? segmentId, String stageId, String label, Duration duration
});




}
/// @nodoc
class _$TimerDataCopyWithImpl<$Res>
    implements $TimerDataCopyWith<$Res> {
  _$TimerDataCopyWithImpl(this._self, this._then);

  final TimerData _self;
  final $Res Function(TimerData) _then;

/// Create a copy of SegmentData
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? segmentId = freezed,Object? stageId = null,Object? label = null,Object? duration = null,}) {
  return _then(TimerData(
segmentId: freezed == segmentId ? _self.segmentId : segmentId // ignore: cast_nullable_to_non_nullable
as int?,stageId: null == stageId ? _self.stageId : stageId // ignore: cast_nullable_to_non_nullable
as String,label: null == label ? _self.label : label // ignore: cast_nullable_to_non_nullable
as String,duration: null == duration ? _self.duration : duration // ignore: cast_nullable_to_non_nullable
as Duration,
  ));
}


}

/// @nodoc


class NoteData extends SegmentData {
   NoteData({this.segmentId, this.stageId = '', this.label = '', this.value = ''}): super._();
  

@override final  int? segmentId;
@override@JsonKey() final  String stageId;
@override@JsonKey() final  String label;
@JsonKey() final  String value;

/// Create a copy of SegmentData
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$NoteDataCopyWith<NoteData> get copyWith => _$NoteDataCopyWithImpl<NoteData>(this, _$identity);



@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is NoteData&&(identical(other.segmentId, segmentId) || other.segmentId == segmentId)&&(identical(other.stageId, stageId) || other.stageId == stageId)&&(identical(other.label, label) || other.label == label)&&(identical(other.value, value) || other.value == value));
}


@override
int get hashCode => Object.hash(runtimeType,segmentId,stageId,label,value);

@override
String toString() {
  return 'SegmentData.note(segmentId: $segmentId, stageId: $stageId, label: $label, value: $value)';
}


}

/// @nodoc
abstract mixin class $NoteDataCopyWith<$Res> implements $SegmentDataCopyWith<$Res> {
  factory $NoteDataCopyWith(NoteData value, $Res Function(NoteData) _then) = _$NoteDataCopyWithImpl;
@override @useResult
$Res call({
 int? segmentId, String stageId, String label, String value
});




}
/// @nodoc
class _$NoteDataCopyWithImpl<$Res>
    implements $NoteDataCopyWith<$Res> {
  _$NoteDataCopyWithImpl(this._self, this._then);

  final NoteData _self;
  final $Res Function(NoteData) _then;

/// Create a copy of SegmentData
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? segmentId = freezed,Object? stageId = null,Object? label = null,Object? value = null,}) {
  return _then(NoteData(
segmentId: freezed == segmentId ? _self.segmentId : segmentId // ignore: cast_nullable_to_non_nullable
as int?,stageId: null == stageId ? _self.stageId : stageId // ignore: cast_nullable_to_non_nullable
as String,label: null == label ? _self.label : label // ignore: cast_nullable_to_non_nullable
as String,value: null == value ? _self.value : value // ignore: cast_nullable_to_non_nullable
as String,
  ));
}


}

// dart format on
