import 'package:dartz/dartz.dart';

import '../../../../core/error/Failures.dart';
import '../entites/post.dart';
import '../repo/post_repo.dart';

class UpdatePostUsecase {
  final PostsRepository repository;

  UpdatePostUsecase(this.repository);

  Future<Either<Failure, Unit>> call(Post post) async {
    return await repository.updatePost(post);
  }
}
