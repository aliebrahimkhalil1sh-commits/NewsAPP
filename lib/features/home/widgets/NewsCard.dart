import 'package:flutter/material.dart';
import 'package:gap/gap.dart';
import 'package:newsapp/features/home/models/newsModel.dart';
import 'package:newsapp/shared/CustomText.dart';

class Newscard extends StatelessWidget {
  const Newscard({super.key, required this.newsmodel, required this.onclickDetials});
  final Newsmodel newsmodel;
  final Function() onclickDetials;

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 5, vertical: 5),
      child: GestureDetector(
        onTap: onclickDetials,
        child: SizedBox(
          width: double.infinity,
          height: 250,
          child: Card(
            color: Colors.transparent,
            elevation: 2,
            child: Column(
              children: [
                ClipRRect(
                  borderRadius: BorderRadius.circular(12),
                  child: Image.network(
                    newsmodel.image,
                    height: 150,
                    width: double.infinity,
                    fit: BoxFit.cover,
                    errorBuilder: (context, error, stackTrace) {
                      return Image.asset(
                        "assets/7.webp",
                        height: 130,
                        width: double.infinity,
                        fit: BoxFit.cover,
                      );
                    },
                  ),
                ),
                Gap(12),
                Customtext(
                  text: newsmodel.title,
                  fontsize: 20,
                  weight: FontWeight.bold,
                ),
                Gap(2),
                Customtext(
                  text: newsmodel.subtitle,
                  fontsize: 15,
                  weight: FontWeight.w400,
                  maxLines: 2,
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}
