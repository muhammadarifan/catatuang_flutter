// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'authenticated_user_event.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// dart format off
T _$identity<T>(T value) => value;
/// @nodoc
mixin _$AuthenticatedUserEvent {





@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is AuthenticatedUserEvent);
}


@override
int get hashCode => runtimeType.hashCode;

@override
String toString() {
  return 'AuthenticatedUserEvent()';
}


}

/// @nodoc
class $AuthenticatedUserEventCopyWith<$Res>  {
$AuthenticatedUserEventCopyWith(AuthenticatedUserEvent _, $Res Function(AuthenticatedUserEvent) __);
}


/// Adds pattern-matching-related methods to [AuthenticatedUserEvent].
extension AuthenticatedUserEventPatterns on AuthenticatedUserEvent {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>({TResult Function( _Load value)?  load,TResult Function( _UpdateProfilePicture value)?  updateProfilePicture,TResult Function( _UpdateName value)?  updateName,TResult Function( _UpdateEmail value)?  updateEmail,TResult Function( _UpdatePassword value)?  updatePassword,TResult Function( _DeleteAccount value)?  deleteAccount,required TResult orElse(),}){
final _that = this;
switch (_that) {
case _Load() when load != null:
return load(_that);case _UpdateProfilePicture() when updateProfilePicture != null:
return updateProfilePicture(_that);case _UpdateName() when updateName != null:
return updateName(_that);case _UpdateEmail() when updateEmail != null:
return updateEmail(_that);case _UpdatePassword() when updatePassword != null:
return updatePassword(_that);case _DeleteAccount() when deleteAccount != null:
return deleteAccount(_that);case _:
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

@optionalTypeArgs TResult map<TResult extends Object?>({required TResult Function( _Load value)  load,required TResult Function( _UpdateProfilePicture value)  updateProfilePicture,required TResult Function( _UpdateName value)  updateName,required TResult Function( _UpdateEmail value)  updateEmail,required TResult Function( _UpdatePassword value)  updatePassword,required TResult Function( _DeleteAccount value)  deleteAccount,}){
final _that = this;
switch (_that) {
case _Load():
return load(_that);case _UpdateProfilePicture():
return updateProfilePicture(_that);case _UpdateName():
return updateName(_that);case _UpdateEmail():
return updateEmail(_that);case _UpdatePassword():
return updatePassword(_that);case _DeleteAccount():
return deleteAccount(_that);case _:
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>({TResult? Function( _Load value)?  load,TResult? Function( _UpdateProfilePicture value)?  updateProfilePicture,TResult? Function( _UpdateName value)?  updateName,TResult? Function( _UpdateEmail value)?  updateEmail,TResult? Function( _UpdatePassword value)?  updatePassword,TResult? Function( _DeleteAccount value)?  deleteAccount,}){
final _that = this;
switch (_that) {
case _Load() when load != null:
return load(_that);case _UpdateProfilePicture() when updateProfilePicture != null:
return updateProfilePicture(_that);case _UpdateName() when updateName != null:
return updateName(_that);case _UpdateEmail() when updateEmail != null:
return updateEmail(_that);case _UpdatePassword() when updatePassword != null:
return updatePassword(_that);case _DeleteAccount() when deleteAccount != null:
return deleteAccount(_that);case _:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>({TResult Function()?  load,TResult Function( String filePath)?  updateProfilePicture,TResult Function( String name)?  updateName,TResult Function( String email)?  updateEmail,TResult Function( String newPassword)?  updatePassword,TResult Function()?  deleteAccount,required TResult orElse(),}) {final _that = this;
switch (_that) {
case _Load() when load != null:
return load();case _UpdateProfilePicture() when updateProfilePicture != null:
return updateProfilePicture(_that.filePath);case _UpdateName() when updateName != null:
return updateName(_that.name);case _UpdateEmail() when updateEmail != null:
return updateEmail(_that.email);case _UpdatePassword() when updatePassword != null:
return updatePassword(_that.newPassword);case _DeleteAccount() when deleteAccount != null:
return deleteAccount();case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>({required TResult Function()  load,required TResult Function( String filePath)  updateProfilePicture,required TResult Function( String name)  updateName,required TResult Function( String email)  updateEmail,required TResult Function( String newPassword)  updatePassword,required TResult Function()  deleteAccount,}) {final _that = this;
switch (_that) {
case _Load():
return load();case _UpdateProfilePicture():
return updateProfilePicture(_that.filePath);case _UpdateName():
return updateName(_that.name);case _UpdateEmail():
return updateEmail(_that.email);case _UpdatePassword():
return updatePassword(_that.newPassword);case _DeleteAccount():
return deleteAccount();case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>({TResult? Function()?  load,TResult? Function( String filePath)?  updateProfilePicture,TResult? Function( String name)?  updateName,TResult? Function( String email)?  updateEmail,TResult? Function( String newPassword)?  updatePassword,TResult? Function()?  deleteAccount,}) {final _that = this;
switch (_that) {
case _Load() when load != null:
return load();case _UpdateProfilePicture() when updateProfilePicture != null:
return updateProfilePicture(_that.filePath);case _UpdateName() when updateName != null:
return updateName(_that.name);case _UpdateEmail() when updateEmail != null:
return updateEmail(_that.email);case _UpdatePassword() when updatePassword != null:
return updatePassword(_that.newPassword);case _DeleteAccount() when deleteAccount != null:
return deleteAccount();case _:
  return null;

}
}

}

/// @nodoc


class _Load implements AuthenticatedUserEvent {
  const _Load();
  






@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is _Load);
}


@override
int get hashCode => runtimeType.hashCode;

@override
String toString() {
  return 'AuthenticatedUserEvent.load()';
}


}




/// @nodoc


class _UpdateProfilePicture implements AuthenticatedUserEvent {
  const _UpdateProfilePicture({required this.filePath});
  

 final  String filePath;

/// Create a copy of AuthenticatedUserEvent
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$UpdateProfilePictureCopyWith<_UpdateProfilePicture> get copyWith => __$UpdateProfilePictureCopyWithImpl<_UpdateProfilePicture>(this, _$identity);



@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is _UpdateProfilePicture&&(identical(other.filePath, filePath) || other.filePath == filePath));
}


@override
int get hashCode => Object.hash(runtimeType,filePath);

@override
String toString() {
  return 'AuthenticatedUserEvent.updateProfilePicture(filePath: $filePath)';
}


}

/// @nodoc
abstract mixin class _$UpdateProfilePictureCopyWith<$Res> implements $AuthenticatedUserEventCopyWith<$Res> {
  factory _$UpdateProfilePictureCopyWith(_UpdateProfilePicture value, $Res Function(_UpdateProfilePicture) _then) = __$UpdateProfilePictureCopyWithImpl;
@useResult
$Res call({
 String filePath
});




}
/// @nodoc
class __$UpdateProfilePictureCopyWithImpl<$Res>
    implements _$UpdateProfilePictureCopyWith<$Res> {
  __$UpdateProfilePictureCopyWithImpl(this._self, this._then);

  final _UpdateProfilePicture _self;
  final $Res Function(_UpdateProfilePicture) _then;

/// Create a copy of AuthenticatedUserEvent
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') $Res call({Object? filePath = null,}) {
  return _then(_UpdateProfilePicture(
filePath: null == filePath ? _self.filePath : filePath // ignore: cast_nullable_to_non_nullable
as String,
  ));
}


}

/// @nodoc


class _UpdateName implements AuthenticatedUserEvent {
  const _UpdateName({required this.name});
  

 final  String name;

/// Create a copy of AuthenticatedUserEvent
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$UpdateNameCopyWith<_UpdateName> get copyWith => __$UpdateNameCopyWithImpl<_UpdateName>(this, _$identity);



@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is _UpdateName&&(identical(other.name, name) || other.name == name));
}


@override
int get hashCode => Object.hash(runtimeType,name);

@override
String toString() {
  return 'AuthenticatedUserEvent.updateName(name: $name)';
}


}

/// @nodoc
abstract mixin class _$UpdateNameCopyWith<$Res> implements $AuthenticatedUserEventCopyWith<$Res> {
  factory _$UpdateNameCopyWith(_UpdateName value, $Res Function(_UpdateName) _then) = __$UpdateNameCopyWithImpl;
@useResult
$Res call({
 String name
});




}
/// @nodoc
class __$UpdateNameCopyWithImpl<$Res>
    implements _$UpdateNameCopyWith<$Res> {
  __$UpdateNameCopyWithImpl(this._self, this._then);

  final _UpdateName _self;
  final $Res Function(_UpdateName) _then;

/// Create a copy of AuthenticatedUserEvent
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') $Res call({Object? name = null,}) {
  return _then(_UpdateName(
name: null == name ? _self.name : name // ignore: cast_nullable_to_non_nullable
as String,
  ));
}


}

/// @nodoc


class _UpdateEmail implements AuthenticatedUserEvent {
  const _UpdateEmail({required this.email});
  

