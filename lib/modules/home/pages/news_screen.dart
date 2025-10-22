import 'package:flutter/material.dart';
import 'package:news_online_c16/core/api/api_manager.dart';
import 'package:news_online_c16/core/api/models/news_response.dart';
import 'package:news_online_c16/core/constant/category_data.dart';
import 'package:news_online_c16/modules/home/view_model/view_model.dart';
import 'package:provider/provider.dart';
import '../widgets/news_widget.dart';

class NewsScreen extends StatefulWidget {
  NewsScreen({super.key});

  @override
  State<NewsScreen> createState() => _NewsScreenState();
}

class _NewsScreenState extends State<NewsScreen> {
  late HomeViewModel viewModel;
  @override
  void initState() {
    super.initState();

    WidgetsBinding.instance.addPostFrameCallback(
      (timeStamp) {
        viewModel.init();
      },
    );
  }

  @override
  Widget build(BuildContext context) {
    viewModel = Provider.of<HomeViewModel>(context);
    return Column(
      children: [
        switch (viewModel.getSourceState) {
          NewsViewState.loading => const Center(
              child: CircularProgressIndicator(),
            ),
          NewsViewState.success => DefaultTabController(
              length: viewModel.sources.length,
              child: TabBar(
                onTap: viewModel.onSourceTap,
                isScrollable: true,
                unselectedLabelColor: Colors.white,
                labelColor: Colors.white,
                indicatorColor: Colors.white,
                dividerColor: Colors.transparent,
                tabAlignment: TabAlignment.start,
                tabs: viewModel.sources.map(
                  (e) {
                    return Tab(
                      text: e.name ?? "",
                    );
                  },
                ).toList(),
              ),
            ),
          NewsViewState.error => const Center(
              child: Text("error"),
            ),
        },
        Expanded(
            child: switch (viewModel.getNewsState) {
          NewsViewState.loading => const Center(
              child: CircularProgressIndicator(),
            ),
          NewsViewState.success => ListView.builder(
              itemCount: viewModel.articles.length,
              itemBuilder: (context, index) {
                var article = viewModel.articles[index];
                return NewsWidget(article: article);
              },
            ),
          NewsViewState.error => const Center(
              child: Text("error"),
            ),
        }),
      ],
    );
  }
}
