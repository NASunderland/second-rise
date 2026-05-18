// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'timer_bloc.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// dart format off
T _$identity<T>(T value) => value;
/// @nodoc
mixin _$TimerEvent {





@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is TimerEvent);
}


@override
int get hashCode => runtimeType.hashCode;

@override
String toString() {
  return 'TimerEvent()';
}


}

/// @nodoc
class $TimerEventCopyWith<$Res>  {
$TimerEventCopyWith(TimerEvent _, $Res Function(TimerEvent) __);
}


/// Adds pattern-matching-related methods to [TimerEvent].
extension TimerEventPatterns on TimerEvent {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>({TResult Function( _TimerStarted value)?  started,TResult Function( _TimerPaused value)?  paused,TResult Function( _TimerResumed value)?  resumed,TResult Function( _TimerReset value)?  reset,TResult Function( _TimerRemoved value)?  removed,TResult Function( _TimerTicked value)?  ticked,required TResult orElse(),}){
final _that = this;
switch (_that) {
case _TimerStarted() when started != null:
return started(_that);case _TimerPaused() when paused != null:
return paused(_that);case _TimerResumed() when resumed != null:
return resumed(_that);case _TimerReset() when reset != null:
return reset(_that);case _TimerRemoved() when removed != null:
return removed(_that);case _TimerTicked() when ticked != null:
return ticked(_that);case _:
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

@optionalTypeArgs TResult map<TResult extends Object?>({required TResult Function( _TimerStarted value)  started,required TResult Function( _TimerPaused value)  paused,required TResult Function( _TimerResumed value)  resumed,required TResult Function( _TimerReset value)  reset,required TResult Function( _TimerRemoved value)  removed,required TResult Function( _TimerTicked value)  ticked,}){
final _that = this;
switch (_that) {
case _TimerStarted():
return started(_that);case _TimerPaused():
return paused(_that);case _TimerResumed():
return resumed(_that);case _TimerReset():
return reset(_that);case _TimerRemoved():
return removed(_that);case _TimerTicked():
return ticked(_that);case _:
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>({TResult? Function( _TimerStarted value)?  started,TResult? Function( _TimerPaused value)?  paused,TResult? Function( _TimerResumed value)?  resumed,TResult? Function( _TimerReset value)?  reset,TResult? Function( _TimerRemoved value)?  removed,TResult? Function( _TimerTicked value)?  ticked,}){
final _that = this;
switch (_that) {
case _TimerStarted() when started != null:
return started(_that);case _TimerPaused() when paused != null:
return paused(_that);case _TimerResumed() when resumed != null:
return resumed(_that);case _TimerReset() when reset != null:
return reset(_that);case _TimerRemoved() when removed != null:
return removed(_that);case _TimerTicked() when ticked != null:
return ticked(_that);case _:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>({TResult Function()?  started,TResult Function()?  paused,TResult Function()?  resumed,TResult Function()?  reset,TResult Function()?  removed,TResult Function( int duration)?  ticked,required TResult orElse(),}) {final _that = this;
switch (_that) {
case _TimerStarted() when started != null:
return started();case _TimerPaused() when paused != null:
return paused();case _TimerResumed() when resumed != null:
return resumed();case _TimerReset() when reset != null:
return reset();case _TimerRemoved() when removed != null:
return removed();case _TimerTicked() when ticked != null:
return ticked(_that.duration);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>({required TResult Function()  started,required TResult Function()  paused,required TResult Function()  resumed,required TResult Function()  reset,required TResult Function()  removed,required TResult Function( int duration)  ticked,}) {final _that = this;
switch (_that) {
case _TimerStarted():
return started();case _TimerPaused():
return paused();case _TimerResumed():
return resumed();case _TimerReset():
return reset();case _TimerRemoved():
return removed();case _TimerTicked():
return ticked(_that.duration);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>({TResult? Function()?  started,TResult? Function()?  paused,TResult? Function()?  resumed,TResult? Function()?  reset,TResult? Function()?  removed,TResult? Function( int duration)?  ticked,}) {final _that = this;
switch (_that) {
case _TimerStarted() when started != null:
return started();case _TimerPaused() when paused != null:
return paused();case _TimerResumed() when resumed != null:
return resumed();case _TimerReset() when reset != null:
return reset();case _TimerRemoved() when removed != null:
return removed();case _TimerTicked() when ticked != null:
return ticked(_that.duration);case _:
  return null;

}
}

}

/// @nodoc


class _TimerStarted implements TimerEvent {
  const _TimerStarted();
  






@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is _TimerStarted);
}


@override
int get hashCode => runtimeType.hashCode;

@override
String toString() {
  return 'TimerEvent.started()';
}


}




/// @nodoc


class _TimerPaused implements TimerEvent {
  const _TimerPaused();
  






@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is _TimerPaused);
}


@override
int get hashCode => runtimeType.hashCode;

@override
String toString() {
  return 'TimerEvent.paused()';
}


}




/// @nodoc


class _TimerResumed implements TimerEvent {
  const _TimerResumed();
  






@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is _TimerResumed);
}


@override
int get hashCode => runtimeType.hashCode;

@override
String toString() {
  return 'TimerEvent.resumed()';
}


}




/// @nodoc


class _TimerReset implements TimerEvent {
  const _TimerReset();
  






@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is _TimerReset);
}


@override
int get hashCode => runtimeType.hashCode;

@override
String toString() {
  return 'TimerEvent.reset()';
}


}




/// @nodoc


class _TimerRemoved implements TimerEvent {
  const _TimerRemoved();
  






@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is _TimerRemoved);
}


@override
int get hashCode => runtimeType.hashCode;

@override
String toString() {
  return 'TimerEvent.removed()';
}


}




