// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'session_bloc.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// dart format off
T _$identity<T>(T value) => value;
/// @nodoc
mixin _$SessionEvent {

 String get id;
/// Create a copy of SessionEvent
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$SessionEventCopyWith<SessionEvent> get copyWith => _$SessionEventCopyWithImpl<SessionEvent>(this as SessionEvent, _$identity);



@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is SessionEvent&&(identical(other.id, id) || other.id == id));
}


@override
int get hashCode => Object.hash(runtimeType,id);

@override
String toString() {
  return 'SessionEvent(id: $id)';
}


}

/// @nodoc
abstract mixin class $SessionEventCopyWith<$Res>  {
  factory $SessionEventCopyWith(SessionEvent value, $Res Function(SessionEvent) _then) = _$SessionEventCopyWithImpl;
@useResult
$Res call({
 String id
});




}
/// @nodoc
class _$SessionEventCopyWithImpl<$Res>
    implements $SessionEventCopyWith<$Res> {
  _$SessionEventCopyWithImpl(this._self, this._then);

  final SessionEvent _self;
  final $Res Function(SessionEvent) _then;

/// Create a copy of SessionEvent
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? id = null,}) {
  return _then(_self.copyWith(
id: null == id ? _self.id : id // ignore: cast_nullable_to_non_nullable
as String,
  ));
}

}


