// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'root_bloc.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// dart format off
T _$identity<T>(T value) => value;
/// @nodoc
mixin _$RootEvent {





@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is RootEvent);
}


@override
int get hashCode => runtimeType.hashCode;

@override
String toString() {
  return 'RootEvent()';
}


}

/// @nodoc
class $RootEventCopyWith<$Res>  {
$RootEventCopyWith(RootEvent _, $Res Function(RootEvent) __);
}


/// Adds pattern-matching-related methods to [RootEvent].
extension RootEventPatterns on RootEvent {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>({TResult Function( StartGlobalTimer value)?  startGlobalTimer,TResult Function( TickEvent value)?  tickEvent,TResult Function( FiveMinutesPassed value)?  fiveMinutesPassed,TResult Function( ShowSnackBarEvent value)?  showSnackBarEvent,required TResult orElse(),}){
final _that = this;
switch (_that) {
case StartGlobalTimer() when startGlobalTimer != null:
return startGlobalTimer(_that);case TickEvent() when tickEvent != null:
return tickEvent(_that);case FiveMinutesPassed() when fiveMinutesPassed != null:
return fiveMinutesPassed(_that);case ShowSnackBarEvent() when showSnackBarEvent != null:
return showSnackBarEvent(_that);case _:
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

@optionalTypeArgs TResult map<TResult extends Object?>({required TResult Function( StartGlobalTimer value)  startGlobalTimer,required TResult Function( TickEvent value)  tickEvent,required TResult Function( FiveMinutesPassed value)  fiveMinutesPassed,required TResult Function( ShowSnackBarEvent value)  showSnackBarEvent,}){
final _that = this;
switch (_that) {
case StartGlobalTimer():
return startGlobalTimer(_that);case TickEvent():
return tickEvent(_that);case FiveMinutesPassed():
return fiveMinutesPassed(_that);case ShowSnackBarEvent():
return showSnackBarEvent(_that);case _:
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>({TResult? Function( StartGlobalTimer value)?  startGlobalTimer,TResult? Function( TickEvent value)?  tickEvent,TResult? Function( FiveMinutesPassed value)?  fiveMinutesPassed,TResult? Function( ShowSnackBarEvent value)?  showSnackBarEvent,}){
final _that = this;
switch (_that) {
case StartGlobalTimer() when startGlobalTimer != null:
return startGlobalTimer(_that);case TickEvent() when tickEvent != null:
return tickEvent(_that);case FiveMinutesPassed() when fiveMinutesPassed != null:
return fiveMinutesPassed(_that);case ShowSnackBarEvent() when showSnackBarEvent != null:
return showSnackBarEvent(_that);case _:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>({TResult Function()?  startGlobalTimer,TResult Function()?  tickEvent,TResult Function()?  fiveMinutesPassed,TResult Function( String message)?  showSnackBarEvent,required TResult orElse(),}) {final _that = this;
switch (_that) {
case StartGlobalTimer() when startGlobalTimer != null:
return startGlobalTimer();case TickEvent() when tickEvent != null:
return tickEvent();case FiveMinutesPassed() when fiveMinutesPassed != null:
return fiveMinutesPassed();case ShowSnackBarEvent() when showSnackBarEvent != null:
return showSnackBarEvent(_that.message);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>({required TResult Function()  startGlobalTimer,required TResult Function()  tickEvent,required TResult Function()  fiveMinutesPassed,required TResult Function( String message)  showSnackBarEvent,}) {final _that = this;
switch (_that) {
case StartGlobalTimer():
return startGlobalTimer();case TickEvent():
return tickEvent();case FiveMinutesPassed():
return fiveMinutesPassed();case ShowSnackBarEvent():
return showSnackBarEvent(_that.message);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>({TResult? Function()?  startGlobalTimer,TResult? Function()?  tickEvent,TResult? Function()?  fiveMinutesPassed,TResult? Function( String message)?  showSnackBarEvent,}) {final _that = this;
switch (_that) {
case StartGlobalTimer() when startGlobalTimer != null:
return startGlobalTimer();case TickEvent() when tickEvent != null:
return tickEvent();case FiveMinutesPassed() when fiveMinutesPassed != null:
return fiveMinutesPassed();case ShowSnackBarEvent() when showSnackBarEvent != null:
return showSnackBarEvent(_that.message);case _:
  return null;

}
}

}

/// @nodoc


class StartGlobalTimer implements RootEvent {
  const StartGlobalTimer();
  






@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is StartGlobalTimer);
}


@override
int get hashCode => runtimeType.hashCode;

@override
String toString() {
  return 'RootEvent.startGlobalTimer()';
}


}




/// @nodoc


class TickEvent implements RootEvent {
  const TickEvent();
  






@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is TickEvent);
}


@override
int get hashCode => runtimeType.hashCode;

@override
String toString() {
  return 'RootEvent.tickEvent()';
}


}




/// @nodoc


class FiveMinutesPassed implements RootEvent {
  const FiveMinutesPassed();
  






@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is FiveMinutesPassed);
}


@override
int get hashCode => runtimeType.hashCode;

@override
String toString() {
  return 'RootEvent.fiveMinutesPassed()';
}


}




/// @nodoc


class ShowSnackBarEvent implements RootEvent {
  const ShowSnackBarEvent(this.message);
  

 final  String message;

/// Create a copy of RootEvent
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$ShowSnackBarEventCopyWith<ShowSnackBarEvent> get copyWith => _$ShowSnackBarEventCopyWithImpl<ShowSnackBarEvent>(this, _$identity);



@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is ShowSnackBarEvent&&(identical(other.message, message) || other.message == message));
}


@override
int get hashCode => Object.hash(runtimeType,message);

@override
String toString() {
  return 'RootEvent.showSnackBarEvent(message: $message)';
}


}

/// @nodoc
abstract mixin class $ShowSnackBarEventCopyWith<$Res> implements $RootEventCopyWith<$Res> {
  factory $ShowSnackBarEventCopyWith(ShowSnackBarEvent value, $Res Function(ShowSnackBarEvent) _then) = _$ShowSnackBarEventCopyWithImpl;
@useResult
$Res call({
 String message
});




}
/// @nodoc
class _$ShowSnackBarEventCopyWithImpl<$Res>
    implements $ShowSnackBarEventCopyWith<$Res> {
  _$ShowSnackBarEventCopyWithImpl(this._self, this._then);

  final ShowSnackBarEvent _self;
  final $Res Function(ShowSnackBarEvent) _then;

/// Create a copy of RootEvent
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') $Res call({Object? message = null,}) {
  return _then(ShowSnackBarEvent(
null == message ? _self.message : message // ignore: cast_nullable_to_non_nullable
as String,
  ));
}


}

/// @nodoc
mixin _$RootState {

 int get tick; bool get showFiveMinutesDialog; String? get snackbarMessage; int get snackbarId;
/// Create a copy of RootState
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$RootStateCopyWith<RootState> get copyWith => _$RootStateCopyWithImpl<RootState>(this as RootState, _$identity);



@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is RootState&&(identical(other.tick, tick) || other.tick == tick)&&(identical(other.showFiveMinutesDialog, showFiveMinutesDialog) || other.showFiveMinutesDialog == showFiveMinutesDialog)&&(identical(other.snackbarMessage, snackbarMessage) || other.snackbarMessage == snackbarMessage)&&(identical(other.snackbarId, snackbarId) || other.snackbarId == snackbarId));
}


