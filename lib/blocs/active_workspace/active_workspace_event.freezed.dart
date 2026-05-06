// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'active_workspace_event.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// dart format off
T _$identity<T>(T value) => value;
/// @nodoc
mixin _$ActiveWorkspaceEvent {





@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is ActiveWorkspaceEvent);
}


@override
int get hashCode => runtimeType.hashCode;

@override
String toString() {
  return 'ActiveWorkspaceEvent()';
}


}

/// @nodoc
class $ActiveWorkspaceEventCopyWith<$Res>  {
$ActiveWorkspaceEventCopyWith(ActiveWorkspaceEvent _, $Res Function(ActiveWorkspaceEvent) __);
}


/// Adds pattern-matching-related methods to [ActiveWorkspaceEvent].
extension ActiveWorkspaceEventPatterns on ActiveWorkspaceEvent {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>({TResult Function( _SetActive value)?  setActive,TResult Function( _GetActive value)?  getActive,TResult Function( _ClearActive value)?  clearActive,required TResult orElse(),}){
final _that = this;
switch (_that) {
case _SetActive() when setActive != null:
return setActive(_that);case _GetActive() when getActive != null:
return getActive(_that);case _ClearActive() when clearActive != null:
return clearActive(_that);case _:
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

@optionalTypeArgs TResult map<TResult extends Object?>({required TResult Function( _SetActive value)  setActive,required TResult Function( _GetActive value)  getActive,required TResult Function( _ClearActive value)  clearActive,}){
final _that = this;
switch (_that) {
case _SetActive():
return setActive(_that);case _GetActive():
return getActive(_that);case _ClearActive():
return clearActive(_that);case _:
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>({TResult? Function( _SetActive value)?  setActive,TResult? Function( _GetActive value)?  getActive,TResult? Function( _ClearActive value)?  clearActive,}){
final _that = this;
switch (_that) {
case _SetActive() when setActive != null:
return setActive(_that);case _GetActive() when getActive != null:
return getActive(_that);case _ClearActive() when clearActive != null:
return clearActive(_that);case _:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>({TResult Function( String workspaceId)?  setActive,TResult Function()?  getActive,TResult Function()?  clearActive,required TResult orElse(),}) {final _that = this;
switch (_that) {
case _SetActive() when setActive != null:
return setActive(_that.workspaceId);case _GetActive() when getActive != null:
return getActive();case _ClearActive() when clearActive != null:
return clearActive();case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>({required TResult Function( String workspaceId)  setActive,required TResult Function()  getActive,required TResult Function()  clearActive,}) {final _that = this;
switch (_that) {
case _SetActive():
return setActive(_that.workspaceId);case _GetActive():
return getActive();case _ClearActive():
return clearActive();case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>({TResult? Function( String workspaceId)?  setActive,TResult? Function()?  getActive,TResult? Function()?  clearActive,}) {final _that = this;
switch (_that) {
case _SetActive() when setActive != null:
return setActive(_that.workspaceId);case _GetActive() when getActive != null:
return getActive();case _ClearActive() when clearActive != null:
return clearActive();case _:
  return null;

}
}

}

/// @nodoc


class _SetActive implements ActiveWorkspaceEvent {
  const _SetActive(this.workspaceId);
  

 final  String workspaceId;

/// Create a copy of ActiveWorkspaceEvent
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$SetActiveCopyWith<_SetActive> get copyWith => __$SetActiveCopyWithImpl<_SetActive>(this, _$identity);



@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is _SetActive&&(identical(other.workspaceId, workspaceId) || other.workspaceId == workspaceId));
}


@override
int get hashCode => Object.hash(runtimeType,workspaceId);

@override
String toString() {
  return 'ActiveWorkspaceEvent.setActive(workspaceId: $workspaceId)';
}


}

/// @nodoc
abstract mixin class _$SetActiveCopyWith<$Res> implements $ActiveWorkspaceEventCopyWith<$Res> {
  factory _$SetActiveCopyWith(_SetActive value, $Res Function(_SetActive) _then) = __$SetActiveCopyWithImpl;
@useResult
$Res call({
 String workspaceId
});




}
/// @nodoc
class __$SetActiveCopyWithImpl<$Res>
    implements _$SetActiveCopyWith<$Res> {
  __$SetActiveCopyWithImpl(this._self, this._then);

  final _SetActive _self;
  final $Res Function(_SetActive) _then;

/// Create a copy of ActiveWorkspaceEvent
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') $Res call({Object? workspaceId = null,}) {
  return _then(_SetActive(
null == workspaceId ? _self.workspaceId : workspaceId // ignore: cast_nullable_to_non_nullable
as String,
  ));
}


}

/// @nodoc


class _GetActive implements ActiveWorkspaceEvent {
  const _GetActive();
  






@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is _GetActive);
}


@override
int get hashCode => runtimeType.hashCode;

@override
String toString() {
  return 'ActiveWorkspaceEvent.getActive()';
}


}




/// @nodoc


class _ClearActive implements ActiveWorkspaceEvent {
  const _ClearActive();
  






@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is _ClearActive);
}


@override
int get hashCode => runtimeType.hashCode;

@override
String toString() {
  return 'ActiveWorkspaceEvent.clearActive()';
}


}




// dart format on
