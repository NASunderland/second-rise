// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'stage_bloc.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// dart format off
T _$identity<T>(T value) => value;
/// @nodoc
mixin _$StageEvent {





@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is StageEvent);
}


@override
int get hashCode => runtimeType.hashCode;

@override
String toString() {
  return 'StageEvent()';
}


}




/// Adds pattern-matching-related methods to [StageEvent].
extension StageEventPatterns on StageEvent {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>({TResult Function( _Started value)?  started,TResult Function( _SegmentSelected value)?  segmentSelected,TResult Function( _SelectionCleared value)?  selectionCleared,TResult Function( _SegmentDeleted value)?  segmentDeleted,required TResult orElse(),}){
final _that = this;
switch (_that) {
case _Started() when started != null:
return started(_that);case _SegmentSelected() when segmentSelected != null:
return segmentSelected(_that);case _SelectionCleared() when selectionCleared != null:
return selectionCleared(_that);case _SegmentDeleted() when segmentDeleted != null:
return segmentDeleted(_that);case _:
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

@optionalTypeArgs TResult map<TResult extends Object?>({required TResult Function( _Started value)  started,required TResult Function( _SegmentSelected value)  segmentSelected,required TResult Function( _SelectionCleared value)  selectionCleared,required TResult Function( _SegmentDeleted value)  segmentDeleted,}){
final _that = this;
switch (_that) {
case _Started():
return started(_that);case _SegmentSelected():
return segmentSelected(_that);case _SelectionCleared():
return selectionCleared(_that);case _SegmentDeleted():
return segmentDeleted(_that);}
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>({TResult? Function( _Started value)?  started,TResult? Function( _SegmentSelected value)?  segmentSelected,TResult? Function( _SelectionCleared value)?  selectionCleared,TResult? Function( _SegmentDeleted value)?  segmentDeleted,}){
final _that = this;
switch (_that) {
case _Started() when started != null:
return started(_that);case _SegmentSelected() when segmentSelected != null:
return segmentSelected(_that);case _SelectionCleared() when selectionCleared != null:
return selectionCleared(_that);case _SegmentDeleted() when segmentDeleted != null:
return segmentDeleted(_that);case _:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>({TResult Function()?  started,TResult Function( SegmentData segment)?  segmentSelected,TResult Function()?  selectionCleared,TResult Function( int segmentId)?  segmentDeleted,required TResult orElse(),}) {final _that = this;
switch (_that) {
case _Started() when started != null:
return started();case _SegmentSelected() when segmentSelected != null:
return segmentSelected(_that.segment);case _SelectionCleared() when selectionCleared != null:
return selectionCleared();case _SegmentDeleted() when segmentDeleted != null:
return segmentDeleted(_that.segmentId);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>({required TResult Function()  started,required TResult Function( SegmentData segment)  segmentSelected,required TResult Function()  selectionCleared,required TResult Function( int segmentId)  segmentDeleted,}) {final _that = this;
switch (_that) {
case _Started():
return started();case _SegmentSelected():
return segmentSelected(_that.segment);case _SelectionCleared():
return selectionCleared();case _SegmentDeleted():
return segmentDeleted(_that.segmentId);}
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>({TResult? Function()?  started,TResult? Function( SegmentData segment)?  segmentSelected,TResult? Function()?  selectionCleared,TResult? Function( int segmentId)?  segmentDeleted,}) {final _that = this;
switch (_that) {
case _Started() when started != null:
return started();case _SegmentSelected() when segmentSelected != null:
return segmentSelected(_that.segment);case _SelectionCleared() when selectionCleared != null:
return selectionCleared();case _SegmentDeleted() when segmentDeleted != null:
return segmentDeleted(_that.segmentId);case _:
  return null;

}
}

}

/// @nodoc


class _Started extends StageEvent {
  const _Started(): super._();
  






@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is _Started);
}


@override
int get hashCode => runtimeType.hashCode;

@override
String toString() {
  return 'StageEvent.started()';
}


}




/// @nodoc


class _SegmentSelected extends StageEvent {
  const _SegmentSelected(this.segment): super._();
  

 final  SegmentData segment;




@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is _SegmentSelected&&(identical(other.segment, segment) || other.segment == segment));
}


@override
int get hashCode => Object.hash(runtimeType,segment);

@override
String toString() {
  return 'StageEvent.segmentSelected(segment: $segment)';
}


}




/// @nodoc


class _SelectionCleared extends StageEvent {
  const _SelectionCleared(): super._();
  






@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is _SelectionCleared);
}


@override
int get hashCode => runtimeType.hashCode;

@override
String toString() {
  return 'StageEvent.selectionCleared()';
}


}




/// @nodoc


class _SegmentDeleted extends StageEvent {
  const _SegmentDeleted(this.segmentId): super._();
  

 final  int segmentId;




@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is _SegmentDeleted&&(identical(other.segmentId, segmentId) || other.segmentId == segmentId));
}


@override
int get hashCode => Object.hash(runtimeType,segmentId);

@override
String toString() {
  return 'StageEvent.segmentDeleted(segmentId: $segmentId)';
}


}




/// @nodoc
mixin _$StageState {





@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is StageState);
}


@override
int get hashCode => runtimeType.hashCode;

@override
String toString() {
  return 'StageState()';
}


}

/// @nodoc
class $StageStateCopyWith<$Res>  {
$StageStateCopyWith(StageState _, $Res Function(StageState) __);
}


