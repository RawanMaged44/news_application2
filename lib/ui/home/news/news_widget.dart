import 'package:flutter/material.dart';
import 'package:news_application/api/api_manager.dart';
import 'package:news_application/model/NewsResponse.dart';
import 'package:news_application/model/sourceResponse.dart';

import '../../../utils/app_colors.dart';

class NewsWidget extends StatefulWidget {
  Source source;
  NewsWidget({super.key, required this.source});

  @override
  State<NewsWidget> createState() => _NewsWidgetState();
}

class _NewsWidgetState extends State<NewsWidget> {
  @override
  Widget build(BuildContext context) {
    return FutureBuilder<NewsResponse?>(
      future: ApiManager.getNewsSourceId(widget.source.id ?? ''),
      builder: (context, snapshot) {
        if (snapshot.connectionState == ConnectionState.waiting) {
          return const Center(
            child: CircularProgressIndicator(
              color: AppColors.grayColor,
            ),
          );
        } else if (snapshot.hasError) {
          return Column(
            children: [
              const Text('Something went wrong'),
              ElevatedButton(
                  onPressed: () {
                    ApiManager.getNewsSourceId(widget.source.id ?? '');
                    setState(() {});
                  },
                  child: const Text('Try again'))
            ],
          );
        }
        if (snapshot.data!.status != 'ok') {
          return Column(
            children: [
              Text(snapshot.data!.message!),
              ElevatedButton(
                  onPressed: () {
                    ApiManager.getNewsSourceId(widget.source.id ?? "");
                    setState(() {});
                  },
                  child: const Text('Try again'))
            ],
          );
        }
        var newsList = snapshot.data!.articles!;
        return ListView.builder(
          itemBuilder: (context, index) {
            return Text(newsList[index].title ?? '');
          },
          itemCount: newsList.length,
        );
      },
    );
  }
}
