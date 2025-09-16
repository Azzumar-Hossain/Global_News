import 'dart:convert';
import 'package:global_news/data/models/news_model.dart';
import 'package:http/http.dart' as http;

class NewsRepository {
  final String apiKey = "acdd4dd908cef2780f07d918d0a1c7c9";
  final String baseUrl = "https://gnews.io/api/v4";

  Future<List<NewsArticle>> fetchTopHeadlines({
    String category = "general",
  }) async {
    final response = await http.get(
      Uri.parse("$baseUrl/top-headlines?category=$category&apikey=$apiKey"),
    );

    if (response.statusCode == 200) {
      final data = jsonDecode(response.body);
      final List articles = data["articles"];
      return articles.map((e) => NewsArticle.fromJson(e)).toList();
    } else {
      throw Exception("Failed to load news: ${response.statusCode}");
    }
  }
}
