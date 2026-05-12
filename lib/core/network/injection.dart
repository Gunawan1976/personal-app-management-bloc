import 'dart:io';
import 'package:dio/dio.dart';
import 'package:dio/io.dart';
import 'package:get_it/get_it.dart';

// Import semua file BLoC, UseCase, Repo, dan Service Anda
import 'package:vcc_remake_bloc/features/home_page/data/implements/home_repository_implements.dart';
import 'package:vcc_remake_bloc/features/home_page/data/sources/home_api_services.dart';
import 'package:vcc_remake_bloc/features/home_page/domain/repositories/home_repositories.dart';
import 'package:vcc_remake_bloc/features/home_page/domain/use_cases/produk_usecase.dart';
import 'package:vcc_remake_bloc/features/home_page/presentation/home/home_bloc.dart';
import '../constant.dart';
import 'logging_interceptor.dart';

final locator = GetIt.instance;

/// Fungsi setup tunggal untuk DI

Future<void> setupLocator() async {

  final dio = await _createDio();

  // Register dependencies
  // locator.registerLazySingleton<PersistCookieJar>(() => cookieJar);
  locator.registerLazySingleton<Dio>(() => dio);
  locator.registerLazySingleton<LoggingInterceptors>(
        () => LoggingInterceptors(dio: dio),
  );

  setupDependencies();
}

Future<Dio> _createDio() async {
  final options = BaseOptions(
    connectTimeout: const Duration(minutes: 1),
    receiveTimeout: const Duration(minutes: 1),
    baseUrl: Constant.BASE_URL,
  );

  final dio = Dio(options);

  dio.httpClientAdapter = IOHttpClientAdapter(
    createHttpClient: () {
      final client = HttpClient(context: SecurityContext(withTrustedRoots: false));
      client.badCertificateCallback = (X509Certificate cert, String host, int port) => true;
      return client;
    },
    validateCertificate: (certificate, host, port) => true,
  );

  dio.interceptors.add(LoggingInterceptors(dio: dio,));

  return dio;
}

Future<void> setupDependencies() async {
  // --- Daftarkan Fitur Login ---

  // Data

  ///GetProduk
  locator.registerLazySingleton<HomeApiServices>(
        () => HomeApiServiceImpl(locator<Dio>()), // Pastikan ServiceImpl mengambil Dio
  );

  locator.registerLazySingleton<HomeRepository>(
        () => HomeRepositoryImp(homeApiServices:  locator<HomeApiServices>()),
  );

  // Domain
  locator.registerLazySingleton(
        () => GetProdukUseCase(locator<HomeRepository>()),
  );

  // Presentation
  locator.registerFactory<HomeBloc>(
        () => HomeBloc(getProdukUseCase: locator<GetProdukUseCase>()),
  );

  ///GetSingleProduk
}