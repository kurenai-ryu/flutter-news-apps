import 'package:flutter/material.dart';
import 'package:flutter_news_apps/models/news_models.dart';

class ListaSports extends StatelessWidget{

  final List<Article> news;
  
  const ListaSports(this.news);

  @override
  Widget build(BuildContext context) {
    return ListView.builder(
      itemCount: this.news.length,
      itemBuilder: (context, index) {
        return _SportNews(news: this.news[index], index: index);
      }
    );
  }
}

class _SportNews extends StatelessWidget {

  final Article news;
  final int index;

  const _SportNews({
    required this.news,
    required this.index
  });

  @override
  Widget build(BuildContext context) {
    return Card(
      child: Column(
        children: [
          ListTile(
            leading: (news.urlToImage != null)
              ? FadeInImage(
                  placeholder: AssetImage('assets/img/load.gif'), 
                  image: NetworkImage(news.urlToImage!)
                )
              : Image(image: AssetImage('assets/img/not_image.png')),
            title: Text(news.title),
            subtitle: Text(news.source.name),
          ),
          ListBody(
            children: [
              Text(news.description ?? '', style: TextStyle(fontSize: 10),),
            ],
          ),
          TextButton(
            onPressed: () {
              
            },
            child: const Text('Leer más'),
            )
        ],
      ),

    );
  }
}