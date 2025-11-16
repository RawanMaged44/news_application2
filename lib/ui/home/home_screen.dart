import 'package:flutter/material.dart';
import 'package:news_application/ui/home/category_details/category_details.dart';

class HomeScreen extends StatelessWidget {
static const String routeName = 'home_screen';

  const HomeScreen({super.key});
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text('Home',
        style: Theme.of(context).textTheme.labelLarge,),
      ),
      body: CategoryDetails(),
    );
  }
}
