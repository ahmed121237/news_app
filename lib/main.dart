import 'package:dio/dio.dart';
import 'package:flutter/material.dart';
import 'package:news_app/View/home_view.dart';

void main() {
  getNews();
  runApp(const NewsApp());
}

final dio = Dio();

void getNews() async {
  final response = await dio.get(
    'https://newsapi.org/v2/top-headlines?apiKey=4625807772044bb6b3699e94b40865cc&category=business',
  );
  print(response);
}

class NewsApp extends StatelessWidget {
  const NewsApp({super.key});

  @override
  Widget build(BuildContext context) {
    return const MaterialApp(
      debugShowCheckedModeBanner: false,
      home: HomeView(),
    );
  }
}
