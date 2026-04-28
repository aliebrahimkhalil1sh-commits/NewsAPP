import 'package:flutter/material.dart';
import 'package:newsapp/features/home/models/CategoryModel.dart';
import 'package:newsapp/features/home/views/bussinesview.dart';
import 'package:newsapp/features/home/views/entertainmentview.dart';
import 'package:newsapp/features/home/views/healthview.dart';
import 'package:newsapp/features/home/views/homeview.dart';
import 'package:newsapp/features/home/views/scienceview.dart';
import 'package:newsapp/features/home/views/sportsView.dart';
import 'package:newsapp/features/home/views/techview.dart';
import 'package:newsapp/features/home/widgets/CategoryCard.dart';

class Categorylist extends StatelessWidget {
  Categorylist({super.key});

  @override
  Widget build(BuildContext context) {
    final List<Categorymodel> categories = [
      Categorymodel(
        title: "sports",
        image: "assets/sports.jpg",
        ontap: () {
          Navigator.pushReplacement(
            context,
            MaterialPageRoute(builder: (context) => Sportsviews()),
          );
        },
      ),
      Categorymodel(
        title: "business",
        image: "assets/business.jpg",
        ontap: () {
          Navigator.pushReplacement(
            context,
            MaterialPageRoute(builder: (context) => Bussinesviews()),
          );
        },
      ),
      Categorymodel(
        title: "General",
        image: "assets/general.jpg",
        ontap: () {
          Navigator.pushReplacement(
            context,
            MaterialPageRoute(builder: (context) => Homeview()),
          );
        },
      ),
      Categorymodel(
        title: "health",
        image: "assets/health.jpg",
        ontap: () {
          Navigator.pushReplacement(
            context,
            MaterialPageRoute(builder: (context) => HealthViews()),
          );
        },
      ),
      Categorymodel(
        title: "science",
        image: "assets/science.jpg",
        ontap: () {
          Navigator.pushReplacement(
            context,
            MaterialPageRoute(builder: (context) => Scienceviews()),
          );
        },
      ),
      Categorymodel(
        title: "entertainment",
        image: "assets/entertaiment.jpg",
        ontap: () {
          Navigator.pushReplacement(
            context,
            MaterialPageRoute(builder: (context) => Entertainmentviews()),
          );
        },
      ),
      Categorymodel(
        title: "Technology",
        image: "assets/technology.jpeg",
        ontap: () {
          Navigator.pushReplacement(
            context,
            MaterialPageRoute(builder: (context) => Techviews()),
          );
        },
      ),
    ];

    return Padding(
      padding: const EdgeInsets.all(10),
      child: SizedBox(
        height: 100,

        child: ListView.builder(
          shrinkWrap: true,
          scrollDirection: Axis.horizontal,
          itemCount: categories.length,
          itemBuilder: (context, index) {
            return Categorycard(categorymodel: categories[index]);
          },
        ),
      ),
    );
  }
}
