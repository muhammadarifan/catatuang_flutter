// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'wallet_transaction_summary.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// dart format off
T _$identity<T>(T value) => value;

/// @nodoc
mixin _$WalletTransactionSummary {

 String? get id;@JsonKey(name: 'wallet_name') String? get walletName;@JsonKey(name: 'total_in') int? get totalIn;@JsonKey(name: 'total_out') int? get totalOut; int? get balance; String? get workspace;
/// Create a copy of WalletTransactionSummary
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$WalletTransactionSummaryCopyWith<WalletTransactionSummary> get copyWith => _$WalletTransactionSummaryCopyWithImpl<WalletTransactionSummary>(this as WalletTransactionSummary, _$identity);

  /// Serializes this WalletTransactionSummary to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is WalletTransactionSummary&&(identical(other.id, id) || other.id == id)&&(identical(other.walletName, walletName) || other.walletName == walletName)&&(identical(other.totalIn, totalIn) || other.totalIn == totalIn)&&(identical(other.totalOut, totalOut) || other.totalOut == totalOut)&&(identical(other.balance, balance) || other.balance == balance)&&(identical(other.workspace, workspace) || other.workspace == workspace));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode => Object.hash(runtimeType,id,walletName,totalIn,totalOut,balance,workspace);

@override
String toString() {
  return 'WalletTransactionSummary(id: $id, walletName: $walletName, totalIn: $totalIn, totalOut: $totalOut, balance: $balance, workspace: $workspace)';
}


}

/// @nodoc
abstract mixin class $WalletTransactionSummaryCopyWith<$Res>  {
  factory $WalletTransactionSummaryCopyWith(WalletTransactionSummary value, $Res Function(WalletTransactionSummary) _then) = _$WalletTransactionSummaryCopyWithImpl;
@useResult
$Res call({
 String? id,@JsonKey(name: 'wallet_name') String? walletName,@JsonKey(name: 'total_in') int? totalIn,@JsonKey(name: 'total_out') int? totalOut, int? balance, String? workspace
});




}
/// @nodoc
class _$WalletTransactionSummaryCopyWithImpl<$Res>
    implements $WalletTransactionSummaryCopyWith<$Res> {
  _$WalletTransactionSummaryCopyWithImpl(this._self, this._then);

  final WalletTransactionSummary _self;
  final $Res Function(WalletTransactionSummary) _then;

/// Create a copy of WalletTransactionSummary
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? id = freezed,Object? walletName = freezed,Object? totalIn = freezed,Object? totalOut = freezed,Object? balance = freezed,Object? workspace = freezed,}) {
  return _then(_self.copyWith(
id: freezed == id ? _self.id : id // ignore: cast_nullable_to_non_nullable
as String?,walletName: freezed == walletName ? _self.walletName : walletName // ignore: cast_nullable_to_non_nullable
as String?,totalIn: freezed == totalIn ? _self.totalIn : totalIn // ignore: cast_nullable_to_non_nullable
as int?,totalOut: freezed == totalOut ? _self.totalOut : totalOut // ignore: cast_nullable_to_non_nullable
as int?,balance: freezed == balance ? _self.balance : balance // ignore: cast_nullable_to_non_nullable
as int?,workspace: freezed == workspace ? _self.workspace : workspace // ignore: cast_nullable_to_non_nullable
as String?,
  ));
}

}


