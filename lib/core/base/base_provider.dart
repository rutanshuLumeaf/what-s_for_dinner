part of '../core.dart';

abstract base class BaseProvider extends ChangeNotifier {

  final BuildContext context;

  BaseProvider({required this.context}){
    initState();
  }

  Preference preference = Preference();

  void initState() {}

}

