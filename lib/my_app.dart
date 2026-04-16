import 'package:flutter/material.dart';
import 'package:whats_for_dinner/resources/resources.dart';
import 'package:whats_for_dinner/routes/routes.dart';
import 'package:whats_for_dinner/utils/common_button.dart';
import 'package:whats_for_dinner/utils/common_functions.dart';

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    final AppRoutes appRoutes = AppRoutes();
    return GestureDetector(
      onTap: CommonFunctions.closeKeyboard,
      child: MaterialApp(
        builder: (context, child) {
          return MediaQuery(
            data: MediaQuery.of(
              context,
            ).copyWith(textScaler: TextScaler.linear(1)),
            child: Builder(builder: (context) {
              return child!;
            },),
          );
        },
        debugShowCheckedModeBanner: false,
        themeMode: ThemeMode.dark,
        theme: lightTheme,
        initialRoute: "/sign_in",//appRoutes.initRoute,
        onGenerateRoute: appRoutes.onGenerateRoute,
        navigatorKey: navigatorKey,
      ),
    );
  }
}