/// Adds pattern-matching-related methods to [StageState].
extension StageStatePatterns on StageState {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>({TResult Function( _Loading value)?  loading,TResult Function( StageStateLoaded value)?  loaded,TResult Function( _Error value)?  error,required TResult orElse(),}){
final _that = this;
switch (_that) {
case _Loading() when loading != null:
return loading(_that);case StageStateLoaded() when loaded != null:
return loaded(_that);case _Error() when error != null:
return error(_that);case _:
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

@optionalTypeArgs TResult map<TResult extends Object?>({required TResult Function( _Loading value)  loading,required TResult Function( StageStateLoaded value)  loaded,required TResult Function( _Error value)  error,}){
final _that = this;
switch (_that) {
case _Loading():
return loading(_that);case StageStateLoaded():
return loaded(_that);case _Error():
return error(_that);}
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>({TResult? Function( _Loading value)?  loading,TResult? Function( StageStateLoaded value)?  loaded,TResult? Function( _Error value)?  error,}){
final _that = this;
switch (_that) {
case _Loading() when loading != null:
return loading(_that);case StageStateLoaded() when loaded != null:
return loaded(_that);case _Error() when error != null:
return error(_that);case _:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>({TResult Function()?  loading,TResult Function( List<SegmentData> segments,  SelectedSegment? selected)?  loaded,TResult Function( String message)?  error,required TResult orElse(),}) {final _that = this;
switch (_that) {
case _Loading() when loading != null:
return loading();case StageStateLoaded() when loaded != null:
return loaded(_that.segments,_that.selected);case _Error() when error != null:
return error(_that.message);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>({required TResult Function()  loading,required TResult Function( List<SegmentData> segments,  SelectedSegment? selected)  loaded,required TResult Function( String message)  error,}) {final _that = this;
switch (_that) {
case _Loading():
return loading();case StageStateLoaded():
return loaded(_that.segments,_that.selected);case _Error():
return error(_that.message);}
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>({TResult? Function()?  loading,TResult? Function( List<SegmentData> segments,  SelectedSegment? selected)?  loaded,TResult? Function( String message)?  error,}) {final _that = this;
switch (_that) {
case _Loading() when loading != null:
return loading();case StageStateLoaded() when loaded != null:
return loaded(_that.segments,_that.selected);case _Error() when error != null:
return error(_that.message);case _:
  return null;

}
}

}

/// @nodoc


class _Loading extends StageState {
  const _Loading(): super._();
  






@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is _Loading);
}


@override
int get hashCode => runtimeType.hashCode;

@override
String toString() {
  return 'StageState.loading()';
}


}




/// @nodoc


class StageStateLoaded extends StageState {
  const StageStateLoaded({required final  List<SegmentData> segments, this.selected}): _segments = segments,super._();
  

 final  List<SegmentData> _segments;
 List<SegmentData> get segments {
  if (_segments is EqualUnmodifiableListView) return _segments;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableListView(_segments);
}

 final  SelectedSegment? selected;

/// Create a copy of StageState
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$StageStateLoadedCopyWith<StageStateLoaded> get copyWith => _$StageStateLoadedCopyWithImpl<StageStateLoaded>(this, _$identity);



@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is StageStateLoaded&&const DeepCollectionEquality().equals(other._segments, _segments)&&(identical(other.selected, selected) || other.selected == selected));
}


@override
int get hashCode => Object.hash(runtimeType,const DeepCollectionEquality().hash(_segments),selected);

@override
String toString() {
  return 'StageState.loaded(segments: $segments, selected: $selected)';
}


}

/// @nodoc
abstract mixin class $StageStateLoadedCopyWith<$Res> implements $StageStateCopyWith<$Res> {
  factory $StageStateLoadedCopyWith(StageStateLoaded value, $Res Function(StageStateLoaded) _then) = _$StageStateLoadedCopyWithImpl;
@useResult
$Res call({
 List<SegmentData> segments, SelectedSegment? selected
});




}
/// @nodoc
class _$StageStateLoadedCopyWithImpl<$Res>
    implements $StageStateLoadedCopyWith<$Res> {
  _$StageStateLoadedCopyWithImpl(this._self, this._then);

  final StageStateLoaded _self;
  final $Res Function(StageStateLoaded) _then;

/// Create a copy of StageState
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') $Res call({Object? segments = null,Object? selected = freezed,}) {
  return _then(StageStateLoaded(
segments: null == segments ? _self._segments : segments // ignore: cast_nullable_to_non_nullable
as List<SegmentData>,selected: freezed == selected ? _self.selected : selected // ignore: cast_nullable_to_non_nullable
as SelectedSegment?,
  ));
}


}

/// @nodoc


class _Error extends StageState {
  const _Error(this.message): super._();
  

 final  String message;

/// Create a copy of StageState
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$ErrorCopyWith<_Error> get copyWith => __$ErrorCopyWithImpl<_Error>(this, _$identity);



@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is _Error&&(identical(other.message, message) || other.message == message));
}


@override
int get hashCode => Object.hash(runtimeType,message);

@override
String toString() {
  return 'StageState.error(message: $message)';
}


}

/// @nodoc
abstract mixin class _$ErrorCopyWith<$Res> implements $StageStateCopyWith<$Res> {
  factory _$ErrorCopyWith(_Error value, $Res Function(_Error) _then) = __$ErrorCopyWithImpl;
@useResult
$Res call({
 String message
});




}
/// @nodoc
class __$ErrorCopyWithImpl<$Res>
    implements _$ErrorCopyWith<$Res> {
  __$ErrorCopyWithImpl(this._self, this._then);

  final _Error _self;
  final $Res Function(_Error) _then;

/// Create a copy of StageState
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') $Res call({Object? message = null,}) {
  return _then(_Error(
null == message ? _self.message : message // ignore: cast_nullable_to_non_nullable
as String,
  ));
}


}

// dart format on
