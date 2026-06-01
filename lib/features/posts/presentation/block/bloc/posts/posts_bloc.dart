// ignore_for_file: non_constant_identifier_names, type_literal_in_constant_pattern

import 'package:bloc/bloc.dart';
import 'package:clean_architec_app/core/error/Failures.dart';
import 'package:clean_architec_app/core/strings/error.dart';
import 'package:clean_architec_app/features/posts/domain/entites/post.dart';
import 'package:clean_architec_app/features/posts/domain/use_cases/get_all_posts.dart';
import 'package:dartz/dartz.dart';
import 'package:equatable/equatable.dart';
part 'posts_event.dart';
part 'posts_state.dart';

class PostsBloc extends Bloc<PostsEvent, PostsState> {
  final GetAllPostsUsecase getAllPosts;
  PostsBloc({required this.getAllPosts}) : super(PostsInitial()) {
    on<PostsEvent>((event, emit) async {
      print('Bloc Event: $event');
      if (event is GetAllPostsEvent || event is RefreshAllPostsEvent) {
        emit(LoadingPostsState());
        final failureOrPosts = await getAllPosts();
        print('Result from UseCase: $failureOrPosts');
        emit(mapFailureOrPostsToState(failureOrPosts));
      }
    });
  }
}

PostsState mapFailureOrPostsToState(Either<Failure, List<Post>> either) {
  return either.fold(
    (failure) => ErrorPostsState(message: mapFailureToMessage(failure)),
    (posts) => LoadedPostsState(posts: posts),
  );
}

String mapFailureToMessage(Failure failure) {
  switch (failure.runtimeType) {
    case ServerFailure:
      return SERVER_FAILURE_MESSAGE;
    case EmptyCacheFailure:
      return EMPTY_CACHE_FAILURE_MESSAGE;
    case OfflineFailure:
      return OFFLINE_FAILURE_MESSAGE;
    default:
      return "Unexpected Error, Please try again later.";
  }
}
