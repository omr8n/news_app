// import 'package:flutter/material.dart';
// import 'package:news_app_rest_api/core/services/global_methods.dart';
// import 'package:reading_time/reading_time.dart';

// class NewsModel with ChangeNotifier {
//   String newsId,
//       sourceName,
//       authorName,
//       title,
//       description,
//       url,
//       urlToImage,
//       publishedAt,
//       dateToShow,
//       content,
//       readingTimeText;

//   NewsModel({
//     required this.newsId,
//     required this.sourceName,
//     required this.authorName,
//     required this.title,
//     required this.description,
//     required this.url,
//     required this.urlToImage,
//     required this.publishedAt,
//     required this.content,
//     required this.dateToShow,
//     required this.readingTimeText,
//   });

//   factory NewsModel.fromJson(dynamic json) {
//     String title = json["title"] ?? "";
//     String content = json["content"] ?? "";
//     String description = json["description"] ?? "";

//     String dateToShow = "";
//     if (json["publishedAt"] != null) {
//       dateToShow = GlobalMethods.formattedDateText(json["publishedAt"]);
//     }
//     return NewsModel(
//       newsId: json["source"]["id"] ?? "",
//       sourceName: json["source"]["name"] ?? "",
//       authorName: json["author"] ?? "",
//       title: title,
//       description: description,
//       url: json["url"] ?? "",
//       urlToImage:
//           json["urlToImage"] ??
//           "https://techcrunch.com/wp-content/uploads/2022/01/locket-app.jpg?w=1390&crop=1",
//       publishedAt: json["publishedAt"] ?? "",
//       content: content,
//       dateToShow: dateToShow,
//       readingTimeText: readingTime(title + description + content).msg,
//     );
//   }

//   static List<NewsModel> newsFromSnapshot(List newSnapshot) {
//     return newSnapshot.map((json) {
//       return NewsModel.fromJson(json);
//     }).toList();
//   }

//   Map<String, dynamic> toJson() {
//     final Map<String, dynamic> data = {};
//     data["newsId"] = newsId;
//     data["sourceName"] = sourceName;
//     data["authorName"] = authorName;
//     data["title"] = title;
//     data["description"] = description;
//     data["url"] = url;
//     data["urlToImage"] = urlToImage;
//     data["publishedAt"] = publishedAt;
//     data["dateToShow"] = dateToShow;
//     data["content"] = content;
//     data["readingTimeText"] = readingTimeText;
//     return data;
//   }

//   // @override
//   // String toString() {
//   //   return "news {newid: $newsId}";
//   // }
// }
// To parse this JSON data, do
//
//     final topHeadLinesModel = topHeadLinesModelFromJson(jsonString);

class NewsModel {
  String? status;
  int? totalResults;
  List<Article>? articles;

  NewsModel({this.status, this.totalResults, this.articles});

  factory NewsModel.fromJson(Map<String, dynamic> json) => NewsModel(
    status: json["status"],
    totalResults: json["totalResults"],
    articles: json["articles"] == null
        ? []
        : List<Article>.from(json["articles"]!.map((x) => Article.fromJson(x))),
  );

  Map<String, dynamic> toJson() => {
    "status": status,
    "totalResults": totalResults,
    "articles": articles == null
        ? []
        : List<dynamic>.from(articles!.map((x) => x.toJson())),
  };
}

class Article {
  Source? source;
  String? author;
  String? title;
  String? description;
  String? url;
  String? urlToImage;
  DateTime? publishedAt;
  String? content;

  Article({
    this.source,
    this.author,
    this.title,
    this.description,
    this.url,
    this.urlToImage,
    this.publishedAt,
    this.content,
  });

  factory Article.fromJson(Map<String, dynamic> json) => Article(
    source: json["source"] == null ? null : Source.fromJson(json["source"]),
    author: json["author"],
    title: json["title"],
    description: json["description"],
    url: json["url"],
    urlToImage: json["urlToImage"],
    publishedAt: json["publishedAt"] == null
        ? null
        : DateTime.parse(json["publishedAt"]),
    content: json["content"],
  );

  Map<String, dynamic> toJson() => {
    "source": source?.toJson(),
    "author": author,
    "title": title,
    "description": description,
    "url": url,
    "urlToImage": urlToImage,
    "publishedAt": publishedAt?.toIso8601String(),
    "content": content,
  };
}

class Source {
  String? id;
  String? name;

  Source({this.id, this.name});

  factory Source.fromJson(Map<String, dynamic> json) =>
      Source(id: json["id"], name: json["name"]);

  Map<String, dynamic> toJson() => {"id": id, "name": name};
}