 final  String email;

/// Create a copy of AuthenticatedUserEvent
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$UpdateEmailCopyWith<_UpdateEmail> get copyWith => __$UpdateEmailCopyWithImpl<_UpdateEmail>(this, _$identity);



@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is _UpdateEmail&&(identical(other.email, email) || other.email == email));
}


@override
int get hashCode => Object.hash(runtimeType,email);

@override
String toString() {
  return 'AuthenticatedUserEvent.updateEmail(email: $email)';
}


}

/// @nodoc
abstract mixin class _$UpdateEmailCopyWith<$Res> implements $AuthenticatedUserEventCopyWith<$Res> {
  factory _$UpdateEmailCopyWith(_UpdateEmail value, $Res Function(_UpdateEmail) _then) = __$UpdateEmailCopyWithImpl;
@useResult
$Res call({
 String email
});




}
/// @nodoc
class __$UpdateEmailCopyWithImpl<$Res>
    implements _$UpdateEmailCopyWith<$Res> {
  __$UpdateEmailCopyWithImpl(this._self, this._then);

  final _UpdateEmail _self;
  final $Res Function(_UpdateEmail) _then;

/// Create a copy of AuthenticatedUserEvent
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') $Res call({Object? email = null,}) {
  return _then(_UpdateEmail(
email: null == email ? _self.email : email // ignore: cast_nullable_to_non_nullable
as String,
  ));
}


}

