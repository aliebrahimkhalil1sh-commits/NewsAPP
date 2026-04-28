import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:newsapp/features/NewsDetails/newsDetails.dart';
import 'package:newsapp/features/home/data/servicesNews.dart';
import 'package:newsapp/features/home/models/newsModel.dart';
import 'package:newsapp/features/home/widgets/NewsCard.dart';

class Generalview extends StatelessWidget {
  Generalview({super.key});

  final ServicesNews servicesNews = ServicesNews();

  @override
  Widget build(BuildContext context) {
    return FutureBuilder<List<Newsmodel>>(
      future: servicesNews.getgeneralNews(),
      builder: (context, snapshot) {
        if (snapshot.connectionState == ConnectionState.waiting) {
          return const Padding(
            padding: EdgeInsets.all(30),
            child: Center(child: CupertinoActivityIndicator()),
          );
        }

        if (snapshot.hasError) {
          return Padding(
            padding: const EdgeInsets.all(20),
            child: Center(
              child: Text("Something went wrong: ${snapshot.error}"),
            ),
          );
        }

        final articles = snapshot.data ?? [];

        if (articles.isEmpty) {
          return const Padding(
            padding: EdgeInsets.all(20),
            child: Center(child: Text("No news found")),
          );
        }

        return ListView.builder(
          physics: const NeverScrollableScrollPhysics(),
          shrinkWrap: true,
          itemCount: articles.length,
          itemBuilder: (context, index) {
            final news = articles[index];

            return Newscard(
              newsmodel: news,
              onclickDetials: () {
                Navigator.pushReplacement(
                  context,
                  MaterialPageRoute(
                    builder: (context) => Newsdetails(newsmodel: news),
                  ),
                );
              },
            );
          },
        );
      },
    );
  }
}
