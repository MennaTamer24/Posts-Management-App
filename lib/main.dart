import 'core/app_theme.dart';
import 'features/posts/presentation/block/bloc/add_delete_update_post/bloc/add_delete_update_post_bloc.dart';
import 'features/posts/presentation/block/bloc/posts/posts_bloc.dart';
import 'features/posts/presentation/screens/posts_page.dart';
import 'injection_container.dart' as di;
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

void main() async {
  WidgetsFlutterBinding.ensureInitialized();
  await di.init();
  print('Dependency injection complete, starting app...');
  runApp(MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MultiBlocProvider(
      providers: [
        BlocProvider(
          create: (_) => di.sl<PostsBloc>()..add(GetAllPostsEvent()),
        ),
        BlocProvider(create: (_) => di.sl<AddDeleteUpdatePostBloc>()),
      ],
      child: MaterialApp(
        debugShowCheckedModeBanner: false,
        home: PostsPage(),
        theme: appTheme,
      ),
    );
  }
}
