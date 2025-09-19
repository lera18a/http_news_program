import 'package:flutter/material.dart';
import 'package:http_news_program/news.dart';
import 'package:url_launcher/url_launcher.dart';

class ListViewPage extends StatelessWidget {
  final List<News> newsList;
  const ListViewPage({super.key, required this.newsList});

  @override
  Widget build(BuildContext context) {
    return ListView.builder(
      itemCount: newsList.length,
      physics: BouncingScrollPhysics(),
      padding: EdgeInsets.symmetric(horizontal: 10, vertical: 20),
      itemBuilder: (context, index) {
        return Column(
          children: [
            OnePageNews(news: newsList[index]),
            SizedBox(height: 15),
          ],
        );
      },
    );
  }
}

class OnePageNews extends StatelessWidget {
  const OnePageNews({super.key, required this.news});
  final News news;

  @override
  Widget build(BuildContext context) {
    return Container(
      width: 400,

      decoration: BoxDecoration(
        color: Colors.blue.shade100,
        borderRadius: BorderRadius.circular(10),
      ),
      child: TextButton(
        onPressed: () async {
          if (news.url != null) await launchUrl(Uri.parse(news.url!));
        },
        child: Column(
          mainAxisAlignment: MainAxisAlignment.start,
          children: [
            if (news.urlToImage != null)
              Image.network(
                news.urlToImage!,
                errorBuilder: (context, error, stackTrace) => SizedBox(),
              ),

            TextWidget(text: news.author ?? 'Failed to load author'),

            TextWidget(text: news.title),

            TextWidget(text: news.publishedAt.toString()),
          ],
        ),
      ),
    );
  }
}

class TextWidget extends StatelessWidget {
  const TextWidget({super.key, required this.text});
  final String text;
  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.all(5.0),
      child: Text(
        text,
        style: TextStyle(
          fontSize: 20,
          fontWeight: FontWeight.w500,
          color: Colors.black,
        ),
      ),
    );
  }
}
