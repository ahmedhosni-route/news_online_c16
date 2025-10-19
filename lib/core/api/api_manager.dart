import 'package:dio/dio.dart';
import 'package:flutter/material.dart';
import 'package:news_online_c16/core/api/models/news_response.dart';
import 'package:news_online_c16/core/theme/app_colors.dart';
import 'package:news_online_c16/main.dart';

class ApiManager {
  static final _dio = Dio(
    BaseOptions(
      followRedirects: false,
      baseUrl: "https://newsapi.org/v2/",
      headers: {"x-api-key": "f556556720b043808f44291838842268"},
      validateStatus: (status) {
        print(status);
        if (status == 401) {
          Navigator.pushReplacement(navigatorKey.currentContext!,
              MaterialPageRoute(
            builder: (context) {
              return const Scaffold(
                backgroundColor: AppColors.black,
                body: Center(
                  child: Text(
                    "Log in",
                    style: TextStyle(fontSize: 40, color: Colors.white),
                  ),
                ),
              );
            },
          ));
        }

        return true;
      },
    ),
  );

  static Future<List<Articles>> getNews(String sourceId) async {
    try {
      var response = await _dio.get("everything?sources=$sourceId");
      if (response.statusCode == 200) {
        var data = NewsResponse.fromJson(response.data);
        return data.articles ?? [];
      } else {
        throw response.data;
      }
    } catch (e, s) {
      print(e);
      print(s);
      rethrow;
    }
  }

  static Future<List<Source>> getSources(String categoryId) async {
    try {
      var response = await _dio.get("top-headlines/sources",
          queryParameters: {"category": categoryId});
      List<Source> sources = [];
      if (response.statusCode == 200) {
        var data = response.data["sources"];
        for (var e in data) {
          sources.add(Source.fromJson(e));
        }
        return sources;
      } else {
        throw response.data;
      }
    } catch (e) {
      print(e);
      rethrow;
    }
  }
}
