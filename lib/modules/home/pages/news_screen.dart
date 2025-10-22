import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:news_online_c16/core/api/api_manager.dart';
import 'package:news_online_c16/core/api/models/news_response.dart';
import 'package:news_online_c16/core/constant/category_data.dart';
import 'package:news_online_c16/modules/home/cubit/cubit.dart';
import 'package:news_online_c16/modules/home/cubit/state.dart';
import 'package:news_online_c16/modules/home/view_model/view_model.dart';
import 'package:provider/provider.dart';
import '../widgets/news_widget.dart';

class NewsScreen extends StatefulWidget {
  NewsScreen({super.key});

  @override
  State<NewsScreen> createState() => _NewsScreenState();
}

class _NewsScreenState extends State<NewsScreen> {
  late NewsCubit cubit;
  @override
  void initState() {
    super.initState();

    WidgetsBinding.instance.addPostFrameCallback(
      (timeStamp) {
        cubit.init();
      },
    );
  }

  @override
  Widget build(BuildContext context) {
    cubit = context.watch<NewsCubit>();
    return Column(
      children: [
        BlocConsumer<NewsCubit, NewsState>(
          listener: (context, state) {

          },
          builder: (context, state) {
            if (state is GetSourceSuccessState) {
              return DefaultTabController(
                length: cubit.sources.length,
                child: TabBar(
                  onTap: cubit.onSourceTap,
                  isScrollable: true,
                  unselectedLabelColor: Colors.white,
                  labelColor: Colors.white,
                  indicatorColor: Colors.white,
                  dividerColor: Colors.transparent,
                  tabAlignment: TabAlignment.start,
                  tabs: cubit.sources.map(
                    (e) {
                      return Tab(
                        text: e.name ?? "",
                      );
                    },
                  ).toList(),
                ),
              );
            } else if (state is GetSourceLoadingState) {
              return const Center(
                child: CircularProgressIndicator(),
              );
            } else if (state is GetSourceErrorState) {
              return const Text("error");
            } else {
              return const SizedBox();
            }
          },
          buildWhen: (previous, current) {
            return current is GetSourceSuccessState ||
                current is GetSourceLoadingState ||
                current is GetSourceErrorState;
          },
        ),
        BlocConsumer<NewsCubit, NewsState>(
          listener: (context, state) {
            if(state is GetNewsLoadingState){
              showModalBottomSheet(context: context, builder: (context) {
                return Center(child: CircularProgressIndicator());
              },);
            }
          },
          builder: (context, state) {
            if (state is GetNewsSuccessState) {
              return Expanded(
                  child: ListView.builder(
                itemCount: cubit.articles.length,
                itemBuilder: (context, index) {
                  var article = cubit.articles[index];
                  return NewsWidget(article: article);
                },
              ));
            } else if (state is GetNewsLoadingState) {
              return const Expanded(
                  child: Center(
                child: CircularProgressIndicator(),
              ));
            } else if (state is GetNewsErrorState) {
              return const Text("error");
            } else {
              return const SizedBox();
            }
          },
          buildWhen: (previous, current) {
            return current is GetNewsErrorState ||
                current is GetNewsLoadingState ||
                current is GetNewsSuccessState;
          },

        )
      ],
    );
  }
}
