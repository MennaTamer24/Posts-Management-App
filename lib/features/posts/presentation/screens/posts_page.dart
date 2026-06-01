import '../../../../core/widgets/loading_widget.dart';
import '../block/bloc/posts/posts_bloc.dart';
import 'post_add_update_page.dart';
import '../widgets/posts_page/message_display_widget.dart';
import '../widgets/posts_page/post_list_widget.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

class PostsPage extends StatelessWidget {
  const PostsPage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: buildAppbar(),
      body: buildBody(),
      floatingActionButton: buildFloatingBtn(context),
    );
  }
}

AppBar buildAppbar() => AppBar(title: Text('Posts'));

Widget buildBody() {
  return Padding(
    padding: const EdgeInsets.all(10),
    child: BlocBuilder<PostsBloc, PostsState>(
      builder: (context, state) {
        if (state is LoadingPostsState) {
          return LoadingWidget();
        } else if (state is LoadedPostsState) {
          return RefreshIndicator(
            onRefresh: () => onRefresh(context),
            child: PostListWidget(posts: state.posts),
          );
        } else if (state is ErrorPostsState) {
          return MessageDisplayWidget(message: state.message);
        }
        return LoadingWidget();
      },
    ),
  );
}

Future<void> onRefresh(BuildContext context) async {
  BlocProvider.of<PostsBloc>(context).add(RefreshAllPostsEvent());
}

Widget buildFloatingBtn(BuildContext context) {
  return FloatingActionButton(
    onPressed: () {
      Navigator.push(
        context,
        MaterialPageRoute(
          builder: (_) => PostAddUpdatePage(isUpdatePost: false),
        ),
      );
    },
    child: Icon(Icons.add),
  );
}
