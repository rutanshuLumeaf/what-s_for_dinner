import 'package:flutter/material.dart';
import 'package:whats_for_dinner/resources/resources.dart';
import 'package:whats_for_dinner/routes/routes.dart';

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    final AppRoutes appRoutes = AppRoutes();
    return GestureDetector(
      child: MaterialApp(
        builder: (context, child) {
          return MediaQuery(
            data: MediaQuery.of(
              context,
            ).copyWith(textScaler: TextScaler.linear(0.8)),
            child: child!,
          );
        },
        debugShowCheckedModeBanner: false,
        themeMode: ThemeMode.dark,
        theme: lightTheme,
        initialRoute: appRoutes.initRoute,
        onGenerateRoute: appRoutes.onGenerateRoute,
        navigatorKey: navigatorKey,
      ),
    );
  }
}
