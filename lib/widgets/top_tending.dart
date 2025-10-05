import 'package:fancy_shimmer_image/fancy_shimmer_image.dart';
import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:intl/intl.dart';
import 'package:page_transition/page_transition.dart';

import '../inner_screens/news_item_details_screen.dart';
import '../inner_screens/news_details_webview.dart';
import '../core/models/news_model.dart';
import '../core/services/utils.dart';

class TopTrendingWidget extends StatelessWidget {
  const TopTrendingWidget({super.key, required this.article});
  // final String url;
  final Article article;
  @override
  Widget build(BuildContext context) {
    final size = Utils(context).getScreenSize;
    // final Color color = Utils(context).getColor;
    //final newsModelProvider = Provider.of<NewsModel>(context);
    return Padding(
      padding: const EdgeInsets.all(10.0),
      child: Material(
        color: Theme.of(context).cardColor,
        borderRadius: BorderRadius.circular(12.0),
        child: InkWell(
          onTap: () {
            // Navigator.pushNamed(
            //   context,
            //   NewsDetailsScreen.routeName,
            //   arguments: newsModelProvider.publishedAt,
            // );
          },
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            // mainAxisAlignment: MainAxisAlignment.start,
            children: [
              ClipRRect(
                borderRadius: BorderRadius.circular(12),
                child: FancyShimmerImage(
                  boxFit: BoxFit.fill,
                  errorWidget: Image.asset('assets/images/empty_image.png'),
                  imageUrl:
                      article.urlToImage ?? 'assets/images/empty_image.png',
                  // imageUrl:
                  //     "https://m.media-amazon.com/images/I/61dV53UuRVS.__AC_SX300_SY300_QL70_FMwebp_.jpg",
                  // imageUrl: newsModelProvider.urlToImage,
                  height: size.height * 0.33,
                  width: double.infinity,
                ),
              ),
              Padding(
                padding: const EdgeInsets.all(8.0),
                child: Text(
                  // 'fefef',
                  //newsModelProvider.title,
                  article.title!,
                  style: const TextStyle(
                    fontWeight: FontWeight.bold,
                    fontSize: 24,
                  ),
                ),
              ),
              Row(
                children: [
                  IconButton(
                    onPressed: () {
                      // Navigator.push(
                      //   context,
                      //   PageTransition(
                      //     type: PageTransitionType.rightToLeft,
                      //     child: NewsDetailsWebView(url: newsModelProvider.url),
                      //     inheritTheme: true,
                      //     ctx: context,
                      //   ),
                      // );
                    },
                    icon: Icon(
                      Icons.link,
                      color: Theme.of(context).iconTheme.color,
                    ),
                  ),
                  const Spacer(),
                  SelectableText(
                    DateFormat(
                      'yyyy-MM-dd – kk:mm',
                    ).format(article.publishedAt!),

                    // newsModelProvider.dateToShow,
                    style: GoogleFonts.montserrat(fontSize: 15),
                  ),
                ],
              ),
            ],
          ),
        ),
      ),
    );
  }
}
