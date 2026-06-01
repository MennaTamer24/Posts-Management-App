import '../../domain/entites/post.dart';

class PostModel extends Post {
  const PostModel({
    // required
    super.id,
    required super.title,
    required super.body,
    required super.userId,
    super.tags,
    super.likes,
    super.dislikes,
    super.views,
  });

  factory PostModel.fromJson(Map<String, dynamic> json) {
    print('Parsing JSON: $json'); // 🔹 debug
    try {
      return PostModel(
        id: json['id'],
        title: json['title'],
        body: json['body'] ?? '',
        userId: json['userId'],
        tags: json['tags'] != null ? List<String>.from(json['tags']) : null,
        likes: json['reactions'] != null ? json['reactions']['likes'] : null,
        dislikes: json['reactions'] != null
            ? json['reactions']['dislikes']
            : null,
        views: json['views'] ?? 0,
      );
    } catch (e, st) {
      print('Error parsing PostModel: $e');
      print(st);
      rethrow;
    }
  }

  factory PostModel.fromEntity(Post post) {
    return PostModel(
      id: post.id,
      title: post.title,
      body: post.body,
      userId: post.userId,
      tags: post.tags,
      likes: post.likes,
      dislikes: post.dislikes,
      views: post.views,
    );
  }

  Map<String, dynamic> toJsonForAdd() {
    return {
      "title": title,
      //   "body": body,
      "userId": userId,
    };
  }

  Map<String, dynamic> toJsonForUpdate() {
    return {"title": title};
  }

  Map<String, dynamic> toJson() {
    return {
      "id": id,
      "title": title,
      "body": body,
      "userId": userId,
      "tags": tags,
      "reactions": {"likes": likes, "dislikes": dislikes},
      "views": views,
    };
  }
}
