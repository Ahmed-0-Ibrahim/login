import 'package:bloc/bloc.dart';
import 'package:flutter/material.dart';
import 'package:login/feature/home/home.dart';
import 'package:login/feature/login/screens/login_screen.dart';
import 'package:login/shared/network/local/cash_helper.dart';
import 'package:login/shared/network/remote/dio_helper.dart';
import 'package:login/shared/style/bloc_observer.dart';

void main() async {
  WidgetsFlutterBinding.ensureInitialized();
  await DioHelper.init();
  await CashHelper.init();
  Bloc.observer = MyBlocObserver();
  var token= CashHelper.get().getData('token');
  Widget openScreen;
  if (token != null) {
    openScreen = Home();
  } else {
    openScreen = LoginScreen();
  }
  runApp(MyApp(openScreen: openScreen));
}

class MyApp extends StatelessWidget {
  Widget openScreen;
  MyApp({super.key, required this.openScreen});

  // This widget is the root of your application.
  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Flutter Demo',
      debugShowCheckedModeBanner: false,
      theme: ThemeData(
        colorScheme: ColorScheme.fromSeed(seedColor: Colors.deepPurple),
      ),
      home: openScreen,
    );
  }
}
