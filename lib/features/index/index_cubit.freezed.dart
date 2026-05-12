// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'index_cubit.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// dart format off
T _$identity<T>(T value) => value;
/// @nodoc
mixin _$IndexState {

 int get index;
/// Create a copy of IndexState
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$IndexStateCopyWith<IndexState> get copyWith => _$IndexStateCopyWithImpl<IndexState>(this as IndexState, _$identity);



@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is IndexState&&(identical(other.index, index) || other.index == index));
}


@override
int get hashCode => Object.hash(runtimeType,index);

@override
String toString() {
  return 'IndexState(index: $index)';
}


}

/// @nodoc
abstract mixin class $IndexStateCopyWith<$Res>  {
  factory $IndexStateCopyWith(IndexState value, $Res Function(IndexState) _then) = _$IndexStateCopyWithImpl;
@useResult
$Res call({
 int index
});




}
/// @nodoc
class _$IndexStateCopyWithImpl<$Res>
    implements $IndexStateCopyWith<$Res> {
  _$IndexStateCopyWithImpl(this._self, this._then);

  final IndexState _self;
  final $Res Function(IndexState) _then;

/// Create a copy of IndexState
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? index = null,}) {
  return _then(_self.copyWith(
index: null == index ? _self.index : index // ignore: cast_nullable_to_non_nullable
as int,
  ));
}

}


/// Adds pattern-matching-related methods to [IndexState].
extension IndexStatePatterns on IndexState {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _IndexState value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _IndexState() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _IndexState value)  $default,){
final _that = this;
switch (_that) {
case _IndexState():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _IndexState value)?  $default,){
final _that = this;
switch (_that) {
case _IndexState() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( int index)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _IndexState() when $default != null:
return $default(_that.index);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( int index)  $default,) {final _that = this;
switch (_that) {
case _IndexState():
return $default(_that.index);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( int index)?  $default,) {final _that = this;
switch (_that) {
case _IndexState() when $default != null:
return $default(_that.index);case _:
  return null;

}
}

}

/// @nodoc


class _IndexState implements IndexState {
  const _IndexState(this.index);
  

@override final  int index;

/// Create a copy of IndexState
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$IndexStateCopyWith<_IndexState> get copyWith => __$IndexStateCopyWithImpl<_IndexState>(this, _$identity);



@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is _IndexState&&(identical(other.index, index) || other.index == index));
}


@override
int get hashCode => Object.hash(runtimeType,index);

@override
String toString() {
  return 'IndexState(index: $index)';
}


}

/// @nodoc
abstract mixin class _$IndexStateCopyWith<$Res> implements $IndexStateCopyWith<$Res> {
  factory _$IndexStateCopyWith(_IndexState value, $Res Function(_IndexState) _then) = __$IndexStateCopyWithImpl;
@override @useResult
$Res call({
 int index
});




}
/// @nodoc
class __$IndexStateCopyWithImpl<$Res>
    implements _$IndexStateCopyWith<$Res> {
  __$IndexStateCopyWithImpl(this._self, this._then);

  final _IndexState _self;
  final $Res Function(_IndexState) _then;

/// Create a copy of IndexState
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? index = null,}) {
  return _then(_IndexState(
null == index ? _self.index : index // ignore: cast_nullable_to_non_nullable
as int,
  ));
}


}

// dart format on
