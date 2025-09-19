
import 'package:flutter/material.dart';
import 'package:flutter_news_apps/models/news_models.dart';
import 'package:http/http.dart' as http;

final _URL_NEWS = 'https://newsapi.org/v2';
final _APIKEY = '7ee159412f584ff4bf5080d30a54765c';

final PAGES_URI = [
  'country=us',
  'category=business',
  'category=sports',
];

class NewsServices with ChangeNotifier{

  List<Article> headlines = [];

    NewsServices() {
    getTopHeadlines(0);
  }

  
  Future<void> getTopHeadlines(int index) async {
    headlines.clear();

    final url = Uri.parse('$_URL_NEWS/top-headlines?${PAGES_URI[index]}&apiKey=$_APIKEY');
    print ('url to get $url');
    try {
      final resp = await http.get(url);

      if (resp.statusCode == 200) {
        final newResponse = reqResListadoFromJson(resp.body);
        headlines.addAll(newResponse.articles);
        print('article updated! with ${newResponse.articles.length}');
        notifyListeners();
      } else {
        debugPrint('Error al cargar las noticias ${resp.statusCode}');
      }

    } catch (e) {
      debugPrint('Excepcion al cargar las noticias $e');
    }
  }
}