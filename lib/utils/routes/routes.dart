import 'package:winclub/screen/home/home.dart';
import 'package:flutter/material.dart';
import 'package:winclub/screen/login/login.dart';
import 'package:winclub/screen/setting/setting.dart';

class Routes {
  Routes._();

  //static variables
  static const String home = '/home';
  static const String login = '/login';
  static const String setting = '/setting';

  static final routes = <String, WidgetBuilder>{
    home: (BuildContext context) => HomeScreen(),
    login: (BuildContext context) => LoginScreen(),
    setting: (BuildContext context) => SettingScreen(),
  };
}