/// @nodoc


class _TimerTicked implements TimerEvent {
  const _TimerTicked({required this.duration});
  

 final  int duration;

/// Create a copy of TimerEvent
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$TimerTickedCopyWith<_TimerTicked> get copyWith => __$TimerTickedCopyWithImpl<_TimerTicked>(this, _$identity);



@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is _TimerTicked&&(identical(other.duration, duration) || other.duration == duration));
}


@override
int get hashCode => Object.hash(runtimeType,duration);

@override
String toString() {
  return 'TimerEvent.ticked(duration: $duration)';
}


}

/// @nodoc
abstract mixin class _$TimerTickedCopyWith<$Res> implements $TimerEventCopyWith<$Res> {
  factory _$TimerTickedCopyWith(_TimerTicked value, $Res Function(_TimerTicked) _then) = __$TimerTickedCopyWithImpl;
@useResult
$Res call({
 int duration
});




}
/// @nodoc
class __$TimerTickedCopyWithImpl<$Res>
    implements _$TimerTickedCopyWith<$Res> {
  __$TimerTickedCopyWithImpl(this._self, this._then);

  final _TimerTicked _self;
  final $Res Function(_TimerTicked) _then;

/// Create a copy of TimerEvent
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') $Res call({Object? duration = null,}) {
  return _then(_TimerTicked(
duration: null == duration ? _self.duration : duration // ignore: cast_nullable_to_non_nullable
as int,
  ));
}


}

/// @nodoc
mixin _$TimerState {





@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is TimerState);
}


@override
int get hashCode => runtimeType.hashCode;



}

/// @nodoc
class $TimerStateCopyWith<$Res>  {
$TimerStateCopyWith(TimerState _, $Res Function(TimerState) __);
}


