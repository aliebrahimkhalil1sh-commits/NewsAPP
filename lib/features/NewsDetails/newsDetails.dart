import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:gap/gap.dart';
import 'package:newsapp/core/constants/appcolor.dart';
import 'package:newsapp/features/home/models/newsModel.dart';
import 'package:newsapp/shared/CustomText.dart';

class Newsdetails extends StatelessWidget {
  const Newsdetails({super.key, required this.newsmodel});
  final Newsmodel newsmodel;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Appcolor.primarycolor,
      appBar: AppBar(),
      body: Padding(
        padding: const EdgeInsets.symmetric(horizontal: 20),
        child: ListView(
          children: [
            Gap(10),
            Center(
              child: Customtext(
                text: "News details",
                fontsize: 40,
                color: Colors.white70,
                weight: FontWeight.w500,
              ),
            ),
            Gap(30),
            Divider(
              thickness: 1.5,
              color: Colors.blueGrey,
              height: 1,
              endIndent: 20,
              indent: 20,
            ),

            Customtext(
              text: newsmodel.title,
              fontsize: 25,
              color: Colors.black,
              textOverflow: TextOverflow.visible,
              maxLines: 20,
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
              fontsize: 25,
              color: Colors.black,
              textOverflow: TextOverflow.visible,
              maxLines: 20,
            ),
            Gap(20),
            Divider(
              thickness: 1.5,
              color: Colors.blueGrey,
              height: 1,
              endIndent: 20,
              indent: 20,
            ),
            Customtext(
              text: newsmodel.content ?? "No content ",
              fontsize: 25,
              color: Colors.black,
              textOverflow: TextOverflow.visible,
              maxLines: 20,
               weight: FontWeight.w600,
            ),
            Gap(20),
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