/// Adds pattern-matching-related methods to [WalletTransactionSummary].
extension WalletTransactionSummaryPatterns on WalletTransactionSummary {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _WalletTransactionSummary value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _WalletTransactionSummary() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _WalletTransactionSummary value)  $default,){
final _that = this;
switch (_that) {
case _WalletTransactionSummary():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _WalletTransactionSummary value)?  $default,){
final _that = this;
switch (_that) {
case _WalletTransactionSummary() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( String? id, @JsonKey(name: 'wallet_name')  String? walletName, @JsonKey(name: 'total_in')  int? totalIn, @JsonKey(name: 'total_out')  int? totalOut,  int? balance,  String? workspace)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _WalletTransactionSummary() when $default != null:
return $default(_that.id,_that.walletName,_that.totalIn,_that.totalOut,_that.balance,_that.workspace);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( String? id, @JsonKey(name: 'wallet_name')  String? walletName, @JsonKey(name: 'total_in')  int? totalIn, @JsonKey(name: 'total_out')  int? totalOut,  int? balance,  String? workspace)  $default,) {final _that = this;
switch (_that) {
case _WalletTransactionSummary():
return $default(_that.id,_that.walletName,_that.totalIn,_that.totalOut,_that.balance,_that.workspace);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( String? id, @JsonKey(name: 'wallet_name')  String? walletName, @JsonKey(name: 'total_in')  int? totalIn, @JsonKey(name: 'total_out')  int? totalOut,  int? balance,  String? workspace)?  $default,) {final _that = this;
switch (_that) {
case _WalletTransactionSummary() when $default != null:
return $default(_that.id,_that.walletName,_that.totalIn,_that.totalOut,_that.balance,_that.workspace);case _:
  return null;

}
}

}

/// @nodoc
@JsonSerializable()

class _WalletTransactionSummary implements WalletTransactionSummary {
   _WalletTransactionSummary({this.id, @JsonKey(name: 'wallet_name') this.walletName, @JsonKey(name: 'total_in') this.totalIn, @JsonKey(name: 'total_out') this.totalOut, this.balance, this.workspace});
  factory _WalletTransactionSummary.fromJson(Map<String, dynamic> json) => _$WalletTransactionSummaryFromJson(json);

@override final  String? id;
@override@JsonKey(name: 'wallet_name') final  String? walletName;
@override@JsonKey(name: 'total_in') final  int? totalIn;
@override@JsonKey(name: 'total_out') final  int? totalOut;
@override final  int? balance;
@override final  String? workspace;

/// Create a copy of WalletTransactionSummary
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$WalletTransactionSummaryCopyWith<_WalletTransactionSummary> get copyWith => __$WalletTransactionSummaryCopyWithImpl<_WalletTransactionSummary>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$WalletTransactionSummaryToJson(this, );
}

@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is _WalletTransactionSummary&&(identical(other.id, id) || other.id == id)&&(identical(other.walletName, walletName) || other.walletName == walletName)&&(identical(other.totalIn, totalIn) || other.totalIn == totalIn)&&(identical(other.totalOut, totalOut) || other.totalOut == totalOut)&&(identical(other.balance, balance) || other.balance == balance)&&(identical(other.workspace, workspace) || other.workspace == workspace));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode => Object.hash(runtimeType,id,walletName,totalIn,totalOut,balance,workspace);

@override
String toString() {
  return 'WalletTransactionSummary(id: $id, walletName: $walletName, totalIn: $totalIn, totalOut: $totalOut, balance: $balance, workspace: $workspace)';
}


}

/// @nodoc
abstract mixin class _$WalletTransactionSummaryCopyWith<$Res> implements $WalletTransactionSummaryCopyWith<$Res> {
  factory _$WalletTransactionSummaryCopyWith(_WalletTransactionSummary value, $Res Function(_WalletTransactionSummary) _then) = __$WalletTransactionSummaryCopyWithImpl;
@override @useResult
$Res call({
 String? id,@JsonKey(name: 'wallet_name') String? walletName,@JsonKey(name: 'total_in') int? totalIn,@JsonKey(name: 'total_out') int? totalOut, int? balance, String? workspace
});




}
/// @nodoc
class __$WalletTransactionSummaryCopyWithImpl<$Res>
    implements _$WalletTransactionSummaryCopyWith<$Res> {
  __$WalletTransactionSummaryCopyWithImpl(this._self, this._then);

  final _WalletTransactionSummary _self;
  final $Res Function(_WalletTransactionSummary) _then;

/// Create a copy of WalletTransactionSummary
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? id = freezed,Object? walletName = freezed,Object? totalIn = freezed,Object? totalOut = freezed,Object? balance = freezed,Object? workspace = freezed,}) {
  return _then(_WalletTransactionSummary(
id: freezed == id ? _self.id : id // ignore: cast_nullable_to_non_nullable
as String?,walletName: freezed == walletName ? _self.walletName : walletName // ignore: cast_nullable_to_non_nullable
as String?,totalIn: freezed == totalIn ? _self.totalIn : totalIn // ignore: cast_nullable_to_non_nullable
as int?,totalOut: freezed == totalOut ? _self.totalOut : totalOut // ignore: cast_nullable_to_non_nullable
as int?,balance: freezed == balance ? _self.balance : balance // ignore: cast_nullable_to_non_nullable
as int?,workspace: freezed == workspace ? _self.workspace : workspace // ignore: cast_nullable_to_non_nullable
as String?,
  ));
}


}

// dart format on