/// Adds pattern-matching-related methods to [TimerState].
extension TimerStatePatterns on TimerState {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>({TResult Function( TimerInitial value)?  initial,TResult Function( TimerRunPause value)?  runPause,TResult Function( TimerRunInProgress value)?  runInProgress,TResult Function( TimerRunComplete value)?  runComplete,TResult Function( TimerRemoved value)?  removed,required TResult orElse(),}){
final _that = this;
switch (_that) {
case TimerInitial() when initial != null:
return initial(_that);case TimerRunPause() when runPause != null:
return runPause(_that);case TimerRunInProgress() when runInProgress != null:
return runInProgress(_that);case TimerRunComplete() when runComplete != null:
return runComplete(_that);case TimerRemoved() when removed != null:
return removed(_that);case _:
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

@optionalTypeArgs TResult map<TResult extends Object?>({required TResult Function( TimerInitial value)  initial,required TResult Function( TimerRunPause value)  runPause,required TResult Function( TimerRunInProgress value)  runInProgress,required TResult Function( TimerRunComplete value)  runComplete,required TResult Function( TimerRemoved value)  removed,}){
final _that = this;
switch (_that) {
case TimerInitial():
return initial(_that);case TimerRunPause():
return runPause(_that);case TimerRunInProgress():
return runInProgress(_that);case TimerRunComplete():
return runComplete(_that);case TimerRemoved():
return removed(_that);}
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>({TResult? Function( TimerInitial value)?  initial,TResult? Function( TimerRunPause value)?  runPause,TResult? Function( TimerRunInProgress value)?  runInProgress,TResult? Function( TimerRunComplete value)?  runComplete,TResult? Function( TimerRemoved value)?  removed,}){
final _that = this;
switch (_that) {
case TimerInitial() when initial != null:
return initial(_that);case TimerRunPause() when runPause != null:
return runPause(_that);case TimerRunInProgress() when runInProgress != null:
return runInProgress(_that);case TimerRunComplete() when runComplete != null:
return runComplete(_that);case TimerRemoved() when removed != null:
return removed(_that);case _:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>({TResult Function( TimerData data)?  initial,TResult Function( Duration data)?  runPause,TResult Function( Duration duration)?  runInProgress,TResult Function()?  runComplete,TResult Function()?  removed,required TResult orElse(),}) {final _that = this;
switch (_that) {
case TimerInitial() when initial != null:
return initial(_that.data);case TimerRunPause() when runPause != null:
return runPause(_that.data);case TimerRunInProgress() when runInProgress != null:
return runInProgress(_that.duration);case TimerRunComplete() when runComplete != null:
return runComplete();case TimerRemoved() when removed != null:
return removed();case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>({required TResult Function( TimerData data)  initial,required TResult Function( Duration data)  runPause,required TResult Function( Duration duration)  runInProgress,required TResult Function()  runComplete,required TResult Function()  removed,}) {final _that = this;
switch (_that) {
case TimerInitial():
return initial(_that.data);case TimerRunPause():
return runPause(_that.data);case TimerRunInProgress():
return runInProgress(_that.duration);case TimerRunComplete():
return runComplete();case TimerRemoved():
return removed();}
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>({TResult? Function( TimerData data)?  initial,TResult? Function( Duration data)?  runPause,TResult? Function( Duration duration)?  runInProgress,TResult? Function()?  runComplete,TResult? Function()?  removed,}) {final _that = this;
switch (_that) {
case TimerInitial() when initial != null:
return initial(_that.data);case TimerRunPause() when runPause != null:
return runPause(_that.data);case TimerRunInProgress() when runInProgress != null:
return runInProgress(_that.duration);case TimerRunComplete() when runComplete != null:
return runComplete();case TimerRemoved() when removed != null:
return removed();case _:
  return null;

}
}

}

/// @nodoc


class TimerInitial implements TimerState {
  const TimerInitial({required this.data});
  

 final  TimerData data;

/// Create a copy of TimerState
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$TimerInitialCopyWith<TimerInitial> get copyWith => _$TimerInitialCopyWithImpl<TimerInitial>(this, _$identity);



@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is TimerInitial&&const DeepCollectionEquality().equals(other.data, data));
}


@override
int get hashCode => Object.hash(runtimeType,const DeepCollectionEquality().hash(data));



}

/// @nodoc
abstract mixin class $TimerInitialCopyWith<$Res> implements $TimerStateCopyWith<$Res> {
  factory $TimerInitialCopyWith(TimerInitial value, $Res Function(TimerInitial) _then) = _$TimerInitialCopyWithImpl;
@useResult
$Res call({
 TimerData data
});




}
/// @nodoc
class _$TimerInitialCopyWithImpl<$Res>
    implements $TimerInitialCopyWith<$Res> {
  _$TimerInitialCopyWithImpl(this._self, this._then);

  final TimerInitial _self;
  final $Res Function(TimerInitial) _then;

/// Create a copy of TimerState
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') $Res call({Object? data = freezed,}) {
  return _then(TimerInitial(
data: freezed == data ? _self.data : data // ignore: cast_nullable_to_non_nullable
as TimerData,
  ));
}


}

/// @nodoc


class TimerRunPause implements TimerState {
  const TimerRunPause({required this.data});
  

 final  Duration data;

/// Create a copy of TimerState
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$TimerRunPauseCopyWith<TimerRunPause> get copyWith => _$TimerRunPauseCopyWithImpl<TimerRunPause>(this, _$identity);



@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is TimerRunPause&&(identical(other.data, data) || other.data == data));
}


@override
int get hashCode => Object.hash(runtimeType,data);



}

/// @nodoc
abstract mixin class $TimerRunPauseCopyWith<$Res> implements $TimerStateCopyWith<$Res> {
  factory $TimerRunPauseCopyWith(TimerRunPause value, $Res Function(TimerRunPause) _then) = _$TimerRunPauseCopyWithImpl;
@useResult
$Res call({
 Duration data
});




}
/// @nodoc
class _$TimerRunPauseCopyWithImpl<$Res>
    implements $TimerRunPauseCopyWith<$Res> {
  _$TimerRunPauseCopyWithImpl(this._self, this._then);

  final TimerRunPause _self;
  final $Res Function(TimerRunPause) _then;

/// Create a copy of TimerState
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') $Res call({Object? data = null,}) {
  return _then(TimerRunPause(
data: null == data ? _self.data : data // ignore: cast_nullable_to_non_nullable
as Duration,
  ));
}


}

/// @nodoc


class TimerRunInProgress implements TimerState {
  const TimerRunInProgress({required this.duration});
  

