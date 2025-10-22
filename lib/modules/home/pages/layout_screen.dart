import 'package:flutter/material.dart';
import 'package:news_online_c16/core/constant/category_data.dart';
import 'package:news_online_c16/core/theme/app_colors.dart';
import 'package:news_online_c16/modules/home/pages/news_screen.dart';
import 'package:news_online_c16/modules/home/view_model/view_model.dart';
import 'package:provider/provider.dart';

import '../widgets/category_widget.dart';

class LayoutScreen extends StatefulWidget {
  LayoutScreen({super.key});

  @override
  State<LayoutScreen> createState() => _LayoutScreenState();
}

class _LayoutScreenState extends State<LayoutScreen> {
 late HomeViewModel viewModel;

 @override
  void initState() {
    super.initState();
    viewModel = HomeViewModel();
  }

  @override
  Widget build(BuildContext context) {
    return ChangeNotifierProvider(
      create: (context) => viewModel,
      child: Consumer<HomeViewModel>(
        builder: (context, value, child) {
          return Scaffold(
            backgroundColor: AppColors.black,
            appBar: AppBar(
              iconTheme: const IconThemeData(color: AppColors.white),
              centerTitle: true,
              backgroundColor: Colors.transparent,
              surfaceTintColor: Colors.transparent,
              title: Text(
                viewModel.selectedCategory?.name ?? "Home",
                style: const TextStyle(color: AppColors.white),
              ),
              actions: const [Icon(Icons.search)],
            ),
            drawer: Drawer(
              backgroundColor: AppColors.black,
              child: Column(
                children: [
                  const DrawerHeader(
                    decoration: BoxDecoration(color: AppColors.white),
                    child: Center(
                      child: Text(
                        "News",
                        style: TextStyle(fontWeight: FontWeight.bold, fontSize: 34),
                      ),
                    ),
                  ),
                  ListTile(
                    onTap: () {
                      Navigator.pop(context);
                      viewModel.setCategoryNull();
                    },
                    trailing: const Icon(
                      Icons.arrow_forward_ios_rounded,
                      color: AppColors.white,
                    ),
                    title: const Text(
                      "Go to Home",
                      style: TextStyle(color: AppColors.white),
                    ),
                  )
                ],
              ),
            ),
            body: viewModel.selectedCategory == null
                ? ListView.builder(
                  itemCount: CategoryData.categories.length,
                  itemBuilder: (context, index) {
                    var category = CategoryData.categories[index];
                    return CategoryWidget(
                      onNavigate:viewModel.onSelectedCategory,
                      category: category,
                      isLeft: index % 2 == 0,
                    );
                  },
                )
                : NewsScreen(),
          );
        },
      ),
    );
  }
}
