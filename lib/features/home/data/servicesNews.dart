import 'package:dio/dio.dart';
import 'package:newsapp/features/home/models/newsModel.dart';

class ServicesNews {
  final Dio dio = Dio();

  Future<List<Newsmodel>> getSportsNews() async {
    Response response = await dio.get(
      "https://newsapi.org/v2/top-headlines?country=us&category=sports&apiKey=25fcb65874224bbc88d3be6466836015",
    );

    Map<String, dynamic> jsonData = response.data;
    List<dynamic> articles = jsonData["articles"];

    List<Newsmodel> newsList = articles
        .map((map) => Newsmodel.fromJson(map))
        .toList();

    return newsList;
  }

  Future<List<Newsmodel>> getgeneralNews() async {
    Response response = await dio.get(
      "https://newsapi.org/v2/top-headlines?country=us&category=general&apiKey=25fcb65874224bbc88d3be6466836015",
    );

    Map<String, dynamic> jsonData = response.data;
    List<dynamic> articles = jsonData["articles"];

    List<Newsmodel> newsList = articles
        .map((map) => Newsmodel.fromJson(map))
        .toList();

    return newsList;
  }

  Future<List<Newsmodel>> gethealthNews() async {
    Response response = await dio.get(
      "https://newsapi.org/v2/top-headlines?country=us&category=health&apiKey=25fcb65874224bbc88d3be6466836015",
    );

    Map<String, dynamic> jsonData = response.data;
    List<dynamic> articles = jsonData["articles"];

    List<Newsmodel> newsList = articles
        .map((map) => Newsmodel.fromJson(map))
        .toList();

    return newsList;
  }

  Future<List<Newsmodel>> getentertainmentNews() async {
    Response response = await dio.get(
      "https://newsapi.org/v2/top-headlines?country=us&category=entertainment&apiKey=25fcb65874224bbc88d3be6466836015",
    );

    Map<String, dynamic> jsonData = response.data;
    List<dynamic> articles = jsonData["articles"];

    List<Newsmodel> newsList = articles
        .map((map) => Newsmodel.fromJson(map))
        .toList();

    return newsList;
  }

  Future<List<Newsmodel>> getbusinessNews() async {
    Response response = await dio.get(
      "https://newsapi.org/v2/top-headlines?country=us&category=business&apiKey=25fcb65874224bbc88d3be6466836015",
    );

    Map<String, dynamic> jsonData = response.data;
    List<dynamic> articles = jsonData["articles"];

    List<Newsmodel> newsList = articles
        .map((map) => Newsmodel.fromJson(map))
        .toList();

    return newsList;
  }

  Future<List<Newsmodel>> getscienceNews() async {
    Response response = await dio.get(
      "https://newsapi.org/v2/top-headlines?country=us&category=science&apiKey=25fcb65874224bbc88d3be6466836015",
    );

    Map<String, dynamic> jsonData = response.data;
    List<dynamic> articles = jsonData["articles"];

    List<Newsmodel> newsList = articles
        .map((map) => Newsmodel.fromJson(map))
        .toList();

    return newsList;
  }

  Future<List<Newsmodel>> gettechnologyNews() async {
    Response response = await dio.get(
      "https://newsapi.org/v2/top-headlines?country=us&category=technology&apiKey=25fcb65874224bbc88d3be6466836015",
    );

    Map<String, dynamic> jsonData = response.data;
    List<dynamic> articles = jsonData["articles"];

    List<Newsmodel> newsList = articles
        .map((map) => Newsmodel.fromJson(map))
        .toList();

    return newsList;
  }
}