import 'package:flutter/material.dart';
import '../theme/theme_provider.dart';
import 'package:provider/provider.dart';
import '../components/box.dart';
import '../components/button.dart';

class HomePage extends StatelessWidget {
  const HomePage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Theme.of(context).colorScheme.surface,
      body: Center(
        child: MyBox(
          color: Theme.of(context).colorScheme.primary,
          child: MyButton(
              color: Theme.of(context).colorScheme.secondary,
              onTap: (){
                // 点击切换主题
                Provider.of<ThemeProvider>(context,listen:false).toggleTheme();
              }
          ),
        ),
      ),
    );
  }
}
