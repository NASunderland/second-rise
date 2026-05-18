// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'timer_form_cubit.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// dart format off
T _$identity<T>(T value) => value;
/// @nodoc
mixin _$TimerFormState {

 String get label; Duration get duration; int? get segmentId; bool get isSubmitting; bool get isSubmitted; bool get isRunning; String? get error;
/// Create a copy of TimerFormState
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$TimerFormStateCopyWith<TimerFormState> get copyWith => _$TimerFormStateCopyWithImpl<TimerFormState>(this as TimerFormState, _$identity);



@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is TimerFormState&&(identical(other.label, label) || other.label == label)&&(identical(other.duration, duration) || other.duration == duration)&&(identical(other.segmentId, segmentId) || other.segmentId == segmentId)&&(identical(other.isSubmitting, isSubmitting) || other.isSubmitting == isSubmitting)&&(identical(other.isSubmitted, isSubmitted) || other.isSubmitted == isSubmitted)&&(identical(other.isRunning, isRunning) || other.isRunning == isRunning)&&(identical(other.error, error) || other.error == error));
}


@override
int get hashCode => Object.hash(runtimeType,label,duration,segmentId,isSubmitting,isSubmitted,isRunning,error);

@override
String toString() {
  return 'TimerFormState(label: $label, duration: $duration, segmentId: $segmentId, isSubmitting: $isSubmitting, isSubmitted: $isSubmitted, isRunning: $isRunning, error: $error)';
}


}

/// @nodoc
abstract mixin class $TimerFormStateCopyWith<$Res>  {
  factory $TimerFormStateCopyWith(TimerFormState value, $Res Function(TimerFormState) _then) = _$TimerFormStateCopyWithImpl;
@useResult
$Res call({
 String label, Duration duration, int? segmentId, bool isSubmitting, bool isSubmitted, bool isRunning, String? error
});




}
/// @nodoc
class _$TimerFormStateCopyWithImpl<$Res>
    implements $TimerFormStateCopyWith<$Res> {
  _$TimerFormStateCopyWithImpl(this._self, this._then);

  final TimerFormState _self;
  final $Res Function(TimerFormState) _then;

/// Create a copy of TimerFormState
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? label = null,Object? duration = null,Object? segmentId = freezed,Object? isSubmitting = null,Object? isSubmitted = null,Object? isRunning = null,Object? error = freezed,}) {
  return _then(_self.copyWith(
label: null == label ? _self.label : label // ignore: cast_nullable_to_non_nullable
as String,duration: null == duration ? _self.duration : duration // ignore: cast_nullable_to_non_nullable
as Duration,segmentId: freezed == segmentId ? _self.segmentId : segmentId // ignore: cast_nullable_to_non_nullable
as int?,isSubmitting: null == isSubmitting ? _self.isSubmitting : isSubmitting // ignore: cast_nullable_to_non_nullable
as bool,isSubmitted: null == isSubmitted ? _self.isSubmitted : isSubmitted // ignore: cast_nullable_to_non_nullable
as bool,isRunning: null == isRunning ? _self.isRunning : isRunning // ignore: cast_nullable_to_non_nullable
as bool,error: freezed == error ? _self.error : error // ignore: cast_nullable_to_non_nullable
as String?,
  ));
}

}


