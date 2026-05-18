// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'note_form_cubit.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// dart format off
T _$identity<T>(T value) => value;
/// @nodoc
mixin _$NoteFormState {

 String get label; String get value; int? get segmentId; bool get isSubmitting; bool get isSubmitted; String? get error;
/// Create a copy of NoteFormState
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$NoteFormStateCopyWith<NoteFormState> get copyWith => _$NoteFormStateCopyWithImpl<NoteFormState>(this as NoteFormState, _$identity);



@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is NoteFormState&&(identical(other.label, label) || other.label == label)&&(identical(other.value, value) || other.value == value)&&(identical(other.segmentId, segmentId) || other.segmentId == segmentId)&&(identical(other.isSubmitting, isSubmitting) || other.isSubmitting == isSubmitting)&&(identical(other.isSubmitted, isSubmitted) || other.isSubmitted == isSubmitted)&&(identical(other.error, error) || other.error == error));
}


@override
int get hashCode => Object.hash(runtimeType,label,value,segmentId,isSubmitting,isSubmitted,error);

@override
String toString() {
  return 'NoteFormState(label: $label, value: $value, segmentId: $segmentId, isSubmitting: $isSubmitting, isSubmitted: $isSubmitted, error: $error)';
}


}

/// @nodoc
abstract mixin class $NoteFormStateCopyWith<$Res>  {
  factory $NoteFormStateCopyWith(NoteFormState value, $Res Function(NoteFormState) _then) = _$NoteFormStateCopyWithImpl;
@useResult
$Res call({
 String label, String value, int? segmentId, bool isSubmitting, bool isSubmitted, String? error
});




}
/// @nodoc
class _$NoteFormStateCopyWithImpl<$Res>
    implements $NoteFormStateCopyWith<$Res> {
  _$NoteFormStateCopyWithImpl(this._self, this._then);

  final NoteFormState _self;
  final $Res Function(NoteFormState) _then;

/// Create a copy of NoteFormState
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? label = null,Object? value = null,Object? segmentId = freezed,Object? isSubmitting = null,Object? isSubmitted = null,Object? error = freezed,}) {
  return _then(_self.copyWith(
label: null == label ? _self.label : label // ignore: cast_nullable_to_non_nullable
as String,value: null == value ? _self.value : value // ignore: cast_nullable_to_non_nullable
as String,segmentId: freezed == segmentId ? _self.segmentId : segmentId // ignore: cast_nullable_to_non_nullable
as int?,isSubmitting: null == isSubmitting ? _self.isSubmitting : isSubmitting // ignore: cast_nullable_to_non_nullable
as bool,isSubmitted: null == isSubmitted ? _self.isSubmitted : isSubmitted // ignore: cast_nullable_to_non_nullable
as bool,error: freezed == error ? _self.error : error // ignore: cast_nullable_to_non_nullable
as String?,
  ));
}

}


/// Adds pattern-matching-related methods to [NoteFormState].
extension NoteFormStatePatterns on NoteFormState {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _NoteFormState value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _NoteFormState() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _NoteFormState value)  $default,){
final _that = this;
switch (_that) {
case _NoteFormState():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _NoteFormState value)?  $default,){
final _that = this;
switch (_that) {
case _NoteFormState() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( String label,  String value,  int? segmentId,  bool isSubmitting,  bool isSubmitted,  String? error)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _NoteFormState() when $default != null:
return $default(_that.label,_that.value,_that.segmentId,_that.isSubmitting,_that.isSubmitted,_that.error);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( String label,  String value,  int? segmentId,  bool isSubmitting,  bool isSubmitted,  String? error)  $default,) {final _that = this;
switch (_that) {
case _NoteFormState():
return $default(_that.label,_that.value,_that.segmentId,_that.isSubmitting,_that.isSubmitted,_that.error);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( String label,  String value,  int? segmentId,  bool isSubmitting,  bool isSubmitted,  String? error)?  $default,) {final _that = this;
switch (_that) {
case _NoteFormState() when $default != null:
return $default(_that.label,_that.value,_that.segmentId,_that.isSubmitting,_that.isSubmitted,_that.error);case _:
  return null;

}
}

}

/// @nodoc


class _NoteFormState implements NoteFormState {
  const _NoteFormState({this.label = '', this.value = '', this.segmentId, this.isSubmitting = false, this.isSubmitted = false, this.error});
  

@override@JsonKey() final  String label;
@override@JsonKey() final  String value;
@override final  int? segmentId;
@override@JsonKey() final  bool isSubmitting;
@override@JsonKey() final  bool isSubmitted;
@override final  String? error;

/// Create a copy of NoteFormState
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$NoteFormStateCopyWith<_NoteFormState> get copyWith => __$NoteFormStateCopyWithImpl<_NoteFormState>(this, _$identity);



@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is _NoteFormState&&(identical(other.label, label) || other.label == label)&&(identical(other.value, value) || other.value == value)&&(identical(other.segmentId, segmentId) || other.segmentId == segmentId)&&(identical(other.isSubmitting, isSubmitting) || other.isSubmitting == isSubmitting)&&(identical(other.isSubmitted, isSubmitted) || other.isSubmitted == isSubmitted)&&(identical(other.error, error) || other.error == error));
}


@override
int get hashCode => Object.hash(runtimeType,label,value,segmentId,isSubmitting,isSubmitted,error);

@override
String toString() {
  return 'NoteFormState(label: $label, value: $value, segmentId: $segmentId, isSubmitting: $isSubmitting, isSubmitted: $isSubmitted, error: $error)';
}


}

/// @nodoc
abstract mixin class _$NoteFormStateCopyWith<$Res> implements $NoteFormStateCopyWith<$Res> {
  factory _$NoteFormStateCopyWith(_NoteFormState value, $Res Function(_NoteFormState) _then) = __$NoteFormStateCopyWithImpl;
@override @useResult
$Res call({
 String label, String value, int? segmentId, bool isSubmitting, bool isSubmitted, String? error
});




}
/// @nodoc
class __$NoteFormStateCopyWithImpl<$Res>
    implements _$NoteFormStateCopyWith<$Res> {
  __$NoteFormStateCopyWithImpl(this._self, this._then);

  final _NoteFormState _self;
  final $Res Function(_NoteFormState) _then;

/// Create a copy of NoteFormState
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? label = null,Object? value = null,Object? segmentId = freezed,Object? isSubmitting = null,Object? isSubmitted = null,Object? error = freezed,}) {
  return _then(_NoteFormState(
label: null == label ? _self.label : label // ignore: cast_nullable_to_non_nullable
as String,value: null == value ? _self.value : value // ignore: cast_nullable_to_non_nullable
as String,segmentId: freezed == segmentId ? _self.segmentId : segmentId // ignore: cast_nullable_to_non_nullable
as int?,isSubmitting: null == isSubmitting ? _self.isSubmitting : isSubmitting // ignore: cast_nullable_to_non_nullable
as bool,isSubmitted: null == isSubmitted ? _self.isSubmitted : isSubmitted // ignore: cast_nullable_to_non_nullable
as bool,error: freezed == error ? _self.error : error // ignore: cast_nullable_to_non_nullable
as String?,
  ));
}


}

// dart format on