@override
int get hashCode => Object.hash(runtimeType,tick,showFiveMinutesDialog,snackbarMessage,snackbarId);

@override
String toString() {
  return 'RootState(tick: $tick, showFiveMinutesDialog: $showFiveMinutesDialog, snackbarMessage: $snackbarMessage, snackbarId: $snackbarId)';
}


}

/// @nodoc
abstract mixin class $RootStateCopyWith<$Res>  {
  factory $RootStateCopyWith(RootState value, $Res Function(RootState) _then) = _$RootStateCopyWithImpl;
@useResult
$Res call({
 int tick, bool showFiveMinutesDialog, String? snackbarMessage, int snackbarId
});




}
/// @nodoc
class _$RootStateCopyWithImpl<$Res>
    implements $RootStateCopyWith<$Res> {
  _$RootStateCopyWithImpl(this._self, this._then);

  final RootState _self;
  final $Res Function(RootState) _then;

/// Create a copy of RootState
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? tick = null,Object? showFiveMinutesDialog = null,Object? snackbarMessage = freezed,Object? snackbarId = null,}) {
  return _then(_self.copyWith(
tick: null == tick ? _self.tick : tick // ignore: cast_nullable_to_non_nullable
as int,showFiveMinutesDialog: null == showFiveMinutesDialog ? _self.showFiveMinutesDialog : showFiveMinutesDialog // ignore: cast_nullable_to_non_nullable
as bool,snackbarMessage: freezed == snackbarMessage ? _self.snackbarMessage : snackbarMessage // ignore: cast_nullable_to_non_nullable
as String?,snackbarId: null == snackbarId ? _self.snackbarId : snackbarId // ignore: cast_nullable_to_non_nullable
as int,
  ));
}

}


