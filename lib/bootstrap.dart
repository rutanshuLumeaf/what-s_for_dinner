import 'dart:async';
import 'package:flutter/foundation.dart';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';

import 'data/preference/preference.dart';

void bootstrap({required FutureOr<Widget> Function() builder}) {
  return runZonedGuarded(
        () async {
      WidgetsFlutterBinding.ensureInitialized();
      if (!kIsWeb) {
        await Future.wait([ _configureSystemUi(),Preference().init()]);
      }
      return runApp(await builder());
    },
        (error, stackTrace) {
      debugPrint(error.toString());
      debugPrint(stackTrace.toString());
      throw error;
    },
  );
}

Future<void> _configureSystemUi() async {
  await Future.wait([
    SystemChrome.setEnabledSystemUIMode(SystemUiMode.edgeToEdge),
    SystemChrome.setPreferredOrientations([DeviceOrientation.portraitUp]),
  ]);

  SystemChrome.setSystemUIOverlayStyle(
    SystemUiOverlayStyle(
      statusBarColor: Colors.transparent,
      systemNavigationBarDividerColor: Colors.white,
      systemNavigationBarIconBrightness: Brightness.dark,
      statusBarIconBrightness: Brightness.dark,
      statusBarBrightness: Brightness.light,
      systemNavigationBarColor: Colors.white,
      systemStatusBarContrastEnforced: false,
      systemNavigationBarContrastEnforced: true,
    ),
  );
}
