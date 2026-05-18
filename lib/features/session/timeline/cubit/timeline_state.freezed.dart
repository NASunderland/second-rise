// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'timeline_state.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// dart format off
T _$identity<T>(T value) => value;
/// @nodoc
mixin _$TimelineState {





@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is TimelineState);
}


@override
int get hashCode => runtimeType.hashCode;

@override
String toString() {
  return 'TimelineState()';
}


}

/// @nodoc
class $TimelineStateCopyWith<$Res>  {
$TimelineStateCopyWith(TimelineState _, $Res Function(TimelineState) __);
}


/// Adds pattern-matching-related methods to [TimelineState].
extension TimelineStatePatterns on TimelineState {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>({TResult Function( TimelineLoading value)?  loading,TResult Function( TimelineLoaded value)?  loaded,required TResult orElse(),}){
final _that = this;
switch (_that) {
case TimelineLoading() when loading != null:
return loading(_that);case TimelineLoaded() when loaded != null:
return loaded(_that);case _:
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

@optionalTypeArgs TResult map<TResult extends Object?>({required TResult Function( TimelineLoading value)  loading,required TResult Function( TimelineLoaded value)  loaded,}){
final _that = this;
switch (_that) {
case TimelineLoading():
return loading(_that);case TimelineLoaded():
return loaded(_that);}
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>({TResult? Function( TimelineLoading value)?  loading,TResult? Function( TimelineLoaded value)?  loaded,}){
final _that = this;
switch (_that) {
case TimelineLoading() when loading != null:
return loading(_that);case TimelineLoaded() when loaded != null:
return loaded(_that);case _:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>({TResult Function()?  loading,TResult Function( List<SessionEvent>? events)?  loaded,required TResult orElse(),}) {final _that = this;
switch (_that) {
case TimelineLoading() when loading != null:
return loading();case TimelineLoaded() when loaded != null:
return loaded(_that.events);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>({required TResult Function()  loading,required TResult Function( List<SessionEvent>? events)  loaded,}) {final _that = this;
switch (_that) {
case TimelineLoading():
return loading();case TimelineLoaded():
return loaded(_that.events);}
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>({TResult? Function()?  loading,TResult? Function( List<SessionEvent>? events)?  loaded,}) {final _that = this;
switch (_that) {
case TimelineLoading() when loading != null:
return loading();case TimelineLoaded() when loaded != null:
return loaded(_that.events);case _:
  return null;

}
}

}

/// @nodoc


class TimelineLoading implements TimelineState {
   TimelineLoading();
  






@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is TimelineLoading);
}


@override
int get hashCode => runtimeType.hashCode;

@override
String toString() {
  return 'TimelineState.loading()';
}


}




/// @nodoc


class TimelineLoaded implements TimelineState {
   TimelineLoaded({final  List<SessionEvent>? events}): _events = events;
  

 final  List<SessionEvent>? _events;
 List<SessionEvent>? get events {
  final value = _events;
  if (value == null) return null;
  if (_events is EqualUnmodifiableListView) return _events;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableListView(value);
}


/// Create a copy of TimelineState
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$TimelineLoadedCopyWith<TimelineLoaded> get copyWith => _$TimelineLoadedCopyWithImpl<TimelineLoaded>(this, _$identity);



@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is TimelineLoaded&&const DeepCollectionEquality().equals(other._events, _events));
}


@override
int get hashCode => Object.hash(runtimeType,const DeepCollectionEquality().hash(_events));

@override
String toString() {
  return 'TimelineState.loaded(events: $events)';
}


}

/// @nodoc
abstract mixin class $TimelineLoadedCopyWith<$Res> implements $TimelineStateCopyWith<$Res> {
  factory $TimelineLoadedCopyWith(TimelineLoaded value, $Res Function(TimelineLoaded) _then) = _$TimelineLoadedCopyWithImpl;
@useResult
$Res call({
 List<SessionEvent>? events
});




}
/// @nodoc
class _$TimelineLoadedCopyWithImpl<$Res>
    implements $TimelineLoadedCopyWith<$Res> {
  _$TimelineLoadedCopyWithImpl(this._self, this._then);

  final TimelineLoaded _self;
  final $Res Function(TimelineLoaded) _then;

/// Create a copy of TimelineState
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') $Res call({Object? events = freezed,}) {
  return _then(TimelineLoaded(
events: freezed == events ? _self._events : events // ignore: cast_nullable_to_non_nullable
as List<SessionEvent>?,
  ));
}


}

// dart format on
