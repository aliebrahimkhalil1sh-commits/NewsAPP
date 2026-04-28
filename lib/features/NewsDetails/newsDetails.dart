import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:gap/gap.dart';
import 'package:newsapp/core/constants/appcolor.dart';
import 'package:newsapp/features/home/models/newsModel.dart';
import 'package:newsapp/shared/CustomText.dart';
import 'package:url_launcher/url_launcher.dart';

class Newsdetails extends StatelessWidget {
  const Newsdetails({super.key, required this.newsmodel});
  final Newsmodel newsmodel;
  Future<void> openArticleUrl() async {
    final url = newsmodel.urlcontent;

    if (url == null || url.isEmpty) {
      return;
    }

    final uri = Uri.parse(url);

    await launchUrl(uri, mode: LaunchMode.externalApplication);
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Appcolor.primarycolor,
      appBar: AppBar(
        centerTitle: true,
        title: Customtext(
          text: "News details",
          fontsize: 30,
          color: Colors.black,
          weight: FontWeight.w500,
        ),
      ),
      body: Padding(
        padding: const EdgeInsets.symmetric(horizontal: 20),
        child: ListView(
          children: [
            Gap(10),

            Customtext(
              text: newsmodel.title,
              fontsize: 20,
              color: Colors.black,
              textOverflow: TextOverflow.visible,
              maxLines: 200,
              weight: FontWeight.bold,
            ),
            Gap(20),
            Divider(
              thickness: 1.5,
              color: Colors.blueGrey,
              height: 1,
              endIndent: 20,
              indent: 20,
            ),
            Image.network(newsmodel.image),
            Gap(20),
            Divider(
              thickness: 1.5,
              color: Colors.blueGrey,
              height: 1,
              endIndent: 20,
              indent: 20,
            ),

            Customtext(
              text: newsmodel.subtitle,
              fontsize: 22,
              color: Colors.black,
              textOverflow: TextOverflow.visible,
              maxLines: 200,
            ),
            Gap(20),
            Divider(
              thickness: 1.5,
              color: Colors.blueGrey,
              height: 1,
              endIndent: 20,
              indent: 20,
            ),
            Center(
              child: Customtext(
                text: "Content:",
                fontsize: 30,
                color: Colors.black,
                weight: FontWeight.w500,
              ),
            ),
            Gap(20),
            Customtext(
              text: newsmodel.content ?? "",
              fontsize: 20,
              color: Colors.black,
              textOverflow: TextOverflow.visible,
              maxLines: 200,
              weight: FontWeight.w600,
            ),
            Gap(10),

            Center(
              child: InkWell(
                onTap: openArticleUrl,
                borderRadius: BorderRadius.circular(32),
                child: Container(
                  width: 170,
                  height: 42,
                  alignment: Alignment.center,
                  decoration: BoxDecoration(
                    color: Colors.grey,
                    borderRadius: BorderRadius.circular(32),
                  ),
                  child: const Text(
                    "Read Article",
                    style: TextStyle(
                      fontStyle: FontStyle.italic,
                      fontSize: 20,
                      color: Colors.black,
                      fontWeight: FontWeight.w700,
                    ),
                  ),
                ),
              ),
            ),
            Gap(10),
            Divider(
              thickness: 1.5,
              color: Colors.blueGrey,
              height: 1,
              endIndent: 20,
              indent: 20,
            ),
          ],
        ),
      ),
    );
  }
}
