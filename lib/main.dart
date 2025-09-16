import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'data/repository/news_repository.dart';
import 'logic/bloc/news_bloc.dart';
import 'presentation/screens/home_screen.dart';

void main() {
  final newsRepository = NewsRepository();
  runApp(MyApp(newsRepository: newsRepository));
}

class MyApp extends StatelessWidget {
  final NewsRepository newsRepository;
  const MyApp({super.key, required this.newsRepository});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      title: 'News App',
      home: BlocProvider(
        create: (_) => NewsBloc(newsRepository),
        child: const HomeScreen(),
      ),
    );
  }
}
