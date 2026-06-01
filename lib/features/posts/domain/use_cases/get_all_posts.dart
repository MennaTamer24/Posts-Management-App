import '../../../../core/error/Failures.dart';
import '../entites/post.dart';
import '../repo/post_repo.dart';
import 'package:dartz/dartz.dart';

class GetAllPostsUsecase {
  final PostsRepository repository;

  GetAllPostsUsecase(this.repository);

  Future<Either<Failure, List<Post>>> call() async {
    return await repository.getAllPosts();
  }
}
