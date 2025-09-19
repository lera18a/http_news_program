import 'dart:convert';

import 'package:flutter/material.dart';
import 'package:http_news_program/api_key.dart';
import 'package:http_news_program/list_veiw_page.dart';
import 'package:http/http.dart' as http;
import 'package:http_news_program/news.dart';

const baseUrl = 'https://newsapi.org/v2/everything';

class NewsPage extends StatefulWidget {
  const NewsPage({super.key});

  @override
  State<NewsPage> createState() => _NewsPageState();
}

class _NewsPageState extends State<NewsPage> {
  List<News> _articles = [];
  bool _isLoading = true;

  _fetch() async {
    try {
      final response = await http.get(
        Uri.parse('$baseUrl?q=apple&apiKey=$apiKey'),
      );

      if (response.statusCode == 200) {
        final articlesJson =
            jsonDecode(response.body)['articles'] as List<dynamic>;
        // final news = News.fromJson(jsonDecode(response.body));
        final articles = articlesJson
            .map((e) => News.fromJson(e as Map<String, dynamic>))
            .toList();
        setState(() {
          _articles = articles;
          _isLoading = false;
        });
      } else {
        throw Exception(response.statusCode);
      }
    } catch (e) {
      print(e);
    }
  }

  @override
  void initState() {
    _fetch();
    super.initState();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: SafeArea(
        child: _isLoading
            ? const Center(child: CircularProgressIndicator())
            : ListViewPage(newsList: _articles),
      ),
    );
  }
}
