import 'package:flutter/material.dart';
import 'package:mod2/settings_service.dart';
import 'package:mod2/task_database.dart';
import 'package:mod2/post_api_client.dart';
import 'package:mod2/calculator.dart';
import 'package:mod2/post_screen.dart';
import 'package:mod2/calculator_widget.dart';

void main() async {
  WidgetsFlutterBinding.ensureInitialized();

  final settings = SettingsService();
  await settings.saveTheme(true);
  await settings.saveLanguage('en');
  await settings.saveLastLogin(DateTime.now());

  final db = TaskDatabase();
  await db.initDb();

  final id1 = await db.addTask('Купити молоко');
  print('Додано задачу: Купити молоко (id=$id1)');

  final id2 = await db.addTask('Зробити ДЗ');
  print('Додано задачу: Зробити ДЗ (id=$id2)');

  final tasks = await db.getAllTasks();
  print('Усі задачі: $tasks');

  final api = PostApiClient();
  List<Map<String, dynamic>> posts = [];
  try {
    posts = await api.getPosts();
    print('Posts count: ${posts.length}');
  } catch (e) {
    print('API error: $e');
  }

  final calc = Calculator();
  print('2 + 3 = ${calc.add(2, 3)}');

  runApp(MyApp(posts: posts));
}

class MyApp extends StatefulWidget {
  final List<Map<String, dynamic>> posts;
  const MyApp({super.key, required this.posts});

  @override
  State<MyApp> createState() => _MyAppState();
}

class _MyAppState extends State<MyApp> {
  int _selectedIndex = 0;

  @override
  Widget build(BuildContext context) {
    final screens = [
      Scaffold(
        appBar: AppBar(title: const Text('Demo Screen')),
        body: const CalculatorWidget(),
      ),
      PostsScreen(posts: widget.posts),
    ];

    return MaterialApp(
      title: 'Flutter Advanced Demo',
      theme: ThemeData.light(),
      home: Scaffold(
        body: screens[_selectedIndex],
        bottomNavigationBar: BottomNavigationBar(
          currentIndex: _selectedIndex,
          onTap: (index) => setState(() => _selectedIndex = index),
          items: const [
            BottomNavigationBarItem(icon: Icon(Icons.calculate), label: 'Demo'),
            BottomNavigationBarItem(icon: Icon(Icons.list), label: 'Posts'),
          ],
        ),
      ),
    );
  }
}