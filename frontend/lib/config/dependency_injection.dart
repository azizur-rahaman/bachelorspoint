import 'package:dio/dio.dart';
import 'package:flutter_secure_storage/flutter_secure_storage.dart';
import 'package:get_it/get_it.dart';
import '../core/api/api_client.dart';
import '../core/api/auth_interceptor.dart';
import '../core/utils/local_storage_service.dart';
import '../features/auth/data/datasources/auth_remote_data_source.dart';
import '../features/auth/data/datasources/auth_remote_data_source_impl.dart';
import '../features/auth/data/repositories/auth_repository_impl.dart';
import '../features/auth/domain/repositories/auth_repository.dart';
import '../features/auth/domain/usecases/login_usecase.dart';
import '../features/auth/domain/usecases/logout_usecase.dart';
import '../features/auth/domain/usecases/signup_usecase.dart';
import '../features/auth/presentation/providers/auth_provider.dart';
import '../features/mess/data/datasources/mess_remote_data_source.dart';
import '../features/mess/data/repositories/mess_repository_impl.dart';
import '../features/mess/domain/repositories/mess_repository.dart';
import '../features/mess/domain/usecases/create_mess_usecase.dart';
import '../features/mess/domain/usecases/get_mess_usecase.dart';
import '../features/mess/domain/usecases/join_mess_usecase.dart';
import '../features/mess/presentation/providers/mess_provider.dart';
import '../features/social/data/datasources/social_remote_data_source.dart';
import '../features/social/data/repositories/social_repository_impl.dart';
import '../features/social/domain/repositories/social_repository.dart';
import '../features/social/domain/usecases/create_post_usecase.dart';
import '../features/social/domain/usecases/get_feed_usecase.dart';
import '../features/social/domain/usecases/toggle_like_usecase.dart';
import '../features/social/domain/usecases/upload_post_image_usecase.dart';
import '../features/social/presentation/providers/social_provider.dart';

final sl = GetIt.instance;

Future<void> initDI() async {
  // Core services
  sl.registerLazySingleton(() => const FlutterSecureStorage());
  sl.registerLazySingleton(() => LocalStorageService(sl()));
  sl.registerLazySingleton(() => AuthInterceptor(sl()));
  
  final dio = Dio();
  dio.interceptors.add(sl<AuthInterceptor>());
  sl.registerLazySingleton(() => dio);
  
  sl.registerLazySingleton(() => ApiClient(sl()));

  // Features - Auth
  // Data sources
  sl.registerLazySingleton<AuthRemoteDataSource>(
    () => AuthRemoteDataSourceImpl(sl()),
  );

  // Repository
  sl.registerLazySingleton<AuthRepository>(
    () => AuthRepositoryImpl(sl(), sl()),
  );

  // Use cases
  sl.registerLazySingleton(() => LoginUseCase(sl()));
  sl.registerLazySingleton(() => SignupUseCase(sl()));
  sl.registerLazySingleton(() => LogoutUseCase(sl()));

  // Presentation
  sl.registerFactory(
    () => AuthProvider(
      loginUseCase: sl(),
      signupUseCase: sl(),
      logoutUseCase: sl(),
      localStorageService: sl(),
    ),
  );

  // Features - Mess
  // Data sources
  sl.registerLazySingleton<MessRemoteDataSource>(
    () => MessRemoteDataSourceImpl(sl()),
  );

  // Repository
  sl.registerLazySingleton<MessRepository>(
    () => MessRepositoryImpl(sl()),
  );

  // Use cases
  sl.registerLazySingleton(() => CreateMessUseCase(sl()));
  sl.registerLazySingleton(() => JoinMessUseCase(sl()));
  sl.registerLazySingleton(() => GetMessUseCase(sl()));

  // Presentation
  sl.registerFactory(
    () => MessProvider(
      createMessUseCase: sl(),
      joinMessUseCase: sl(),
      getMessUseCase: sl(),
    ),
  );

  // Features - Social
  // Data sources
  sl.registerLazySingleton<SocialRemoteDataSource>(
    () => SocialRemoteDataSourceImpl(sl()),
  );

  // Repository
  sl.registerLazySingleton<SocialRepository>(
    () => SocialRepositoryImpl(sl()),
  );

  // Use cases
  sl.registerLazySingleton(() => CreatePostUseCase(sl()));
  sl.registerLazySingleton(() => GetFeedUseCase(sl()));
  sl.registerLazySingleton(() => ToggleLikeUseCase(sl()));
  sl.registerLazySingleton(() => UploadPostImageUseCase(sl()));

  // Presentation
  sl.registerFactory(
    () => SocialProvider(
      createPostUseCase: sl(),
      getFeedUseCase: sl(),
      toggleLikeUseCase: sl(),
      uploadPostImageUseCase: sl(),
    ),
  );
}
