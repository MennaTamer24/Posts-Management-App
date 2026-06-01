import 'package:dartz/dartz.dart';

import '../../../../core/error/Failures.dart';
import '../../../../core/network/network_info.dart';
import '../../domain/entites/post.dart';
import '../../domain/repo/post_repo.dart';
import '../data_sources/post_local_data_source.dart';
import '../data_sources/remote_data_source.dart';
import '../models/post_model.dart';

class PostRepoImplement implements PostsRepository {
  final RemoteDataSource remoteDataSource;
  final PostLocalDataSource localDataSource;
  final NetworkInfo networkInfo;

  PostRepoImplement({
    required this.remoteDataSource,
    required this.localDataSource,
    required this.networkInfo,
  });

  // ================= GET ALL POSTS =================
  @override
  Future<Either<Failure, List<Post>>> getAllPosts() async {
    try {
      // جلب البيانات من الريموت دايمًا في أول fetch
      final posts = await remoteDataSource.getAllPosts();

      // حفظهم في الكاش
      final postModels = posts
          .map((post) => PostModel.fromEntity(post))
          .toList();
      await localDataSource.cachePosts(postModels);

      return Right(posts);
    } catch (e) {
      print("Error fetching from remote: $e");
      // fallback للبوستات المخزنة في الكاش
      try {
        final cachedPosts = await localDataSource.getCachedPosts();
        if (cachedPosts.isNotEmpty) {
          return Right(cachedPosts);
        } else {
          return Left(EmptyCacheFailure());
        }
      } catch (cacheError) {
        return Left(EmptyCacheFailure());
      }
    }
  }

  // ================= ADD POST =================
  @override
  Future<Either<Failure, Unit>> addPost(Post post) async {
    final postModel = PostModel.fromEntity(post);
    return await _getMessage(() => remoteDataSource.addPost(postModel));
  }

  // ================= UPDATE POST =================
  @override
  Future<Either<Failure, Unit>> updatePost(Post post) async {
    final postModel = PostModel.fromEntity(post);
    return await _getMessage(() => remoteDataSource.updatePost(postModel));
  }

  // ================= DELETE POST =================
  @override
  Future<Either<Failure, Unit>> deletePost(int id) async {
    return await _getMessage(() => remoteDataSource.deletePost(id));
  }

  // ================= SHARED METHOD =================
  Future<Either<Failure, Unit>> _getMessage(
    Future<Unit> Function() deleteOrUpdateOrAddPost,
  ) async {
    final connected = await networkInfo.isConnected;
    print("Connected: $connected");

    if (connected) {
      try {
        await deleteOrUpdateOrAddPost();
        print("Operation succeeded");
        return const Right(unit);
      } catch (e) {
        print("Server Exception: $e");
        return Left(ServerFailure());
      }
    } else {
      print("Offline: لا يوجد اتصال");
      return Left(OfflineFailure());
    }
  }
}

// class PostRepoTest implements PostsRepository {
//   final RemoteDataSource remoteDataSource;
//   final PostLocalDataSource localDataSource;

//   PostRepoTest({required this.remoteDataSource, required this.localDataSource});

//   @override
//   Future<Either<Failure, List<Post>>> getAllPosts() async {
//     try {
//       print("Fetching posts from API...");
//       final posts = await remoteDataSource.getAllPosts();
//       print("Posts fetched from API: ${posts.length}"); // عدد البوستات
//       await localDataSource.cachePosts(
//         posts.map((e) => PostModel.fromEntity(e)).toList(),
//       );
//       print("Posts cached successfully.");
//       return Right(posts);
//     } catch (e) {
//       print("Error fetching posts: $e");
//       try {
//         print("Trying to fetch cached posts...");
//         final cachedPosts = await localDataSource.getCachedPosts();
//         if (cachedPosts.isNotEmpty) {
//           print("Cached posts found: ${cachedPosts.length}");
//           return Right(cachedPosts);
//         } else {
//           print("No cached posts found.");
//           return Left(EmptyCacheFailure());
//         }
//       } catch (cacheError) {
//         print("Error fetching cache: $cacheError");
//         return Left(EmptyCacheFailure());
//       }
//     }
//   }

//   @override
//   Future<Either<Failure, Unit>> addPost(Post post) async {
//     print("Add post called: ${post.title}");
//     return Right(unit);
//   }

//   @override
//   Future<Either<Failure, Unit>> updatePost(Post post) async {
//     print("Update post called: ${post.title}");
//     return Right(unit);
//   }

//   @override
//   Future<Either<Failure, Unit>> deletePost(int id) async {
//     print("Delete post called: $id");
//     return Right(unit);
//   }
// }
