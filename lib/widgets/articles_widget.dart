import 'package:flutter/material.dart';
import 'package:fancy_shimmer_image/fancy_shimmer_image.dart';
import 'package:news_app_rest_api/inner_screens/news_details_webview.dart';
import 'package:news_app_rest_api/core/models/bookmarks_model.dart';
import 'package:news_app_rest_api/core/models/news_model.dart';
import 'package:news_app_rest_api/core/services/utils.dart';
import 'package:news_app_rest_api/widgets/vertical_spacing.dart';
import 'package:page_transition/page_transition.dart';

import '../core/consts/styles.dart';
import '../inner_screens/news_item_details_screen.dart';

class ArticlesWidget extends StatelessWidget {
  const ArticlesWidget({
    super.key,
    this.article,
    // this.isBookmark = false
  });
  final Article? article;
  // final String imageUrl, title, url, dateToShow, readingTime;
  // final bool isBookmark;
  @override
  Widget build(BuildContext context) {
    Size size = Utils(context).getScreenSize;
    // dynamic newsModelProvider = isBookmark
    //     ? Provider.of<BookmarksModel>(context)
    //     : Provider.of<NewsModel>(context);
    return Padding(
      padding: const EdgeInsets.all(8.0),
      child: Material(
        color: Theme.of(context).cardColor,
        child: GestureDetector(
          onTap: () {
            //      Navigate to the in app details screen
            Navigator.push(
              context,
              MaterialPageRoute(
                builder: (context) => NewsDetailsScreen(article: article!),
              ),

              // arguments: newsModelProvider.publishedAt,
            );
          },
          child: Stack(
            children: [
              Container(
                height: 60,
                width: 60,
                color: Theme.of(context).colorScheme.secondary,
              ),
              Positioned(
                right: 0,
                bottom: 0,
                child: Container(
                  height: 60,
                  width: 60,
                  color: Theme.of(context).colorScheme.secondary,
                ),
              ),
              Container(
                color: Theme.of(context).cardColor,
                padding: const EdgeInsets.all(10.0),
                margin: const EdgeInsets.all(10.0),
                child: Row(
                  children: [
                    ClipRRect(
                      borderRadius: BorderRadius.circular(10),
                      child: Hero(
                        tag: article!.content!,
                        child: FancyShimmerImage(
                          height: size.height * 0.12,
                          width: size.height * 0.12,
                          boxFit: BoxFit.fill,
                          errorWidget: Image.asset(
                            'assets/images/empty_image.png',
                          ),
                          // imageUrl:
                          //     "https://m.media-amazon.com/images/I/61dV53UuRVS.__AC_SX300_SY300_QL70_FMwebp_.jpg",
                          imageUrl:
                              article!.urlToImage ??
                              "assets/images/empty_image.png'",
                        ),
                      ),
                    ),
                    const SizedBox(width: 10),
                    Expanded(
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        mainAxisAlignment: MainAxisAlignment.start,
                        children: [
                          Text(
                            article!.title!,
                            // "newsModelProvider.title,",
                            textAlign: TextAlign.justify,
                            maxLines: 2,
                            overflow: TextOverflow.ellipsis,
                            style: smallTextStyle,
                          ),
                          const VerticalSpacing(5),
                          Align(
                            alignment: Alignment.topRight,
                            child: Text(
                              // "gferge",
                              '🕒 ${article!.publishedAt.toString()}',
                              style: smallTextStyle,
                            ),
                          ),
                          FittedBox(
                            child: Row(
                              children: [
                                IconButton(
                                  onPressed: () {
                                    Navigator.push(
                                      context,
                                      PageTransition(
                                        type: PageTransitionType.rightToLeft,
                                        child: NewsDetailsWebView(
                                          // url: article!.url!.toString(),
                                          //   url: "https://www.youtube.com/",
                                          //    url: newsModelProvider.url,
                                        ),
                                        inheritTheme: true,
                                        ctx: context,
                                      ),
                                    );
                                  },
                                  icon: const Icon(
                                    Icons.link,
                                    color: Colors.blue,
                                  ),
                                ),
                                Text(
                                  article!.publishedAt!.minute.toString(),
                                  //  "efwf",
                                  maxLines: 1,
                                  style: smallTextStyle,
                                ),
                              ],
                            ),
                          ),
                        ],
                      ),
                    ),
                  ],
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
