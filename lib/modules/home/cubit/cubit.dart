import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:news_online_c16/modules/home/cubit/state.dart';

import '../../../core/api/api_manager.dart';
import '../../../core/api/models/news_response.dart';
import '../../../core/constant/category_data.dart';

class NewsCubit extends Cubit<NewsState> {
  NewsCubit() : super(InitState());

  final ApiManager _apiManager = ApiManager();
  CategoryData? selectedCategory;
  Source? selectedSource;

  List<Articles> articles = [];
  List<Source> sources = [];

  Future<void> init() async {
    articles.clear();
    sources.clear();
    await getSources();
    await getNews(null);
  }

  Future<void> getNews(String? sourceId) async {
    articles.clear();
    emit(GetNewsLoadingState());
    try {
      articles = await _apiManager.getNews(sourceId ?? selectedSource!.id!);
      emit(GetNewsSuccessState());
    } catch (e) {
      emit(GetNewsErrorState());

      print(e);
    }
  }

  Future<void> getSources() async {
    emit(GetSourceLoadingState());

    try {
      sources = await _apiManager.getSources(selectedCategory!.id);
      selectedSource = sources.first;
      emit(GetSourceSuccessState());
    } catch (e) {
      emit(GetSourceErrorState());
      print(e);
    }
  }

  void onSelectedCategory(CategoryData category) {
    selectedCategory = category;
    emit(OnChangeCategory());
  }

  void setCategoryNull() {
    selectedCategory = null;
    emit(OnChangeCategory());

  }

  void onSourceTap(int index) {
    selectedSource = sources[index];
    getNews(selectedSource!.id);
  }

  void changeState(){
    emit(ChangeState());
  }
}
