// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'workspace_transaction_summary.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// dart format off
T _$identity<T>(T value) => value;

/// @nodoc
mixin _$WorkspaceTransactionSummary {

 String? get id;@JsonKey(name: 'workspace_name') String? get workspaceName;@JsonKey(name: 'total_balance') int? get totalBalance;
/// Create a copy of WorkspaceTransactionSummary
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$WorkspaceTransactionSummaryCopyWith<WorkspaceTransactionSummary> get copyWith => _$WorkspaceTransactionSummaryCopyWithImpl<WorkspaceTransactionSummary>(this as WorkspaceTransactionSummary, _$identity);

  /// Serializes this WorkspaceTransactionSummary to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is WorkspaceTransactionSummary&&(identical(other.id, id) || other.id == id)&&(identical(other.workspaceName, workspaceName) || other.workspaceName == workspaceName)&&(identical(other.totalBalance, totalBalance) || other.totalBalance == totalBalance));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode => Object.hash(runtimeType,id,workspaceName,totalBalance);

@override
String toString() {
  return 'WorkspaceTransactionSummary(id: $id, workspaceName: $workspaceName, totalBalance: $totalBalance)';
}


}

/// @nodoc
abstract mixin class $WorkspaceTransactionSummaryCopyWith<$Res>  {
  factory $WorkspaceTransactionSummaryCopyWith(WorkspaceTransactionSummary value, $Res Function(WorkspaceTransactionSummary) _then) = _$WorkspaceTransactionSummaryCopyWithImpl;
@useResult
$Res call({
 String? id,@JsonKey(name: 'workspace_name') String? workspaceName,@JsonKey(name: 'total_balance') int? totalBalance
});




}
/// @nodoc
class _$WorkspaceTransactionSummaryCopyWithImpl<$Res>
    implements $WorkspaceTransactionSummaryCopyWith<$Res> {
  _$WorkspaceTransactionSummaryCopyWithImpl(this._self, this._then);

  final WorkspaceTransactionSummary _self;
  final $Res Function(WorkspaceTransactionSummary) _then;

/// Create a copy of WorkspaceTransactionSummary
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? id = freezed,Object? workspaceName = freezed,Object? totalBalance = freezed,}) {
  return _then(_self.copyWith(
id: freezed == id ? _self.id : id // ignore: cast_nullable_to_non_nullable
as String?,workspaceName: freezed == workspaceName ? _self.workspaceName : workspaceName // ignore: cast_nullable_to_non_nullable
as String?,totalBalance: freezed == totalBalance ? _self.totalBalance : totalBalance // ignore: cast_nullable_to_non_nullable
as int?,
  ));
}

}


/// Adds pattern-matching-related methods to [WorkspaceTransactionSummary].
extension WorkspaceTransactionSummaryPatterns on WorkspaceTransactionSummary {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _WorkspaceTransactionSummary value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _WorkspaceTransactionSummary() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _WorkspaceTransactionSummary value)  $default,){
final _that = this;
switch (_that) {
case _WorkspaceTransactionSummary():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _WorkspaceTransactionSummary value)?  $default,){
final _that = this;
switch (_that) {
case _WorkspaceTransactionSummary() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( String? id, @JsonKey(name: 'workspace_name')  String? workspaceName, @JsonKey(name: 'total_balance')  int? totalBalance)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _WorkspaceTransactionSummary() when $default != null:
return $default(_that.id,_that.workspaceName,_that.totalBalance);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( String? id, @JsonKey(name: 'workspace_name')  String? workspaceName, @JsonKey(name: 'total_balance')  int? totalBalance)  $default,) {final _that = this;
switch (_that) {
case _WorkspaceTransactionSummary():
return $default(_that.id,_that.workspaceName,_that.totalBalance);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( String? id, @JsonKey(name: 'workspace_name')  String? workspaceName, @JsonKey(name: 'total_balance')  int? totalBalance)?  $default,) {final _that = this;
switch (_that) {
case _WorkspaceTransactionSummary() when $default != null:
return $default(_that.id,_that.workspaceName,_that.totalBalance);case _:
  return null;

}
}

}

/// @nodoc
@JsonSerializable()

class _WorkspaceTransactionSummary implements WorkspaceTransactionSummary {
   _WorkspaceTransactionSummary({this.id, @JsonKey(name: 'workspace_name') this.workspaceName, @JsonKey(name: 'total_balance') this.totalBalance});
  factory _WorkspaceTransactionSummary.fromJson(Map<String, dynamic> json) => _$WorkspaceTransactionSummaryFromJson(json);

@override final  String? id;
@override@JsonKey(name: 'workspace_name') final  String? workspaceName;
@override@JsonKey(name: 'total_balance') final  int? totalBalance;

/// Create a copy of WorkspaceTransactionSummary
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$WorkspaceTransactionSummaryCopyWith<_WorkspaceTransactionSummary> get copyWith => __$WorkspaceTransactionSummaryCopyWithImpl<_WorkspaceTransactionSummary>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$WorkspaceTransactionSummaryToJson(this, );
}

@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is _WorkspaceTransactionSummary&&(identical(other.id, id) || other.id == id)&&(identical(other.workspaceName, workspaceName) || other.workspaceName == workspaceName)&&(identical(other.totalBalance, totalBalance) || other.totalBalance == totalBalance));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode => Object.hash(runtimeType,id,workspaceName,totalBalance);

@override
String toString() {
  return 'WorkspaceTransactionSummary(id: $id, workspaceName: $workspaceName, totalBalance: $totalBalance)';
}


}

/// @nodoc
abstract mixin class _$WorkspaceTransactionSummaryCopyWith<$Res> implements $WorkspaceTransactionSummaryCopyWith<$Res> {
  factory _$WorkspaceTransactionSummaryCopyWith(_WorkspaceTransactionSummary value, $Res Function(_WorkspaceTransactionSummary) _then) = __$WorkspaceTransactionSummaryCopyWithImpl;
@override @useResult
$Res call({
 String? id,@JsonKey(name: 'workspace_name') String? workspaceName,@JsonKey(name: 'total_balance') int? totalBalance
});




}
/// @nodoc
class __$WorkspaceTransactionSummaryCopyWithImpl<$Res>
    implements _$WorkspaceTransactionSummaryCopyWith<$Res> {
  __$WorkspaceTransactionSummaryCopyWithImpl(this._self, this._then);

  final _WorkspaceTransactionSummary _self;
  final $Res Function(_WorkspaceTransactionSummary) _then;

/// Create a copy of WorkspaceTransactionSummary
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? id = freezed,Object? workspaceName = freezed,Object? totalBalance = freezed,}) {
  return _then(_WorkspaceTransactionSummary(
id: freezed == id ? _self.id : id // ignore: cast_nullable_to_non_nullable
as String?,workspaceName: freezed == workspaceName ? _self.workspaceName : workspaceName // ignore: cast_nullable_to_non_nullable
as String?,totalBalance: freezed == totalBalance ? _self.totalBalance : totalBalance // ignore: cast_nullable_to_non_nullable
as int?,
  ));
}


}

// dart format on
