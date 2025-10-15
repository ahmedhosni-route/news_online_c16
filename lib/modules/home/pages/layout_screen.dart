import 'package:flutter/material.dart';
import 'package:news_online_c16/core/api/api_manager.dart';
import 'package:news_online_c16/core/theme/app_colors.dart';

class LayoutScreen extends StatelessWidget {
  LayoutScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.black,
      body: Column(
        children: [
          Expanded(
            child: FutureBuilder(
              future: ApiManager.getNews(),
              builder: (context, snapshot) {
                if (snapshot.connectionState == ConnectionState.waiting) {
                  return const Center(
                    child: CircularProgressIndicator(
                      color: Colors.white,
                    ),
                  );
                } else if (snapshot.hasError) {
                  return Center(
                      child: Text(
                    snapshot.error.toString(),
                    style: const TextStyle(color: Colors.white),
                  ));
                }else{
                  var articles = snapshot.data??[];
                  return ListView.builder(itemBuilder: (context, index) {
                    return Padding(
                      padding: const EdgeInsets.all(8.0),
                      child: Column(
                        children: [
                          Image.network(articles[index].urlToImage??""),
                          Text(articles[index].title??"",style: const TextStyle(
                            color: Colors.white
                          ),),
                        ],
                      ),
                    );
                  },);
                }
              },
            ),
          )
        ],
      ),
    );
  }
}
