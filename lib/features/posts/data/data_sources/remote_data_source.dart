import 'package:clean_architec_app/core/error/exceptions.dart'; // ServerException
import 'package:dartz/dartz.dart';
import '../../../../core/network/api_services.dart';
import '../models/post_model.dart';

abstract class RemoteDataSource {
  Future<List<PostModel>> getAllPosts();
  Future<Unit> addPost(PostModel postModel);
  Future<Unit> updatePost(PostModel postModel);
  Future<Unit> deletePost(int postId);
}

class RemoteDataSourceImpl implements RemoteDataSource {
  final ApiService apiService;

  RemoteDataSourceImpl({required this.apiService});

  @override
  Future<List<PostModel>> getAllPosts() async {
    try {
      final response = await apiService.get('posts');
      print('Response from API: $response'); // للتأكد
      final posts = (response['posts'] as List)
          .map((json) => PostModel.fromJson(json))
          .toList();
      return posts;
    } catch (error) {
      print('Error in RemoteDataSourceImpl: $error');
      throw ServerException();
    }
  }

  @override
  Future<Unit> addPost(PostModel postModel) async {
    try {
      await apiService.post('posts/add', postModel.toJsonForAdd());
      return unit;
    } catch (error) {
      throw ServerException();
    }
  }

  @override
  Future<Unit> updatePost(PostModel postModel) async {
    try {
      await apiService.put(
        'posts/${postModel.id}',
        postModel.toJsonForUpdate(),
      );
      return unit;
    } catch (error) {
      throw ServerException();
    }
  }

  @override
  Future<Unit> deletePost(int postId) async {
    try {
      await apiService.delete('posts/$postId', {});
      return unit;
    } catch (error) {
      throw ServerException();
    }
  }
}
