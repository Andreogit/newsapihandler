import 'package:flutter/material.dart';
import 'package:newsapi/app/routes/app_router.dart';
import 'package:newsapi/app/routes/di/wrapper.dart';
import 'package:newsapi/core/theme/theme.dart';

void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return Wrapper(
      child: MaterialApp.router(
        title: 'News api',
        routerConfig: appRouter,
        theme: appTheme,
        debugShowCheckedModeBanner: false,
      ),
    );
  }
}

class HomePage extends StatefulWidget {
  const HomePage({super.key});

  @override
  State<HomePage> createState() => _HomePageState();
}

class _HomePageState extends State<HomePage> {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text("News api")),
      body: Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: <Widget>[
            const Text('You have pushed the button this many times:'),
          ],
        ),
      ),
      floatingActionButton: FloatingActionButton(
        backgroundColor: Colors.green,
        onPressed: () {},
        tooltip: 'Increment',
        elevation: 0,
        child: const Icon(Icons.add),
      ),
    );
  }
}