/// Adds pattern-matching-related methods to [SessionEvent].
extension SessionEventPatterns on SessionEvent {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>({TResult Function( _WatchSession value)?  watchSession,TResult Function( _WatchStage value)?  watchStage,TResult Function( _CompleteStage value)?  completeStage,TResult Function( _RollbackStage value)?  rollbackStage,required TResult orElse(),}){
final _that = this;
switch (_that) {
case _WatchSession() when watchSession != null:
return watchSession(_that);case _WatchStage() when watchStage != null:
return watchStage(_that);case _CompleteStage() when completeStage != null:
return completeStage(_that);case _RollbackStage() when rollbackStage != null:
return rollbackStage(_that);case _:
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

@optionalTypeArgs TResult map<TResult extends Object?>({required TResult Function( _WatchSession value)  watchSession,required TResult Function( _WatchStage value)  watchStage,required TResult Function( _CompleteStage value)  completeStage,required TResult Function( _RollbackStage value)  rollbackStage,}){
final _that = this;
switch (_that) {
case _WatchSession():
return watchSession(_that);case _WatchStage():
return watchStage(_that);case _CompleteStage():
return completeStage(_that);case _RollbackStage():
return rollbackStage(_that);case _:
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>({TResult? Function( _WatchSession value)?  watchSession,TResult? Function( _WatchStage value)?  watchStage,TResult? Function( _CompleteStage value)?  completeStage,TResult? Function( _RollbackStage value)?  rollbackStage,}){
final _that = this;
switch (_that) {
case _WatchSession() when watchSession != null:
return watchSession(_that);case _WatchStage() when watchStage != null:
return watchStage(_that);case _CompleteStage() when completeStage != null:
return completeStage(_that);case _RollbackStage() when rollbackStage != null:
return rollbackStage(_that);case _:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>({TResult Function( String id)?  watchSession,TResult Function( String id)?  watchStage,TResult Function( String id)?  completeStage,TResult Function( String id)?  rollbackStage,required TResult orElse(),}) {final _that = this;
switch (_that) {
case _WatchSession() when watchSession != null:
return watchSession(_that.id);case _WatchStage() when watchStage != null:
return watchStage(_that.id);case _CompleteStage() when completeStage != null:
return completeStage(_that.id);case _RollbackStage() when rollbackStage != null:
return rollbackStage(_that.id);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>({required TResult Function( String id)  watchSession,required TResult Function( String id)  watchStage,required TResult Function( String id)  completeStage,required TResult Function( String id)  rollbackStage,}) {final _that = this;
switch (_that) {
case _WatchSession():
return watchSession(_that.id);case _WatchStage():
return watchStage(_that.id);case _CompleteStage():
return completeStage(_that.id);case _RollbackStage():
return rollbackStage(_that.id);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>({TResult? Function( String id)?  watchSession,TResult? Function( String id)?  watchStage,TResult? Function( String id)?  completeStage,TResult? Function( String id)?  rollbackStage,}) {final _that = this;
switch (_that) {
case _WatchSession() when watchSession != null:
return watchSession(_that.id);case _WatchStage() when watchStage != null:
return watchStage(_that.id);case _CompleteStage() when completeStage != null:
return completeStage(_that.id);case _RollbackStage() when rollbackStage != null:
return rollbackStage(_that.id);case _:
  return null;

}
}

}

/// @nodoc


class _WatchSession extends SessionEvent {
  const _WatchSession(this.id): super._();
  

@override final  String id;

/// Create a copy of SessionEvent
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$WatchSessionCopyWith<_WatchSession> get copyWith => __$WatchSessionCopyWithImpl<_WatchSession>(this, _$identity);



@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is _WatchSession&&(identical(other.id, id) || other.id == id));
}


@override
int get hashCode => Object.hash(runtimeType,id);

@override
String toString() {
  return 'SessionEvent.watchSession(id: $id)';
}


}

/// @nodoc
abstract mixin class _$WatchSessionCopyWith<$Res> implements $SessionEventCopyWith<$Res> {
  factory _$WatchSessionCopyWith(_WatchSession value, $Res Function(_WatchSession) _then) = __$WatchSessionCopyWithImpl;
@override @useResult
$Res call({
 String id
});




}
/// @nodoc
class __$WatchSessionCopyWithImpl<$Res>
    implements _$WatchSessionCopyWith<$Res> {
  __$WatchSessionCopyWithImpl(this._self, this._then);

  final _WatchSession _self;
  final $Res Function(_WatchSession) _then;

/// Create a copy of SessionEvent
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? id = null,}) {
  return _then(_WatchSession(
null == id ? _self.id : id // ignore: cast_nullable_to_non_nullable
as String,
  ));
}


}

/// @nodoc


class _WatchStage extends SessionEvent {
  const _WatchStage(this.id): super._();
  

@override final  String id;

/// Create a copy of SessionEvent
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$WatchStageCopyWith<_WatchStage> get copyWith => __$WatchStageCopyWithImpl<_WatchStage>(this, _$identity);



@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is _WatchStage&&(identical(other.id, id) || other.id == id));
}


@override
int get hashCode => Object.hash(runtimeType,id);

@override
String toString() {
  return 'SessionEvent.watchStage(id: $id)';
}


}

/// @nodoc
abstract mixin class _$WatchStageCopyWith<$Res> implements $SessionEventCopyWith<$Res> {
  factory _$WatchStageCopyWith(_WatchStage value, $Res Function(_WatchStage) _then) = __$WatchStageCopyWithImpl;
@override @useResult
$Res call({
 String id
});




}
/// @nodoc
class __$WatchStageCopyWithImpl<$Res>
    implements _$WatchStageCopyWith<$Res> {
  __$WatchStageCopyWithImpl(this._self, this._then);

  final _WatchStage _self;
  final $Res Function(_WatchStage) _then;

/// Create a copy of SessionEvent
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? id = null,}) {
  return _then(_WatchStage(
null == id ? _self.id : id // ignore: cast_nullable_to_non_nullable
as String,
  ));
}


}

/// @nodoc


class _CompleteStage extends SessionEvent {
  const _CompleteStage(this.id): super._();
  

@override final  String id;

/// Create a copy of SessionEvent
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$CompleteStageCopyWith<_CompleteStage> get copyWith => __$CompleteStageCopyWithImpl<_CompleteStage>(this, _$identity);



@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is _CompleteStage&&(identical(other.id, id) || other.id == id));
}


@override
int get hashCode => Object.hash(runtimeType,id);

@override
String toString() {
  return 'SessionEvent.completeStage(id: $id)';
}


}

