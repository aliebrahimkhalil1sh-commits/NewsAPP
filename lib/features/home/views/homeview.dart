import 'package:flutter/material.dart';
import 'package:newsapp/features/home/views/generalview.dart';
import 'package:newsapp/features/home/widgets/categorylist.dart';
import 'package:newsapp/shared/CustomText.dart';

class Homeview extends StatefulWidget {
  const Homeview({super.key});

  @override
  State<Homeview> createState() => _HomeviewState();
}

class _HomeviewState extends State<Homeview> {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        backgroundColor: const Color.fromARGB(255, 143, 178, 207),
        title: Center(
          child: Customtext(
            text: "General News",
            fontsize: 30,
            weight: FontWeight.bold,
          ),
        ),
      ),
      body: CustomScrollView(
        slivers: [
          SliverToBoxAdapter(
            child: Categorylist(),
          ),
          SliverToBoxAdapter(
            child: Generalview(),
          ),
        ],
      ),
    );
  }
}