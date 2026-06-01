import 'package:equatable/equatable.dart';

class Post extends Equatable {
  final int? id;
  final String title;
  final String body;
  final int userId;
  final List<String>? tags;
  final int? likes;
  final int? dislikes;
  final int? views;

  const Post({
    this.id,
    required this.title,
    required this.body,
    required this.userId,
    this.tags,
    this.likes,
    this.dislikes,
    this.views,
  });

  @override
  List<Object?> get props => [title, body, likes, views];
}


// import 'package:equatable/equatable.dart';

// class Post extends Equatable {
//   final int id;
//   final String title;
//   final String body;
//   final List<String> tags;
//   final ReactionsEntity reactions;
//   final int views;
//   final int userId;

//   Post({
//     required this.id,
//     required this.title,
//     required this.body,
//     required this.tags,
//     required this.reactions,
//     required this.views,
//     required this.userId,
//   });
  
//   @override
//   List<Object?> get props => [
//         id,
//         title,
//         body,
//         tags,
//         reactions,
//         views,
//         userId,
//       ];
// }

// class PostsResponseEntity {
//   final List<Post> posts;
//   final int total;
//   final int skip;
//   final int limit;

//   PostsResponseEntity({
//     required this.posts,
//     required this.total,
//     required this.skip,
//     required this.limit,
//   });
// }

// class ReactionsEntity extends Equatable {
//   final int likes;
//   final int dislikes;

//   ReactionsEntity({
//     required this.likes,
//     required this.dislikes,
//   });

//   @override
//   List<Object?> get props => [likes, dislikes];
// }