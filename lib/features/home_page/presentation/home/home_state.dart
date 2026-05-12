part of 'home_bloc.dart';

@freezed
abstract class HomeState with _$HomeState {
  const factory HomeState({
    @Default(LoadingState.initial) LoadingState status,
    ProdukEntities? produk,
    List<ProductEntities>? listProduk,
    String? error,
    @Default(1) int page,
    @Default(false) bool hasReachedMax,
  }) = _HomeState;
}
