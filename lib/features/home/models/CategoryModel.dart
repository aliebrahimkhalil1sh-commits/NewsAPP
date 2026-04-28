import 'package:flutter/cupertino.dart';

class Categorymodel {
  final String title;
  final String image;
  final VoidCallback ontap;

  Categorymodel({
    required this.title,
    required this.image,
    required this.ontap,
  });
}