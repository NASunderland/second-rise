// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'session_with_stages.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// dart format off
T _$identity<T>(T value) => value;
/// @nodoc
mixin _$SessionWithStages {

 String get id; String get label; Map<int, Stage> get stages;
/// Create a copy of SessionWithStages
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$SessionWithStagesCopyWith<SessionWithStages> get copyWith => _$SessionWithStagesCopyWithImpl<SessionWithStages>(this as SessionWithStages, _$identity);



@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is SessionWithStages&&(identical(other.id, id) || other.id == id)&&(identical(other.label, label) || other.label == label)&&const DeepCollectionEquality().equals(other.stages, stages));
}


@override
int get hashCode => Object.hash(runtimeType,id,label,const DeepCollectionEquality().hash(stages));

@override
String toString() {
  return 'SessionWithStages(id: $id, label: $label, stages: $stages)';
}


}

/// @nodoc
abstract mixin class $SessionWithStagesCopyWith<$Res>  {
  factory $SessionWithStagesCopyWith(SessionWithStages value, $Res Function(SessionWithStages) _then) = _$SessionWithStagesCopyWithImpl;
@useResult
$Res call({
 String id, String label, Map<int, Stage> stages
});




}
/// @nodoc
class _$SessionWithStagesCopyWithImpl<$Res>
    implements $SessionWithStagesCopyWith<$Res> {
  _$SessionWithStagesCopyWithImpl(this._self, this._then);

  final SessionWithStages _self;
  final $Res Function(SessionWithStages) _then;

/// Create a copy of SessionWithStages
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? id = null,Object? label = null,Object? stages = null,}) {
  return _then(_self.copyWith(
id: null == id ? _self.id : id // ignore: cast_nullable_to_non_nullable
as String,label: null == label ? _self.label : label // ignore: cast_nullable_to_non_nullable
as String,stages: null == stages ? _self.stages : stages // ignore: cast_nullable_to_non_nullable
as Map<int, Stage>,
  ));
}

}


/// Adds pattern-matching-related methods to [SessionWithStages].
extension SessionWithStagesPatterns on SessionWithStages {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _SessionWithStages value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _SessionWithStages() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _SessionWithStages value)  $default,){
final _that = this;
switch (_that) {
case _SessionWithStages():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _SessionWithStages value)?  $default,){
final _that = this;
switch (_that) {
case _SessionWithStages() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( String id,  String label,  Map<int, Stage> stages)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _SessionWithStages() when $default != null:
return $default(_that.id,_that.label,_that.stages);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( String id,  String label,  Map<int, Stage> stages)  $default,) {final _that = this;
switch (_that) {
case _SessionWithStages():
return $default(_that.id,_that.label,_that.stages);}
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( String id,  String label,  Map<int, Stage> stages)?  $default,) {final _that = this;
switch (_that) {
case _SessionWithStages() when $default != null:
return $default(_that.id,_that.label,_that.stages);case _:
  return null;

}
}

}

/// @nodoc


class _SessionWithStages extends SessionWithStages {
   _SessionWithStages({required this.id, required this.label, required final  Map<int, Stage> stages}): _stages = stages,super._();
  

@override final  String id;
@override final  String label;
 final  Map<int, Stage> _stages;
@override Map<int, Stage> get stages {
  if (_stages is EqualUnmodifiableMapView) return _stages;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableMapView(_stages);
}


/// Create a copy of SessionWithStages
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$SessionWithStagesCopyWith<_SessionWithStages> get copyWith => __$SessionWithStagesCopyWithImpl<_SessionWithStages>(this, _$identity);



@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is _SessionWithStages&&(identical(other.id, id) || other.id == id)&&(identical(other.label, label) || other.label == label)&&const DeepCollectionEquality().equals(other._stages, _stages));
}


@override
int get hashCode => Object.hash(runtimeType,id,label,const DeepCollectionEquality().hash(_stages));

@override
String toString() {
  return 'SessionWithStages(id: $id, label: $label, stages: $stages)';
}


}

/// @nodoc
abstract mixin class _$SessionWithStagesCopyWith<$Res> implements $SessionWithStagesCopyWith<$Res> {
  factory _$SessionWithStagesCopyWith(_SessionWithStages value, $Res Function(_SessionWithStages) _then) = __$SessionWithStagesCopyWithImpl;
@override @useResult
$Res call({
 String id, String label, Map<int, Stage> stages
});




}
/// @nodoc
class __$SessionWithStagesCopyWithImpl<$Res>
    implements _$SessionWithStagesCopyWith<$Res> {
  __$SessionWithStagesCopyWithImpl(this._self, this._then);

  final _SessionWithStages _self;
  final $Res Function(_SessionWithStages) _then;

/// Create a copy of SessionWithStages
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? id = null,Object? label = null,Object? stages = null,}) {
  return _then(_SessionWithStages(
id: null == id ? _self.id : id // ignore: cast_nullable_to_non_nullable
as String,label: null == label ? _self.label : label // ignore: cast_nullable_to_non_nullable
as String,stages: null == stages ? _self._stages : stages // ignore: cast_nullable_to_non_nullable
as Map<int, Stage>,
  ));
}


}

// dart format on
