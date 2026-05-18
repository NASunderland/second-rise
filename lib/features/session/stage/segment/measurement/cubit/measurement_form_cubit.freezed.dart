// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'measurement_form_cubit.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// dart format off
T _$identity<T>(T value) => value;
/// @nodoc
mixin _$MeasurementFormState {

 String get label; String get value; MeasurementUnit get unit; CommonIngredient? get ingredient; int? get segmentId; bool get isSubmitting; bool get isSubmitted; String? get error;
/// Create a copy of MeasurementFormState
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$MeasurementFormStateCopyWith<MeasurementFormState> get copyWith => _$MeasurementFormStateCopyWithImpl<MeasurementFormState>(this as MeasurementFormState, _$identity);



@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is MeasurementFormState&&(identical(other.label, label) || other.label == label)&&(identical(other.value, value) || other.value == value)&&(identical(other.unit, unit) || other.unit == unit)&&(identical(other.ingredient, ingredient) || other.ingredient == ingredient)&&(identical(other.segmentId, segmentId) || other.segmentId == segmentId)&&(identical(other.isSubmitting, isSubmitting) || other.isSubmitting == isSubmitting)&&(identical(other.isSubmitted, isSubmitted) || other.isSubmitted == isSubmitted)&&(identical(other.error, error) || other.error == error));
}


@override
int get hashCode => Object.hash(runtimeType,label,value,unit,ingredient,segmentId,isSubmitting,isSubmitted,error);

@override
String toString() {
  return 'MeasurementFormState(label: $label, value: $value, unit: $unit, ingredient: $ingredient, segmentId: $segmentId, isSubmitting: $isSubmitting, isSubmitted: $isSubmitted, error: $error)';
}


}

/// @nodoc
abstract mixin class $MeasurementFormStateCopyWith<$Res>  {
  factory $MeasurementFormStateCopyWith(MeasurementFormState value, $Res Function(MeasurementFormState) _then) = _$MeasurementFormStateCopyWithImpl;
@useResult
$Res call({
 String label, String value, MeasurementUnit unit, CommonIngredient? ingredient, int? segmentId, bool isSubmitting, bool isSubmitted, String? error
});




}
/// @nodoc
class _$MeasurementFormStateCopyWithImpl<$Res>
    implements $MeasurementFormStateCopyWith<$Res> {
  _$MeasurementFormStateCopyWithImpl(this._self, this._then);

  final MeasurementFormState _self;
  final $Res Function(MeasurementFormState) _then;

/// Create a copy of MeasurementFormState
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? label = null,Object? value = null,Object? unit = null,Object? ingredient = freezed,Object? segmentId = freezed,Object? isSubmitting = null,Object? isSubmitted = null,Object? error = freezed,}) {
  return _then(_self.copyWith(
label: null == label ? _self.label : label // ignore: cast_nullable_to_non_nullable
as String,value: null == value ? _self.value : value // ignore: cast_nullable_to_non_nullable
as String,unit: null == unit ? _self.unit : unit // ignore: cast_nullable_to_non_nullable
as MeasurementUnit,ingredient: freezed == ingredient ? _self.ingredient : ingredient // ignore: cast_nullable_to_non_nullable
as CommonIngredient?,segmentId: freezed == segmentId ? _self.segmentId : segmentId // ignore: cast_nullable_to_non_nullable
as int?,isSubmitting: null == isSubmitting ? _self.isSubmitting : isSubmitting // ignore: cast_nullable_to_non_nullable
as bool,isSubmitted: null == isSubmitted ? _self.isSubmitted : isSubmitted // ignore: cast_nullable_to_non_nullable
as bool,error: freezed == error ? _self.error : error // ignore: cast_nullable_to_non_nullable
as String?,
  ));
}

}