/// Adds pattern-matching-related methods to [RootState].
extension RootStatePatterns on RootState {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _RootState value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _RootState() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _RootState value)  $default,){
final _that = this;
switch (_that) {
case _RootState():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _RootState value)?  $default,){
final _that = this;
switch (_that) {
case _RootState() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( int tick,  bool showFiveMinutesDialog,  String? snackbarMessage,  int snackbarId)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _RootState() when $default != null:
return $default(_that.tick,_that.showFiveMinutesDialog,_that.snackbarMessage,_that.snackbarId);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( int tick,  bool showFiveMinutesDialog,  String? snackbarMessage,  int snackbarId)  $default,) {final _that = this;
switch (_that) {
case _RootState():
return $default(_that.tick,_that.showFiveMinutesDialog,_that.snackbarMessage,_that.snackbarId);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( int tick,  bool showFiveMinutesDialog,  String? snackbarMessage,  int snackbarId)?  $default,) {final _that = this;
switch (_that) {
case _RootState() when $default != null:
return $default(_that.tick,_that.showFiveMinutesDialog,_that.snackbarMessage,_that.snackbarId);case _:
  return null;

}
}

}

/// @nodoc


class _RootState extends RootState {
  const _RootState({required this.tick, required this.showFiveMinutesDialog, this.snackbarMessage, required this.snackbarId}): super._();
  

@override final  int tick;
@override final  bool showFiveMinutesDialog;
@override final  String? snackbarMessage;
@override final  int snackbarId;

/// Create a copy of RootState
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$RootStateCopyWith<_RootState> get copyWith => __$RootStateCopyWithImpl<_RootState>(this, _$identity);



@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is _RootState&&(identical(other.tick, tick) || other.tick == tick)&&(identical(other.showFiveMinutesDialog, showFiveMinutesDialog) || other.showFiveMinutesDialog == showFiveMinutesDialog)&&(identical(other.snackbarMessage, snackbarMessage) || other.snackbarMessage == snackbarMessage)&&(identical(other.snackbarId, snackbarId) || other.snackbarId == snackbarId));
}


@override
int get hashCode => Object.hash(runtimeType,tick,showFiveMinutesDialog,snackbarMessage,snackbarId);

@override
String toString() {
  return 'RootState(tick: $tick, showFiveMinutesDialog: $showFiveMinutesDialog, snackbarMessage: $snackbarMessage, snackbarId: $snackbarId)';
}


}

/// @nodoc
abstract mixin class _$RootStateCopyWith<$Res> implements $RootStateCopyWith<$Res> {
  factory _$RootStateCopyWith(_RootState value, $Res Function(_RootState) _then) = __$RootStateCopyWithImpl;
@override @useResult
$Res call({
 int tick, bool showFiveMinutesDialog, String? snackbarMessage, int snackbarId
});




}
/// @nodoc
class __$RootStateCopyWithImpl<$Res>
    implements _$RootStateCopyWith<$Res> {
  __$RootStateCopyWithImpl(this._self, this._then);

  final _RootState _self;
  final $Res Function(_RootState) _then;

/// Create a copy of RootState
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? tick = null,Object? showFiveMinutesDialog = null,Object? snackbarMessage = freezed,Object? snackbarId = null,}) {
  return _then(_RootState(
tick: null == tick ? _self.tick : tick // ignore: cast_nullable_to_non_nullable
as int,showFiveMinutesDialog: null == showFiveMinutesDialog ? _self.showFiveMinutesDialog : showFiveMinutesDialog // ignore: cast_nullable_to_non_nullable
as bool,snackbarMessage: freezed == snackbarMessage ? _self.snackbarMessage : snackbarMessage // ignore: cast_nullable_to_non_nullable
as String?,snackbarId: null == snackbarId ? _self.snackbarId : snackbarId // ignore: cast_nullable_to_non_nullable
as int,
  ));
}


}

// dart format on
