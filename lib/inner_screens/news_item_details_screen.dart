import 'package:fancy_shimmer_image/fancy_shimmer_image.dart';
import 'package:flutter/rendering.dart';
import 'package:intl/intl.dart';
import 'package:news_app_rest_api/core/models/bookmarks_model.dart';
import 'package:news_app_rest_api/core/models/news_model.dart';
import 'package:news_app_rest_api/core/providers/bookmarks_provider.dart';
import 'package:news_app_rest_api/widgets/vertical_spacing.dart';
import 'package:flutter/material.dart';
import 'package:flutter_iconly/flutter_iconly.dart';
import 'package:google_fonts/google_fonts.dart';
// import 'package:provider/provider.dart';
import 'package:share_plus/share_plus.dart';

import '../core/consts/styles.dart';
import '../core/providers/news_provider.dart';
import '../core/services/global_methods.dart';
import '../core/services/utils.dart';

class NewsDetailsScreen extends StatefulWidget {
  static const routeName = "/NewsDetailsScreen";
  const NewsDetailsScreen({super.key, required this.article});
  final Article article;
  @override
  State<NewsDetailsScreen> createState() => _NewsDetailsScreenState();
}

class _NewsDetailsScreenState extends State<NewsDetailsScreen> {
  bool isInBookmark = false;
  String? publishedAt;
  dynamic currBookmark;
  @override
  // void didChangeDependencies() {
  //   publishedAt = ModalRoute.of(context)!.settings.arguments as String;
  //   final List<BookmarksModel> bookmarkList = Provider.of<BookmarksProvider>(
  //     context,
  //   ).getBookmarkList;
  //   if (bookmarkList.isEmpty) {
  //     return;
  //   }
  //   currBookmark = bookmarkList
  //       .where((element) => element.publishedAt == publishedAt)
  //       .toList();
  //   if (currBookmark.isEmpty) {
  //     isInBookmark = false;
  //   } else {
  //     isInBookmark = true;
  //   }
  //   super.didChangeDependencies();
  // }
  @override
  Widget build(BuildContext context) {
    // final color = Utils(context).getColor;
    // final newsProvider = Provider.of<NewsProvider>(context);
    // final bookmarksProvider = Provider.of<BookmarksProvider>(context);

    //   final currentNews = newsProvider.findByDate(publishedAt: publishedAt);
    return Scaffold(
      appBar: AppBar(
        iconTheme: IconThemeData(),
        elevation: 0,
        backgroundColor: Theme.of(context).scaffoldBackgroundColor,
        centerTitle: true,
        title: Text(
          //       "rttrrtr",
          "By ${widget.article.author}",
          textAlign: TextAlign.center,
          style: TextStyle(),
        ),
        // leading: IconButton(
        //   icon: Icon(
        //     IconlyLight.arrowLeft,
        //     color: color,
        //   ),
        //   onPressed: () {
        //     Navigator.pop(context);
        //   },
        // ),
      ),
      body: ListView(
        children: [
          Padding(
            padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 8),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  //   "rttrt",
                  widget.article.content!,
                  textAlign: TextAlign.justify,
                  style: titleTextStyle,
                ),
                const VerticalSpacing(25),
                Row(
                  children: [
                    // Text("fewfew"),
                    //  Text(currentNews.dateToShow, style: smallTextStyle),
                    Text(
                      widget.article.publishedAt.toString(),
                      style: smallTextStyle,
                    ),
                    const Spacer(),
                    // Text("fewfew"),
                    Text(
                      DateFormat(
                        'yyyy-MM-dd – kk:mm',
                      ).format(widget.article.publishedAt!),
                      style: smallTextStyle,
                      overflow: TextOverflow.ellipsis,
                    ),
                    //   Text(currentNews.readingTimeText, style: smallTextStyle),
                  ],
                ),
                const VerticalSpacing(20),
              ],
            ),
          ),
          Stack(
            children: [
              SizedBox(
                width: double.infinity,
                child: Padding(
                  padding: const EdgeInsets.only(bottom: 25),
                  child: Hero(
                    tag: widget.article.title!,
                    child: FancyShimmerImage(
                      boxFit: BoxFit.fill,
                      errorWidget: Image.asset('assets/images/empty_image.png'),
                      imageUrl: widget.article.urlToImage!,
                      //       imageUrl: currentNews.urlToImage,
                    ),
                  ),
                ),
              ),
              Positioned(
                bottom: 0,
                right: 10,
                child: Padding(
                  padding: const EdgeInsets.only(right: 10),
                  child: Row(
                    children: [
                      GestureDetector(
                        onTap: () async {
                          // try {
                          //   await Share.share(
                          //     currentNews.url,
                          //     subject: 'Look what I made!',
                          //   );
                          // } catch (err) {
                          //   GlobalMethods.errorDialog(
                          //     errorMessage: err.toString(),
                          //     context: context,
                          //   );
                          // }
                        },
                        child: Card(
                          elevation: 10,
                          shape: const CircleBorder(),
                          child: Padding(
                            padding: const EdgeInsets.all(8.0),
                            child: Icon(
                              IconlyLight.send,
                              size: 28,
                              // color: color,
                            ),
                          ),
                        ),
                      ),
                      GestureDetector(
                        onTap: () async {
                          //   if (isInBookmark) {
                          //     await bookmarksProvider.deleteBookmark(
                          //       key: currBookmark[0].bookmarkKey,
                          //     );
                          //   } else {
                          //     await bookmarksProvider.addToBookmark(
                          //       newsModel: currentNews,
                          //     );
                          //   }
                          //   await bookmarksProvider.fetchBookmarks();
                        },
                        child: Card(
                          elevation: 10,
                          shape: const CircleBorder(),
                          child: Padding(
                            padding: const EdgeInsets.all(8.0),
                            child: Icon(
                              isInBookmark
                                  ? IconlyBold.bookmark
                                  : IconlyLight.bookmark,
                              size: 28,
                              color: isInBookmark
                                  ? Colors.green
                                  : Theme.of(context).iconTheme.color,
                            ),
                          ),
                        ),
                      ),
                    ],
                  ),
                ),
              ),
            ],
          ),
          const VerticalSpacing(20),
          Padding(
            padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 8),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                const TextContent(
                  label: 'Description',
                  fontSize: 20,
                  fontWeight: FontWeight.bold,
                ),
                const VerticalSpacing(10),
                TextContent(
                  // label: "efwfewf",
                  label: widget.article.description!,
                  fontSize: 18,
                  fontWeight: FontWeight.normal,
                ),
                const VerticalSpacing(20),
                const TextContent(
                  label: 'Contents',
                  fontSize: 20,
                  fontWeight: FontWeight.bold,
                ),
                const VerticalSpacing(10),
                TextContent(
                  label: widget.article.content!,
                  // label: currentNews.content,
                  fontSize: 18,
                  fontWeight: FontWeight.normal,
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}

class TextContent extends StatelessWidget {
  const TextContent({
    super.key,
    required this.label,
    required this.fontSize,
    required this.fontWeight,
  });

  final String label;
  final double fontSize;
  final FontWeight fontWeight;
  @override
  Widget build(BuildContext context) {
    return SelectableText(
      label,
      textAlign: TextAlign.justify,
      style: GoogleFonts.roboto(fontSize: fontSize, fontWeight: fontWeight),
    );
  }
}
