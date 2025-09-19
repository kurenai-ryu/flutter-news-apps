
import 'package:flutter/material.dart';
import 'package:flutter/widgets.dart';
import 'package:flutter_news_apps/pages/tab1_page.dart';
import 'package:flutter_news_apps/pages/tab2_page.dart';
import 'package:flutter_news_apps/services/new_services.dart';
import 'package:provider/provider.dart';

class TabsPage extends StatelessWidget {
  const TabsPage({super.key});

  @override
  Widget build(BuildContext context) {
    return ChangeNotifierProvider(
      create: (_) => new _NavegacionModel(),
      child: const Scaffold(
        body: _Paginas(),
        bottomNavigationBar: _Navegacion(),
      ),
    );
  }
}

class _Navegacion extends StatelessWidget {
  const _Navegacion({
    super.key,
  });

  @override
  Widget build(BuildContext context) {
    final navegacionModel = Provider.of<_NavegacionModel>(context);
    final newServices = Provider.of<NewsServices>(context, listen: false);

    return BottomNavigationBar(
      currentIndex: navegacionModel.paginaActual,
      onTap: (index) {
        print('Switch page to $index');
        newServices.getTopHeadlines(index);
        navegacionModel.paginaActual = index;
      },
      items: const [
        BottomNavigationBarItem(
          icon: Icon(Icons.person),
          label: 'Top'
        ),
        BottomNavigationBarItem(
          icon: Icon(Icons.public),
          label: 'Business'
        ),
        BottomNavigationBarItem(
          icon: Icon(Icons.sports),
          label: 'Sports'
        ),
      ]
    );
  }
}

class _Paginas extends StatelessWidget {
  const _Paginas({
    super.key,
  });

  @override
  Widget build(BuildContext context) {
    final navegacionModel = Provider.of<_NavegacionModel>(context);

    return PageView(
      controller: navegacionModel.pageController,
      physics: NeverScrollableScrollPhysics(),
      children: const [
        Tab1Page(),
        Tab1Page(),
        Tab2Page(title: 'Sports'),
      ],
    );
  }
}

class _NavegacionModel with ChangeNotifier {

  int _paginaActual = 0;

  final PageController _pageController = PageController();

  int get paginaActual => this._paginaActual;

  PageController get pageController => this._pageController;

  set paginaActual(int valor) {
    this._paginaActual = valor;
    this._pageController.animateToPage(
      valor, 
      duration: Duration(milliseconds: 200), 
      curve: Curves.easeInOut
    );
    notifyListeners();

  }

}