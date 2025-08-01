import 'package:flutter/material.dart';
import 'package:login/models/login_model.dart';

class Home extends StatelessWidget {
  LoginModel? loginModel;
  Home({super.key, this.loginModel});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text(loginModel == null ? 'Guest' : loginModel!.name.toString()),
      ),
      body: Center(child: Text('Home', style: TextStyle(fontSize: 30))),
    );
  }
}
