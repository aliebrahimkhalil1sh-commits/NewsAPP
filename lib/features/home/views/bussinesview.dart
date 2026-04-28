import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:newsapp/features/NewsDetails/newsDetails.dart';
import 'package:newsapp/features/home/data/servicesNews.dart';
import 'package:newsapp/features/home/models/newsModel.dart';
import 'package:newsapp/features/home/widgets/NewsCard.dart';
import 'package:newsapp/features/home/widgets/categorylist.dart';
import 'package:newsapp/shared/CustomText.dart';

class Bussinesviews extends StatelessWidget {
  Bussinesviews({super.key});

  final ServicesNews servicesNews = ServicesNews();

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        backgroundColor: const Color.fromARGB(255, 143, 178, 207),
        title: Center(
          child: Center(
            child: Customtext(
              text: "business News",
              fontsize: 30,
              weight: FontWeight.bold,
            ),
          ),
        ),
      ),
      body: CustomScrollView(
        slivers: [
          SliverToBoxAdapter(child: Categorylist()),

          SliverToBoxAdapter(
            child: FutureBuilder<List<Newsmodel>>(
              future: servicesNews.getbusinessNews(),
              builder: (context, snapshot) {
                if (snapshot.connectionState == ConnectionState.waiting) {
                  return const Center(child: CupertinoActivityIndicator());
                }

                if (snapshot.hasError) {
                  return Center(
                    child: Text("Something went wrong: ${snapshot.error}"),
                  );
                }

                final articles = snapshot.data ?? [];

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
            ),
          ),
        ],
      ),
    );
  }
}