/// @nodoc


class _UpdatePassword implements AuthenticatedUserEvent {
  const _UpdatePassword({required this.newPassword});
  

 final  String newPassword;

/// Create a copy of AuthenticatedUserEvent
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$UpdatePasswordCopyWith<_UpdatePassword> get copyWith => __$UpdatePasswordCopyWithImpl<_UpdatePassword>(this, _$identity);



@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is _UpdatePassword&&(identical(other.newPassword, newPassword) || other.newPassword == newPassword));
}


@override
int get hashCode => Object.hash(runtimeType,newPassword);

@override
String toString() {
  return 'AuthenticatedUserEvent.updatePassword(newPassword: $newPassword)';
}


}

/// @nodoc
abstract mixin class _$UpdatePasswordCopyWith<$Res> implements $AuthenticatedUserEventCopyWith<$Res> {
  factory _$UpdatePasswordCopyWith(_UpdatePassword value, $Res Function(_UpdatePassword) _then) = __$UpdatePasswordCopyWithImpl;
@useResult
$Res call({
 String newPassword
});




}
/// @nodoc
class __$UpdatePasswordCopyWithImpl<$Res>
    implements _$UpdatePasswordCopyWith<$Res> {
  __$UpdatePasswordCopyWithImpl(this._self, this._then);

  final _UpdatePassword _self;
  final $Res Function(_UpdatePassword) _then;

/// Create a copy of AuthenticatedUserEvent
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') $Res call({Object? newPassword = null,}) {
  return _then(_UpdatePassword(
newPassword: null == newPassword ? _self.newPassword : newPassword // ignore: cast_nullable_to_non_nullable
as String,
  ));
}


}

/// @nodoc


class _DeleteAccount implements AuthenticatedUserEvent {
  const _DeleteAccount();
  






@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is _DeleteAccount);
}


@override
int get hashCode => runtimeType.hashCode;

@override
String toString() {
  return 'AuthenticatedUserEvent.deleteAccount()';
}


}




// dart format on
