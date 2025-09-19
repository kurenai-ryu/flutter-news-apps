import 'package:flutter/material.dart';
import 'package:flutter_news_apps/services/new_services.dart';
import 'package:flutter_news_apps/widgets/lista_sports.dart';
import 'package:provider/provider.dart';

class Tab2Page extends StatelessWidget {
  final String title;

  const Tab2Page({
    super.key,
    required this.title,
  });

  @override
  Widget build(BuildContext context) {
    final headlines = Provider.of<NewsServices>(context).headlines;

    return Scaffold(
      appBar: AppBar(title: Text(title)),
      body: (headlines.length == 0) 
        ? Center(child: CircularProgressIndicator(),)
        : ListaSports(headlines)
    );
  }  
}