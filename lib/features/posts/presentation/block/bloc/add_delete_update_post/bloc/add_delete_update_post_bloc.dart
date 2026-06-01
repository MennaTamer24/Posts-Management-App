// ignore_for_file: type_literal_in_constant_pattern

import 'package:bloc/bloc.dart';
import 'package:clean_architec_app/core/strings/messages.dart';
import 'package:clean_architec_app/features/posts/domain/use_cases/update_post.dart';
import 'package:dartz/dartz.dart';
import 'package:equatable/equatable.dart';

import '../../../../../../../core/error/Failures.dart';
import '../../../../../../../core/strings/error.dart';
import '../../../../../domain/entites/post.dart';
import '../../../../../domain/use_cases/add_post.dart';
import '../../../../../domain/use_cases/delete_post.dart';

part 'add_delete_update_post_event.dart';
part 'add_delete_update_post_state.dart';

class AddDeleteUpdatePostBloc
    extends Bloc<AddDeleteUpdatePostEvent, AddDeleteUpdatePostState> {
  final AddPostUsecase addPost;
  final DeletePostUsecase deletePost;
  final UpdatePostUsecase updatePost;
  AddDeleteUpdatePostBloc({
    required this.addPost,
    required this.deletePost,
    required this.updatePost,
  }) : super(AddDeleteUpdatePostInitial()) {
    on<AddDeleteUpdatePostEvent>((event, emit) async {
      if (event is AddPostEvent) {
        emit(LoadingAddDeleteUpdatePostState());

        final failureOrDoneMessage = await addPost(event.post);

        emit(
          eitherDoneMessageOrErrorState(
            failureOrDoneMessage,
            ADD_SUCCESS_MESSAGE,
          ),
        );
      } else if (event is UpdatePostEvent) {
        emit(LoadingAddDeleteUpdatePostState());

        final failureOrDoneMessage = await updatePost(event.post);

        emit(
          eitherDoneMessageOrErrorState(
            failureOrDoneMessage,
            UPDATE_SUCCESS_MESSAGE,
          ),
        );
      } else if (event is DeletePostEvent) {
        emit(LoadingAddDeleteUpdatePostState());

        final failureOrDoneMessage = await deletePost(event.postId);

        emit(
          eitherDoneMessageOrErrorState(
            failureOrDoneMessage,
            DELETE_SUCCESS_MESSAGE,
          ),
        );
      }
    });
  }
}

AddDeleteUpdatePostState eitherDoneMessageOrErrorState(
  Either<Failure, Unit> either,
  String message,
) {
  return either.fold(
    (failure) =>
        ErrorAddDeleteUpdatePostState(message: mapFailureToMessage(failure)),
    (_) => MessageAddDeleteUpdatePostState(message: message),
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
      return "Unexpected Error , Please try again later .";
  }
}