/// Adds pattern-matching-related methods to [MeasurementFormState].
extension MeasurementFormStatePatterns on MeasurementFormState {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _MeasurementFormState value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _MeasurementFormState() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _MeasurementFormState value)  $default,){
final _that = this;
switch (_that) {
case _MeasurementFormState():
return $default(_that);case _:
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _MeasurementFormState value)?  $default,){
final _that = this;
switch (_that) {
case _MeasurementFormState() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( String label,  String value,  MeasurementUnit unit,  CommonIngredient? ingredient,  int? segmentId,  bool isSubmitting,  bool isSubmitted,  String? error)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _MeasurementFormState() when $default != null:
return $default(_that.label,_that.value,_that.unit,_that.ingredient,_that.segmentId,_that.isSubmitting,_that.isSubmitted,_that.error);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( String label,  String value,  MeasurementUnit unit,  CommonIngredient? ingredient,  int? segmentId,  bool isSubmitting,  bool isSubmitted,  String? error)  $default,) {final _that = this;
switch (_that) {
case _MeasurementFormState():
return $default(_that.label,_that.value,_that.unit,_that.ingredient,_that.segmentId,_that.isSubmitting,_that.isSubmitted,_that.error);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( String label,  String value,  MeasurementUnit unit,  CommonIngredient? ingredient,  int? segmentId,  bool isSubmitting,  bool isSubmitted,  String? error)?  $default,) {final _that = this;
switch (_that) {
case _MeasurementFormState() when $default != null:
return $default(_that.label,_that.value,_that.unit,_that.ingredient,_that.segmentId,_that.isSubmitting,_that.isSubmitted,_that.error);case _:
  return null;

}
}

}

/// @nodoc


class _MeasurementFormState implements MeasurementFormState {
  const _MeasurementFormState({this.label = '', this.value = '', this.unit = MeasurementUnit.grams, this.ingredient, this.segmentId, this.isSubmitting = false, this.isSubmitted = false, this.error});
  

@override@JsonKey() final  String label;
@override@JsonKey() final  String value;
@override@JsonKey() final  MeasurementUnit unit;
@override final  CommonIngredient? ingredient;
@override final  int? segmentId;
@override@JsonKey() final  bool isSubmitting;
@override@JsonKey() final  bool isSubmitted;
@override final  String? error;

/// Create a copy of MeasurementFormState
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$MeasurementFormStateCopyWith<_MeasurementFormState> get copyWith => __$MeasurementFormStateCopyWithImpl<_MeasurementFormState>(this, _$identity);



@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is _MeasurementFormState&&(identical(other.label, label) || other.label == label)&&(identical(other.value, value) || other.value == value)&&(identical(other.unit, unit) || other.unit == unit)&&(identical(other.ingredient, ingredient) || other.ingredient == ingredient)&&(identical(other.segmentId, segmentId) || other.segmentId == segmentId)&&(identical(other.isSubmitting, isSubmitting) || other.isSubmitting == isSubmitting)&&(identical(other.isSubmitted, isSubmitted) || other.isSubmitted == isSubmitted)&&(identical(other.error, error) || other.error == error));
}


@override
int get hashCode => Object.hash(runtimeType,label,value,unit,ingredient,segmentId,isSubmitting,isSubmitted,error);

@override
String toString() {
  return 'MeasurementFormState(label: $label, value: $value, unit: $unit, ingredient: $ingredient, segmentId: $segmentId, isSubmitting: $isSubmitting, isSubmitted: $isSubmitted, error: $error)';
}


}

/// @nodoc
abstract mixin class _$MeasurementFormStateCopyWith<$Res> implements $MeasurementFormStateCopyWith<$Res> {
  factory _$MeasurementFormStateCopyWith(_MeasurementFormState value, $Res Function(_MeasurementFormState) _then) = __$MeasurementFormStateCopyWithImpl;
@override @useResult
$Res call({
 String label, String value, MeasurementUnit unit, CommonIngredient? ingredient, int? segmentId, bool isSubmitting, bool isSubmitted, String? error
});




}
/// @nodoc
class __$MeasurementFormStateCopyWithImpl<$Res>
    implements _$MeasurementFormStateCopyWith<$Res> {
  __$MeasurementFormStateCopyWithImpl(this._self, this._then);

  final _MeasurementFormState _self;
  final $Res Function(_MeasurementFormState) _then;

/// Create a copy of MeasurementFormState
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? label = null,Object? value = null,Object? unit = null,Object? ingredient = freezed,Object? segmentId = freezed,Object? isSubmitting = null,Object? isSubmitted = null,Object? error = freezed,}) {
  return _then(_MeasurementFormState(
label: null == label ? _self.label : label // ignore: cast_nullable_to_non_nullable
as String,value: null == value ? _self.value : value // ignore: cast_nullable_to_non_nullable
as String,unit: null == unit ? _self.unit : unit // ignore: cast_nullable_to_non_nullable
as MeasurementUnit,ingredient: freezed == ingredient ? _self.ingredient : ingredient // ignore: cast_nullable_to_non_nullable
as CommonIngredient?,segmentId: freezed == segmentId ? _self.segmentId : segmentId // ignore: cast_nullable_to_non_nullable
as int?,isSubmitting: null == isSubmitting ? _self.isSubmitting : isSubmitting // ignore: cast_nullable_to_non_nullable
as bool,isSubmitted: null == isSubmitted ? _self.isSubmitted : isSubmitted // ignore: cast_nullable_to_non_nullable
as bool,error: freezed == error ? _self.error : error // ignore: cast_nullable_to_non_nullable
as String?,
  ));
}


}

// dart format on
