import 'package:login/models/login_model.dart';

abstract class LoginStates {}

class InitialState extends LoginStates {}

class LoadingState extends LoginStates {}

class SuccessState extends LoginStates {
  LoginModel loginModel;
  SuccessState(this.loginModel);
}

class FaildState extends LoginStates {}

class ChangeVisiabilty extends LoginStates {}
