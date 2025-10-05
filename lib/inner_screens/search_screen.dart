// // import 'package:flutter/material.dart';

// // import 'package:flutter_iconly/flutter_iconly.dart';
// // import 'package:flutter_staggered_grid_view/flutter_staggered_grid_view.dart';
// // import 'package:news_app_rest_api/core/models/news_model.dart';
// // import 'package:news_app_rest_api/widgets/empty_screen.dart';
// // import 'package:news_app_rest_api/widgets/vertical_spacing.dart';

// // import '../core/consts/vars.dart';

// // class SearchScreen extends StatefulWidget {
// //   const SearchScreen({super.key});

// //   @override
// //   State<SearchScreen> createState() => _SearchScreenState();
// // }

// // class _SearchScreenState extends State<SearchScreen> {
// //   late final TextEditingController _searchTextController;
// //   late final FocusNode focusNode;
// //   @override
// //   void initState() {
// //     super.initState();
// //     _searchTextController = TextEditingController();
// //     focusNode = FocusNode();
// //   }

// //   List<NewsModel>? searchList = [];
// //   bool isSearching = false;
// //   @override
// //   void dispose() {
// //     if (mounted) {
// //       _searchTextController.dispose();
// //       focusNode.dispose();
// //     }
// //     super.dispose();
// //   }

// //   @override
// //   Widget build(BuildContext context) {
// //     // Size size = Utils(context).getScreenSize;
// //     //   final Color color = Utils(context).getColor;
// //     // final newsProvider = Provider.of<NewsProvider>(context);//
// //     return SafeArea(
// //       child: GestureDetector(
// //         onTap: () {
// //           FocusScope.of(context).unfocus();
// //         },
// //         child: Scaffold(
// //           body: Column(
// //             children: [
// //               Padding(
// //                 padding: const EdgeInsets.all(8.0),
// //                 child: Row(
// //                   children: [
// //                     GestureDetector(
// //                       onTap: () {
// //                         focusNode.unfocus();
// //                         Navigator.pop(context);
// //                       },
// //                       child: const Icon(IconlyLight.arrowLeft2),
// //                     ),
// //                     Flexible(
// //                       child: TextField(
// //                         focusNode: focusNode,
// //                         controller: _searchTextController,
// //                         //   style: TextStyle(color: color),
// //                         autofocus: true,
// //                         textInputAction: TextInputAction.search,
// //                         keyboardType: TextInputType.text,
// //                         onEditingComplete: () async {
// //                           // searchList = await newsProvider.searchNewsProvider(
// //                           //   query: _searchTextController.text,
// //                           // );
// //                           // isSearching = true;
// //                           // focusNode.unfocus();
// //                           // setState(() {});
// //                         },
// //                         decoration: InputDecoration(
// //                           contentPadding: const EdgeInsets.only(bottom: 8 / 5),
// //                           hintText: "Search",
// //                           enabledBorder: InputBorder.none,
// //                           focusedBorder: InputBorder.none,
// //                           suffix: Padding(
// //                             padding: const EdgeInsets.symmetric(horizontal: 5),
// //                             child: GestureDetector(
// //                               onTap: () {
// //                                 _searchTextController.clear();
// //                                 focusNode.unfocus();
// //                                 isSearching = false;
// //                                 // searchList =[];
// //                                 searchList!.clear();
// //                                 setState(() {});
// //                               },
// //                               child: const Icon(
// //                                 Icons.close,
// //                                 size: 18,
// //                                 color: Colors.red,
// //                               ),
// //                             ),
// //                           ),
// //                         ),
// //                       ),
// //                     ),
// //                   ],
// //                 ),
// //               ),
// //               const VerticalSpacing(10),
// //               if (!isSearching && searchList!.isEmpty)
// //                 Expanded(
// //                   child: Padding(
// //                     padding: const EdgeInsets.all(8.0),
// //                     child: MasonryGridView.count(
// //                       itemCount: searchKeywords.length,
// //                       crossAxisCount: 4,
// //                       mainAxisSpacing: 4,
// //                       crossAxisSpacing: 4,
// //                       itemBuilder: (context, index) {
// //                         return GestureDetector(
// //                           onTap: () async {
// //                             // searchList = await newsProvider.searchNewsProvider(
// //                             //   query: _searchTextController.text,
// //                             // );
// //                             isSearching = true;
// //                             focusNode.unfocus();
// //                             _searchTextController.text = searchKeywords[index];
// //                             setState(() {});
// //                           },
// //                           child: Container(
// //                             margin: const EdgeInsets.all(4.0),
// //                             decoration: BoxDecoration(
// //                               border: Border.all(),
// //                               borderRadius: BorderRadius.circular(30),
// //                             ),
// //                             child: Padding(
// //                               padding: const EdgeInsets.all(8.0),
// //                               child: Center(
// //                                 child: FittedBox(
// //                                   child: Text(searchKeywords[index]),
// //                                 ),
// //                               ),
// //                             ),
// //                           ),
// //                         );
// //                       },
// //                     ),
// //                   ),
// //                 ),
// //               if (isSearching && searchList!.isEmpty)
// //                 const Expanded(
// //                   child: EmptyNewsWidget(
// //                     text: "Ops! No resuls found",
// //                     imagePath: 'assets/images/search.png',
// //                   ),
// //                 ),
// //               // if (searchList != null && searchList!.isNotEmpty)
// //               //   Expanded(
// //               //     child: ListView.builder(
// //               //       itemCount: searchList!.length,
// //               //       itemBuilder: (ctx, index) {
// //               //         return ChangeNotifierProvider.value(
// //               //           value: searchList![index],
// //               //           child: const ArticlesWidget(),
// //               //         );
// //               //       },
// //               //     ),
// //               //   ),
// //             ],
// //           ),
// //         ),
// //       ),
// //     );
// //   }
// // }
// import 'package:flutter/material.dart';
// import 'package:flutter_iconly/flutter_iconly.dart';
// import 'package:flutter_staggered_grid_view/flutter_staggered_grid_view.dart';
// import 'package:flutter_bloc/flutter_bloc.dart';
// import 'package:news_app_rest_api/core/cubits/news_cubit/news_cubit.dart';

