import 'package:flutter/material.dart';
import 'package:news_application/ui/home/category_details/source_name_widget.dart';
import 'package:news_application/utils/app_colors.dart';
import 'package:news_application/utils/app_styles.dart';

import '../../../model/sourceResponse.dart';
import '../news/news_widget.dart';

class SourceTabWidget extends StatefulWidget {
  List<Source> sourceList;

  SourceTabWidget({required this.sourceList});

  @override
  State<SourceTabWidget> createState() => _SourceTabWidgetState();
}

class _SourceTabWidgetState extends State<SourceTabWidget> {
  int selectedIndex = 0;

  @override
  Widget build(BuildContext context) {
    return DefaultTabController(
        length: widget.sourceList.length,
        child: Column(
          children: [
            TabBar(
              tabAlignment: TabAlignment.start,
              indicatorColor: AppColors.whiteColor,
              dividerColor: AppColors.transparentColor,
              isScrollable: true,
                onTap: (index) {
                  selectedIndex = index;
                  setState(() {

                  });
                },
                tabs: widget.sourceList.map((source) {
                  return SourceNameWidget(
                      isSelected: selectedIndex == widget.sourceList.indexOf(source),
                      source: source);
                }).toList()),
            Expanded(child: NewsWidget(source: widget.sourceList[selectedIndex],))
          ],
        ));
  }
}
