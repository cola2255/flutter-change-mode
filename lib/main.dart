import 'package:chnage_theme/theme/theme_provider.dart';
import 'package:provider/provider.dart';

import '../pages/home_page.dart';
import '../theme/theme.dart';
import 'package:flutter/material.dart';

void main() {
  runApp(
      // 创建控制器监听
      ChangeNotifierProvider(
          create: (context) => ThemeProvider(),
          child: const MyApp()
      )
  );
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  // This widget is the root of your application.
  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Flutter Demo',
      debugShowCheckedModeBanner: false,
      home: HomePage(),
      // 主题使用在theme中自定义内容，可以手动切换，也可以跟随系统
      theme: Provider.of<ThemeProvider>(context).themeData,
    );
  }
}