/// Adds pattern-matching-related methods to [TimerFormState].
extension TimerFormStatePatterns on TimerFormState {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _TimerFormState value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _TimerFormState() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _TimerFormState value)  $default,){
final _that = this;
switch (_that) {
case _TimerFormState():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _TimerFormState value)?  $default,){
final _that = this;
switch (_that) {
case _TimerFormState() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( String label,  Duration duration,  int? segmentId,  bool isSubmitting,  bool isSubmitted,  bool isRunning,  String? error)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _TimerFormState() when $default != null:
return $default(_that.label,_that.duration,_that.segmentId,_that.isSubmitting,_that.isSubmitted,_that.isRunning,_that.error);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( String label,  Duration duration,  int? segmentId,  bool isSubmitting,  bool isSubmitted,  bool isRunning,  String? error)  $default,) {final _that = this;
switch (_that) {
case _TimerFormState():
return $default(_that.label,_that.duration,_that.segmentId,_that.isSubmitting,_that.isSubmitted,_that.isRunning,_that.error);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( String label,  Duration duration,  int? segmentId,  bool isSubmitting,  bool isSubmitted,  bool isRunning,  String? error)?  $default,) {final _that = this;
switch (_that) {
case _TimerFormState() when $default != null:
return $default(_that.label,_that.duration,_that.segmentId,_that.isSubmitting,_that.isSubmitted,_that.isRunning,_that.error);case _:
  return null;

}
}

}

/// @nodoc


class _TimerFormState implements TimerFormState {
  const _TimerFormState({this.label = '', this.duration = Duration.zero, this.segmentId, this.isSubmitting = false, this.isSubmitted = false, this.isRunning = false, this.error});
  

@override@JsonKey() final  String label;
@override@JsonKey() final  Duration duration;
@override final  int? segmentId;
@override@JsonKey() final  bool isSubmitting;
@override@JsonKey() final  bool isSubmitted;
@override@JsonKey() final  bool isRunning;
@override final  String? error;

/// Create a copy of TimerFormState
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$TimerFormStateCopyWith<_TimerFormState> get copyWith => __$TimerFormStateCopyWithImpl<_TimerFormState>(this, _$identity);



@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is _TimerFormState&&(identical(other.label, label) || other.label == label)&&(identical(other.duration, duration) || other.duration == duration)&&(identical(other.segmentId, segmentId) || other.segmentId == segmentId)&&(identical(other.isSubmitting, isSubmitting) || other.isSubmitting == isSubmitting)&&(identical(other.isSubmitted, isSubmitted) || other.isSubmitted == isSubmitted)&&(identical(other.isRunning, isRunning) || other.isRunning == isRunning)&&(identical(other.error, error) || other.error == error));
}


@override
int get hashCode => Object.hash(runtimeType,label,duration,segmentId,isSubmitting,isSubmitted,isRunning,error);

@override
String toString() {
  return 'TimerFormState(label: $label, duration: $duration, segmentId: $segmentId, isSubmitting: $isSubmitting, isSubmitted: $isSubmitted, isRunning: $isRunning, error: $error)';
}


}

/// @nodoc
abstract mixin class _$TimerFormStateCopyWith<$Res> implements $TimerFormStateCopyWith<$Res> {
  factory _$TimerFormStateCopyWith(_TimerFormState value, $Res Function(_TimerFormState) _then) = __$TimerFormStateCopyWithImpl;
@override @useResult
$Res call({
 String label, Duration duration, int? segmentId, bool isSubmitting, bool isSubmitted, bool isRunning, String? error
});




}
/// @nodoc
class __$TimerFormStateCopyWithImpl<$Res>
    implements _$TimerFormStateCopyWith<$Res> {
  __$TimerFormStateCopyWithImpl(this._self, this._then);

  final _TimerFormState _self;
  final $Res Function(_TimerFormState) _then;

/// Create a copy of TimerFormState
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? label = null,Object? duration = null,Object? segmentId = freezed,Object? isSubmitting = null,Object? isSubmitted = null,Object? isRunning = null,Object? error = freezed,}) {
  return _then(_TimerFormState(
label: null == label ? _self.label : label // ignore: cast_nullable_to_non_nullable
as String,duration: null == duration ? _self.duration : duration // ignore: cast_nullable_to_non_nullable
as Duration,segmentId: freezed == segmentId ? _self.segmentId : segmentId // ignore: cast_nullable_to_non_nullable
as int?,isSubmitting: null == isSubmitting ? _self.isSubmitting : isSubmitting // ignore: cast_nullable_to_non_nullable
as bool,isSubmitted: null == isSubmitted ? _self.isSubmitted : isSubmitted // ignore: cast_nullable_to_non_nullable
as bool,isRunning: null == isRunning ? _self.isRunning : isRunning // ignore: cast_nullable_to_non_nullable
as bool,error: freezed == error ? _self.error : error // ignore: cast_nullable_to_non_nullable
as String?,
  ));
}


}

// dart format on