/// @nodoc
abstract mixin class _$CompleteStageCopyWith<$Res> implements $SessionEventCopyWith<$Res> {
  factory _$CompleteStageCopyWith(_CompleteStage value, $Res Function(_CompleteStage) _then) = __$CompleteStageCopyWithImpl;
@override @useResult
$Res call({
 String id
});




}
/// @nodoc
class __$CompleteStageCopyWithImpl<$Res>
    implements _$CompleteStageCopyWith<$Res> {
  __$CompleteStageCopyWithImpl(this._self, this._then);

  final _CompleteStage _self;
  final $Res Function(_CompleteStage) _then;

/// Create a copy of SessionEvent
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? id = null,}) {
  return _then(_CompleteStage(
null == id ? _self.id : id // ignore: cast_nullable_to_non_nullable
as String,
  ));
}


}

/// @nodoc


class _RollbackStage extends SessionEvent {
  const _RollbackStage(this.id): super._();
  

@override final  String id;

/// Create a copy of SessionEvent
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$RollbackStageCopyWith<_RollbackStage> get copyWith => __$RollbackStageCopyWithImpl<_RollbackStage>(this, _$identity);



@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is _RollbackStage&&(identical(other.id, id) || other.id == id));
}


@override
int get hashCode => Object.hash(runtimeType,id);

@override
String toString() {
  return 'SessionEvent.rollbackStage(id: $id)';
}


}

/// @nodoc
abstract mixin class _$RollbackStageCopyWith<$Res> implements $SessionEventCopyWith<$Res> {
  factory _$RollbackStageCopyWith(_RollbackStage value, $Res Function(_RollbackStage) _then) = __$RollbackStageCopyWithImpl;
@override @useResult
$Res call({
 String id
});




}
/// @nodoc
class __$RollbackStageCopyWithImpl<$Res>
    implements _$RollbackStageCopyWith<$Res> {
  __$RollbackStageCopyWithImpl(this._self, this._then);

  final _RollbackStage _self;
  final $Res Function(_RollbackStage) _then;

/// Create a copy of SessionEvent
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? id = null,}) {
  return _then(_RollbackStage(
null == id ? _self.id : id // ignore: cast_nullable_to_non_nullable
as String,
  ));
}


}

/// @nodoc
mixin _$SessionState {





@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is SessionState);
}


@override
int get hashCode => runtimeType.hashCode;

@override
String toString() {
  return 'SessionState()';
}


}

/// @nodoc
class $SessionStateCopyWith<$Res>  {
$SessionStateCopyWith(SessionState _, $Res Function(SessionState) __);
}


