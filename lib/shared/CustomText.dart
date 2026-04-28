import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';

class Customtext extends StatelessWidget {
  const Customtext({
    super.key,
    required this.text,
    this.fontsize,
    this.color,
    this.weight,
    this.maxLines,
    this.textOverflow,
  });
  final String text;
  final double? fontsize;
  final FontWeight? weight;
  final Color? color;
  final int? maxLines;
  final dynamic textOverflow;

  @override
  Widget build(BuildContext context) {
    return Text(
      text,
      maxLines: maxLines,
      style: TextStyle(
        overflow: textOverflow ?? TextOverflow.ellipsis,
        fontSize: fontsize ?? 12,
        color: color ?? Colors.black,
        fontWeight: weight,
      ),
    );
  }
}
