import 'package:flutter/material.dart';
import 'package:news_app/features/search/search_controller.dart';
import 'package:provider/provider.dart';

import '../../core/constants/app_sizes.dart';
import '../bookmark/widgets/bookmark_action_button.dart';
import '../details/news_details_screen.dart';

class SearchScreen extends StatelessWidget {
  const SearchScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return ChangeNotifierProvider(
      create: (BuildContext context) {
        return SearchScreenController();
      },
      child: Scaffold(
        appBar: AppBar(title: Text("Search"), centerTitle: true),
        body: Consumer<SearchScreenController>(
          builder:
              (
                BuildContext context,
                SearchScreenController controller,
                Widget? _,
              ) {
                return Column(
                  children: <Widget>[
                    Padding(
                      padding: EdgeInsets.symmetric(
                        horizontal: AppSizes.w16,
                        vertical: AppSizes.h20,
                      ),
                      child: TextField(
                        controller: controller.searchController,
                        onChanged: (String value) {
                          controller.getEverything();
                        },
                        decoration: InputDecoration(
                          hintText: "Search",
                          suffixIcon: Icon(
                            Icons.search,
                            color: Color(0xFFA0A0A0),
                            size: AppSizes.r30,
                          ),
                        ),
                      ),
                    ),
                    Expanded(
                      child: ListView.separated(
                        padding: EdgeInsets.zero,
                        itemBuilder: (context, index) {
                          final model = controller.newsEverythingList[index];
                          return ListTile(
                            onTap: () {
                              Navigator.push(
                                context,
                                MaterialPageRoute(
                                  builder: (context) =>
                                      NewsDetailsScreen(model: model),
                                ),
                              );
                            },
                            leading: Icon(Icons.search, size: AppSizes.r20),
                            trailing: BookmarkActionButton(
                              article: model,
                              iconSize: AppSizes.r20,
                            ),
                            title: Text(
                              model.title,
                              maxLines: 1,
                              style: Theme.of(context).textTheme.titleMedium,
                            ),
                          );
                        },
                        separatorBuilder: (context, index) {
                          return Divider(color: Color(0xFFD1DAD6));
                        },
                        itemCount: controller.newsEverythingList.length,
                      ),
                    ),
                  ],
                );
              },
        ),
      ),
    );
  }
}
