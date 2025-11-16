import 'package:flutter/material.dart';

import '../../../model/sourceResponse.dart';
import '../../../utils/app_styles.dart';

class SourceNameWidget extends StatelessWidget {
  bool isSelected;
  Source source;
  SourceNameWidget({required this.isSelected, required this.source});
  @override
  Widget build(BuildContext context) {
    return Text(source.name ?? '',
        style: isSelected ?
        Theme.of(context).textTheme.headlineLarge :
        Theme.of(context).textTheme.headlineMedium);
  }
}