 final  Duration duration;

/// Create a copy of TimerState
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$TimerRunInProgressCopyWith<TimerRunInProgress> get copyWith => _$TimerRunInProgressCopyWithImpl<TimerRunInProgress>(this, _$identity);



@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is TimerRunInProgress&&(identical(other.duration, duration) || other.duration == duration));
}


@override
int get hashCode => Object.hash(runtimeType,duration);



}

/// @nodoc
abstract mixin class $TimerRunInProgressCopyWith<$Res> implements $TimerStateCopyWith<$Res> {
  factory $TimerRunInProgressCopyWith(TimerRunInProgress value, $Res Function(TimerRunInProgress) _then) = _$TimerRunInProgressCopyWithImpl;
@useResult
$Res call({
 Duration duration
});




}
/// @nodoc
class _$TimerRunInProgressCopyWithImpl<$Res>
    implements $TimerRunInProgressCopyWith<$Res> {
  _$TimerRunInProgressCopyWithImpl(this._self, this._then);

  final TimerRunInProgress _self;
  final $Res Function(TimerRunInProgress) _then;

/// Create a copy of TimerState
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') $Res call({Object? duration = null,}) {
  return _then(TimerRunInProgress(
duration: null == duration ? _self.duration : duration // ignore: cast_nullable_to_non_nullable
as Duration,
  ));
}


}

/// @nodoc


class TimerRunComplete implements TimerState {
  const TimerRunComplete();
  






@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is TimerRunComplete);
}


@override
int get hashCode => runtimeType.hashCode;



}




/// @nodoc


class TimerRemoved implements TimerState {
  const TimerRemoved();
  






@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is TimerRemoved);
}


@override
int get hashCode => runtimeType.hashCode;



}




// dart format on