/// Adds pattern-matching-related methods to [SessionState].
extension SessionStatePatterns on SessionState {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>({TResult Function( _Initial value)?  initial,TResult Function( _Loading value)?  loading,TResult Function( SessionStateLoaded value)?  loaded,TResult Function( _Error value)?  error,required TResult orElse(),}){
final _that = this;
switch (_that) {
case _Initial() when initial != null:
return initial(_that);case _Loading() when loading != null:
return loading(_that);case SessionStateLoaded() when loaded != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>({required TResult Function( _Initial value)  initial,required TResult Function( _Loading value)  loading,required TResult Function( SessionStateLoaded value)  loaded,required TResult Function( _Error value)  error,}){
final _that = this;
switch (_that) {
case _Initial():
return initial(_that);case _Loading():
return loading(_that);case SessionStateLoaded():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>({TResult? Function( _Initial value)?  initial,TResult? Function( _Loading value)?  loading,TResult? Function( SessionStateLoaded value)?  loaded,TResult? Function( _Error value)?  error,}){
final _that = this;
switch (_that) {
case _Initial() when initial != null:
return initial(_that);case _Loading() when loading != null:
return loading(_that);case SessionStateLoaded() when loaded != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>({TResult Function()?  initial,TResult Function()?  loading,TResult Function( SessionWithStages session)?  loaded,TResult Function( String message)?  error,required TResult orElse(),}) {final _that = this;
switch (_that) {
case _Initial() when initial != null:
return initial();case _Loading() when loading != null:
return loading();case SessionStateLoaded() when loaded != null:
return loaded(_that.session);case _Error() when error != null:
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

@optionalTypeArgs TResult when<TResult extends Object?>({required TResult Function()  initial,required TResult Function()  loading,required TResult Function( SessionWithStages session)  loaded,required TResult Function( String message)  error,}) {final _that = this;
switch (_that) {
case _Initial():
return initial();case _Loading():
return loading();case SessionStateLoaded():
return loaded(_that.session);case _Error():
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>({TResult? Function()?  initial,TResult? Function()?  loading,TResult? Function( SessionWithStages session)?  loaded,TResult? Function( String message)?  error,}) {final _that = this;
switch (_that) {
case _Initial() when initial != null:
return initial();case _Loading() when loading != null:
return loading();case SessionStateLoaded() when loaded != null:
return loaded(_that.session);case _Error() when error != null:
return error(_that.message);case _:
  return null;

}
}

}

/// @nodoc


class _Initial implements SessionState {
  const _Initial();
  






@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is _Initial);
}


@override
int get hashCode => runtimeType.hashCode;

@override
String toString() {
  return 'SessionState.initial()';
}


}




/// @nodoc


class _Loading implements SessionState {
  const _Loading();
  






@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is _Loading);
}


@override
int get hashCode => runtimeType.hashCode;

@override
String toString() {
  return 'SessionState.loading()';
}


}




/// @nodoc


class SessionStateLoaded implements SessionState {
  const SessionStateLoaded(this.session);
  

 final  SessionWithStages session;

/// Create a copy of SessionState
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$SessionStateLoadedCopyWith<SessionStateLoaded> get copyWith => _$SessionStateLoadedCopyWithImpl<SessionStateLoaded>(this, _$identity);



@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is SessionStateLoaded&&(identical(other.session, session) || other.session == session));
}


@override
int get hashCode => Object.hash(runtimeType,session);

@override
String toString() {
  return 'SessionState.loaded(session: $session)';
}


}

/// @nodoc
abstract mixin class $SessionStateLoadedCopyWith<$Res> implements $SessionStateCopyWith<$Res> {
  factory $SessionStateLoadedCopyWith(SessionStateLoaded value, $Res Function(SessionStateLoaded) _then) = _$SessionStateLoadedCopyWithImpl;
@useResult
$Res call({
 SessionWithStages session
});


$SessionWithStagesCopyWith<$Res> get session;

}
/// @nodoc
class _$SessionStateLoadedCopyWithImpl<$Res>
    implements $SessionStateLoadedCopyWith<$Res> {
  _$SessionStateLoadedCopyWithImpl(this._self, this._then);

  final SessionStateLoaded _self;
  final $Res Function(SessionStateLoaded) _then;

/// Create a copy of SessionState
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') $Res call({Object? session = null,}) {
  return _then(SessionStateLoaded(
null == session ? _self.session : session // ignore: cast_nullable_to_non_nullable
as SessionWithStages,
  ));
}

/// Create a copy of SessionState
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$SessionWithStagesCopyWith<$Res> get session {
  
  return $SessionWithStagesCopyWith<$Res>(_self.session, (value) {
    return _then(_self.copyWith(session: value));
  });
}
}

/// @nodoc


class _Error implements SessionState {
  const _Error(this.message);
  

 final  String message;

/// Create a copy of SessionState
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
  return 'SessionState.error(message: $message)';
}


}

/// @nodoc
abstract mixin class _$ErrorCopyWith<$Res> implements $SessionStateCopyWith<$Res> {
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

/// Create a copy of SessionState
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') $Res call({Object? message = null,}) {
  return _then(_Error(
null == message ? _self.message : message // ignore: cast_nullable_to_non_nullable
as String,
  ));
}


}

// dart format on
