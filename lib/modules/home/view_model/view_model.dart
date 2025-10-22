// import 'package:flutter/material.dart';
// import 'package:news_online_c16/core/api/api_manager.dart';
//
// import '../../../core/api/models/news_response.dart';
// import '../../../core/constant/category_data.dart';
//
// class HomeViewModel extends ChangeNotifier {
//   final ApiManager _apiManager = ApiManager();
//   CategoryData? selectedCategory;
//   Source? selectedSource;
//
//   List<Articles> articles = [];
//   List<Source> sources = [];
//
//   NewsViewState getNewsState = NewsViewState.loading;
//   NewsViewState getSourceState = NewsViewState.loading;
//
//   Future<void> init() async {
//     articles.clear();
//     sources.clear();
//     notifyListeners();
//     await getSources();
//     await getNews(null);
//   }
//
//   Future<void> getNews(String? sourceId) async {
//     getNewsState = NewsViewState.loading;
//     articles.clear();
//     notifyListeners();
//     try {
//       articles = await _apiManager.getNews(sourceId ?? selectedSource!.id!);
//       getNewsState = NewsViewState.success;
//       notifyListeners();
//     } catch (e) {
//       getNewsState = NewsViewState.error;
//       notifyListeners();
//       print(e);
//     }
//   }
//
//   Future<void> getSources() async {
//     getSourceState = NewsViewState.loading;
//     notifyListeners();
//     try {
//       sources = await _apiManager.getSources(selectedCategory!.id);
//       selectedSource = sources.first;
//       getSourceState = NewsViewState.success;
//       notifyListeners();
//     } catch (e) {
//       getSourceState = NewsViewState.error;
//       notifyListeners();
//       print(e);
//     }
//   }
//
//   void onSelectedCategory(CategoryData category) {
//     selectedCategory = category;
//     notifyListeners();
//   }
//
//   void setCategoryNull() {
//     selectedCategory = null;
//     notifyListeners();
//   }
//
//   void onSourceTap(int index) {
//     selectedSource = sources[index];
//     getNews(selectedSource!.id);
//     notifyListeners();
//   }
// }
//
// enum NewsViewState {
//   loading,
//   success,
//   error;
// }
