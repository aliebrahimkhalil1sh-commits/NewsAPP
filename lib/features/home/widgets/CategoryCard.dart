import 'package:flutter/material.dart';
import 'package:newsapp/features/home/models/CategoryModel.dart';
import 'package:newsapp/shared/CustomText.dart';

class Categorycard extends StatelessWidget {
  const Categorycard({super.key, required this.categorymodel});
  final Categorymodel categorymodel;

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.only(right: 8),
      child: GestureDetector(
        onTap: categorymodel.ontap,
        child: Container(
          width: 150,
          height: 100,
          decoration: BoxDecoration(
            borderRadius: BorderRadius.circular(10),
            color: Colors.amber,
            image: DecorationImage(image: AssetImage(categorymodel.image), fit: BoxFit.fill),
          ),
          child: Center(
            child: Customtext(text: categorymodel.title, color: Colors.white, fontsize: 20),
          ),
        ),
      ),
    );
  }
}
