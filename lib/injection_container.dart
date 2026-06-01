import 'core/network/api_services.dart';

import 'core/network/dio_client.dart';
import 'core/network/network_info.dart';
import 'features/posts/data/data_sources/post_local_data_source.dart';
import 'features/posts/data/data_sources/remote_data_source.dart';
import 'features/posts/data/repo/post_repo_implement.dart';
import 'features/posts/domain/repo/post_repo.dart';
import 'features/posts/domain/use_cases/add_post.dart';
import 'features/posts/domain/use_cases/delete_post.dart';
import 'features/posts/domain/use_cases/get_all_posts.dart';
import 'features/posts/domain/use_cases/update_post.dart';
import 'features/posts/presentation/block/bloc/add_delete_update_post/bloc/add_delete_update_post_bloc.dart';
import 'features/posts/presentation/block/bloc/posts/posts_bloc.dart';
import 'package:get_it/get_it.dart';
import 'package:shared_preferences/shared_preferences.dart';

final sl = GetIt.instance;

Future<void> init() async {
  //! Bloc
  sl.registerFactory(() => PostsBloc(getAllPosts: sl()));
  sl.registerFactory(
    () => AddDeleteUpdatePostBloc(
      addPost: sl(),
      updatePost: sl(),
      deletePost: sl(),
    ),
  );

  //! UseCases
  sl.registerLazySingleton(() => GetAllPostsUsecase(sl()));
  sl.registerLazySingleton(() => AddPostUsecase(sl()));
  sl.registerLazySingleton(() => DeletePostUsecase(sl()));
  sl.registerLazySingleton(() => UpdatePostUsecase(sl()));

  //! Repository
  sl.registerLazySingleton<PostsRepository>(
    () => PostRepoImplement(
      remoteDataSource: sl(),
      localDataSource: sl(),
      networkInfo: sl(),
    ),
  );

  //! DataSources
  sl.registerLazySingleton<RemoteDataSource>(
    () => RemoteDataSourceImpl(apiService: sl()),
  );

  sl.registerLazySingleton<PostLocalDataSource>(
    () => PostLocalDataSourceImplement(sharedPreferences: sl()),
  );

  //! Core
  sl.registerLazySingleton<NetworkInfo>(() => NetworkInfoImpl());

  //! External
  final sharedPreferences = await SharedPreferences.getInstance();
  sl.registerSingleton(sharedPreferences);

  //! ApiService مهم
  sl.registerLazySingleton(() => ApiService());

  //! DioClient (اختياري هنا)
  sl.registerLazySingleton(() => DioClient());
}