// import 'package:news_app_rest_api/core/models/news_model.dart';
// import 'package:news_app_rest_api/widgets/empty_screen.dart';
// import 'package:news_app_rest_api/widgets/vertical_spacing.dart';
// import '../core/consts/vars.dart';

// class SearchScreen extends StatefulWidget {
//   const SearchScreen({super.key});

//   @override
//   State<SearchScreen> createState() => _SearchScreenState();
// }

// class _SearchScreenState extends State<SearchScreen> {
//   late final TextEditingController _searchTextController;
//   late final FocusNode focusNode;

//   @override
//   void initState() {
//     super.initState();
//     _searchTextController = TextEditingController();
//     focusNode = FocusNode();
//   }

//   List<NewsModel>? searchList = [];
//   bool isSearching = false;

//   @override
//   void dispose() {
//     if (mounted) {
//       _searchTextController.dispose();
//       focusNode.dispose();
//     }
//     super.dispose();
//   }

//   @override
//   Widget build(BuildContext context) {
//     final newsCubit = context.read<NewsCubit>();

//     return SafeArea(
//       child: GestureDetector(
//         onTap: () {
//           FocusScope.of(context).unfocus();
//         },
//         child: Scaffold(
//           body: Column(
//             children: [
//               Padding(
//                 padding: const EdgeInsets.all(8.0),
//                 child: Row(
//                   children: [
//                     GestureDetector(
//                       onTap: () {
//                         focusNode.unfocus();
//                         Navigator.pop(context);
//                       },
//                       child: const Icon(IconlyLight.arrowLeft2),
//                     ),
//                     Flexible(
//                       child: TextField(
//                         focusNode: focusNode,
//                         controller: _searchTextController,
//                         autofocus: true,
//                         textInputAction: TextInputAction.search,
//                         keyboardType: TextInputType.text,
//                         onEditingComplete: () async {
//                           if (_searchTextController.text.trim().isNotEmpty) {
//                             await newsCubit.searchNews(
//                               _searchTextController.text,
//                             );
//                             setState(() {
//                               isSearching = true;
//                             });
//                           }
//                         },
//                         decoration: InputDecoration(
//                           contentPadding: const EdgeInsets.only(bottom: 8 / 5),
//                           hintText: "Search",
//                           enabledBorder: InputBorder.none,
//                           focusedBorder: InputBorder.none,
//                           suffix: Padding(
//                             padding: const EdgeInsets.symmetric(horizontal: 5),
//                             child: GestureDetector(
//                               onTap: () {
//                                 _searchTextController.clear();
//                                 focusNode.unfocus();
//                                 isSearching = false;
//                                 searchList!.clear();
//                                 setState(() {});
//                               },
//                               child: const Icon(
//                                 Icons.close,
//                                 size: 18,
//                                 color: Colors.red,
//                               ),
//                             ),
//                           ),
//                         ),
//                       ),
//                     ),
//                   ],
//                 ),
//               ),
//               const VerticalSpacing(10),
//               if (!isSearching && searchList!.isEmpty)
//                 Expanded(
//                   child: Padding(
//                     padding: const EdgeInsets.all(8.0),
//                     child: MasonryGridView.count(
//                       itemCount: searchKeywords.length,
//                       crossAxisCount: 4,
//                       mainAxisSpacing: 4,
//                       crossAxisSpacing: 4,
//                       itemBuilder: (context, index) {
//                         return GestureDetector(
//                           onTap: () async {
//                             _searchTextController.text = searchKeywords[index];
//                             await newsCubit.searchNews(searchKeywords[index]);
//                             setState(() {
//                               isSearching = true;
//                             });
//                             focusNode.unfocus();
//                           },
//                           child: Container(
//                             margin: const EdgeInsets.all(4.0),
//                             decoration: BoxDecoration(
//                               border: Border.all(),
//                               borderRadius: BorderRadius.circular(30),
//                             ),
//                             child: Padding(
//                               padding: const EdgeInsets.all(8.0),
//                               child: Center(
//                                 child: FittedBox(
//                                   child: Text(searchKeywords[index]),
//                                 ),
//                               ),
//                             ),
//                           ),
//                         );
//                       },
//                     ),
//                   ),
//                 ),
//               if (isSearching)
//                 Expanded(
//                   child: BlocBuilder<NewsCubit, NewsState>(
//                     builder: (context, state) {
//                       if (state is NewsLoading) {
//                         return const Center(child: CircularProgressIndicator());
//                       } else if (state is NewsFailure) {
//                         return Center(child: Text(state.errMessage));
//                       } else if (state is NewsSuccess) {
//                         final articles = state.news.articles;
//                         if (articles!.isEmpty) {
//                           return const EmptyNewsWidget(
//                             text: "Ops! No results found",
//                             imagePath: 'assets/images/search.png',
//                           );
//                         }
//                         return ListView.builder(
//                           itemCount: articles.length,
//                           itemBuilder: (ctx, index) {
//                             return ListTile(
//                               leading: articles[index].urlToImage != null
//                                   ? Image.network(
//                                       articles[index].urlToImage!,
//                                       width: 100,
//                                       fit: BoxFit.cover,
//                                     )
//                                   : const Icon(Icons.image_not_supported),
//                               title: Text(articles[index].title ?? ""),
//                               subtitle: Text(articles[index].description ?? ""),
//                             );
//                           },
//                         );
//                       }
//                       return const SizedBox();
//                     },
//                   ),
//                 ),
//               if (isSearching && searchList!.isEmpty)
//                 const Expanded(
//                   child: EmptyNewsWidget(
//                     text: "Ops! No results found",
//                     imagePath: 'assets/images/search.png',
//                   ),
//                 ),
//             ],
//           ),
//         ),
//       ),
//     );
//   }
// }
import 'package:flutter/material.dart';
import 'package:flutter_iconly/flutter_iconly.dart';
import 'package:flutter_staggered_grid_view/flutter_staggered_grid_view.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:news_app_rest_api/core/cubits/news_cubit/news_cubit.dart';

