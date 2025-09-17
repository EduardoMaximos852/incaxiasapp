import 'package:flutter/material.dart';
import 'package:myapp/app/core/app_router.dart';
import 'package:myapp/app/core/theme/app_theme.dart';
import 'package:myapp/app/presentation/viewmodels/home_viewmodel.dart';
import 'package:provider/provider.dart';

void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MultiProvider(
      providers: [ChangeNotifierProvider(create: (_) => HomeViewModel())],
      child: MaterialApp.router(
        title: 'Igrejinha Tour',
        theme: AppTheme.lightTheme,
        darkTheme: AppTheme.darkTheme,
        themeMode: ThemeMode.system, // Automatically adapts to system theme
        routerConfig: AppRouter.router,
      ),
    );
  }
}
