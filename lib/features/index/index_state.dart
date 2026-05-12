part of 'index_cubit.dart';

@freezed
abstract class IndexState with _$IndexState {
  const factory IndexState(int index) = _IndexState;
}