import 'package:news_app_rest_api/core/models/news_model.dart';
import 'package:news_app_rest_api/widgets/articles_widget.dart';
import 'package:news_app_rest_api/widgets/empty_screen.dart';
import 'package:news_app_rest_api/widgets/vertical_spacing.dart';
import '../core/consts/vars.dart';

class SearchScreen extends StatefulWidget {
  const SearchScreen({super.key});

  @override
  State<SearchScreen> createState() => _SearchScreenState();
}

class _SearchScreenState extends State<SearchScreen> {
  late final TextEditingController _searchTextController;
  late final FocusNode focusNode;

  bool isSearching = false;

  @override
  void initState() {
    super.initState();
    _searchTextController = TextEditingController();
    focusNode = FocusNode();
  }

  @override
  void dispose() {
    _searchTextController.dispose();
    focusNode.dispose();
    super.dispose();
  }

  void _startSearch(String query) async {
    if (query.trim().isEmpty) return;

    setState(() {
      isSearching = true;
    });

    final newsCubit = context.read<NewsCubit>();
    await newsCubit.searchNews(query);

    focusNode.unfocus();
  }

  @override
  Widget build(BuildContext context) {
    final newsCubit = context.read<NewsCubit>();

    return SafeArea(
      child: GestureDetector(
        onTap: () {
          FocusScope.of(context).unfocus();
        },
        child: Scaffold(
          body: Column(
            children: [
              Padding(
                padding: const EdgeInsets.all(8.0),
                child: Row(
                  children: [
                    GestureDetector(
                      onTap: () {
                        focusNode.unfocus();
                        Navigator.pop(context);
                      },
                      child: const Icon(IconlyLight.arrowLeft2),
                    ),
                    Flexible(
                      child: TextField(
                        focusNode: focusNode,
                        controller: _searchTextController,
                        autofocus: true,
                        textInputAction: TextInputAction.search,
                        keyboardType: TextInputType.text,
                        onEditingComplete: () {
                          _startSearch(_searchTextController.text);
                        },
                        decoration: InputDecoration(
                          contentPadding: const EdgeInsets.only(bottom: 8 / 5),
                          hintText: "Search",
                          enabledBorder: InputBorder.none,
                          focusedBorder: InputBorder.none,
                          suffix: Padding(
                            padding: const EdgeInsets.symmetric(horizontal: 5),
                            child: GestureDetector(
                              onTap: () {
                                _searchTextController.clear();
                                focusNode.unfocus();
                                setState(() {
                                  isSearching = false;
                                });
                              },
                              child: const Icon(
                                Icons.close,
                                size: 18,
                                color: Colors.red,
                              ),
                            ),
                          ),
                        ),
                      ),
                    ),
                  ],
                ),
              ),
              const VerticalSpacing(10),
              if (!isSearching)
                Expanded(
                  child: Padding(
                    padding: const EdgeInsets.all(8.0),
                    child: MasonryGridView.count(
                      itemCount: searchKeywords.length,
                      crossAxisCount: 4,
                      mainAxisSpacing: 4,
                      crossAxisSpacing: 4,
                      itemBuilder: (context, index) {
                        return GestureDetector(
                          onTap: () {
                            _searchTextController.text = searchKeywords[index];
                            _startSearch(searchKeywords[index]);
                          },
                          child: Container(
                            margin: const EdgeInsets.all(4.0),
                            decoration: BoxDecoration(
                              border: Border.all(),
                              borderRadius: BorderRadius.circular(30),
                            ),
                            child: Padding(
                              padding: const EdgeInsets.all(8.0),
                              child: Center(
                                child: FittedBox(
                                  child: Text(searchKeywords[index]),
                                ),
                              ),
                            ),
                          ),
                        );
                      },
                    ),
                  ),
                ),
              if (isSearching)
                Expanded(
                  child: BlocBuilder<NewsCubit, NewsState>(
                    builder: (context, state) {
                      if (state is NewsLoading) {
                        return const Center(child: CircularProgressIndicator());
                      } else if (state is NewsFailure) {
                        return Center(child: Text(state.errMessage));
                      } else if (state is NewsSuccess) {
                        final articles = state.news.articles ?? [];
                        if (articles.isEmpty) {
                          return const EmptyNewsWidget(
                            text: "Ops! No results found",
                            imagePath: 'assets/images/search.png',
                          );
                        }
                        return ListView.builder(
                          itemCount: articles.length,
                          itemBuilder: (ctx, index) {
                            return ArticlesWidget(
                              article: state.news.articles![index],
                            );
                          },
                        );
                      }
                      return const SizedBox();
                    },
                  ),
                ),
            ],
          ),
        ),
      ),
    );
  }
}
