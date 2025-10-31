import 'package:appmenubajo/pages/finanzas.dart';
import 'package:appmenubajo/pages/trabajo.dart';
import 'package:appmenubajo/pages/Escuelas.dart';
import 'package:appmenubajo/pages/home.dart';
import 'package:flutter/material.dart';

void main() => runApp(const MyApp());

class MyApp extends StatefulWidget {
  const MyApp({super.key});

  @override
  State<MyApp> createState() => _MyAppState();
}

class _MyAppState extends State<MyApp> {
  int _paginaActual = 0;

  final List<Widget> _paginas = [Home(), Escuelas(), Trabajo(), Finanzas()];

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Material App',
      debugShowCheckedModeBanner: false,
      home: Scaffold(
        appBar: AppBar(
          title: const Text('Menú Inferior'),
        ),
        floatingActionButton: FloatingActionButton(
          onPressed: (){},
          child: const Icon(Icons.add),

          ),
          floatingActionButtonLocation: FloatingActionButtonLocation.centerDocked,
          
        body: _paginas[_paginaActual],

        bottomNavigationBar: BottomNavigationBar(
          currentIndex: _paginaActual,
          onTap: (index) {
            setState(() {
              _paginaActual = index;
            });
          },
          items: const [
            BottomNavigationBarItem(
                icon: Icon(Icons.home),
                label: 'Home',
                backgroundColor: Colors.blue),
            BottomNavigationBarItem(
                icon: Icon(Icons.school),
                label: 'Escuelas',
                backgroundColor: Colors.green),
            BottomNavigationBarItem(
                icon: Icon(Icons.business),
                label: 'Trabajo',
                backgroundColor: Colors.orange),
            BottomNavigationBarItem(
                icon: Icon(Icons.calculate),
                label: 'Finanzas',
                backgroundColor: Colors.purple),
          ],
        ),
      ),
    );
  }
}