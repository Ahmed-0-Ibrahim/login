import 'package:bloc/bloc.dart';
import 'package:dio/dio.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:login/feature/login/cubit/states.dart';
import 'package:login/models/login_model.dart';
import 'package:login/shared/component/component.dart';
import 'package:login/shared/enum/enum.dart';
import 'package:login/shared/network/end_points.dart';
import 'package:login/shared/network/local/cash_helper.dart';
import 'package:login/shared/network/remote/dio_helper.dart';
import 'package:shared_preferences/shared_preferences.dart';

class LoginCubit extends Cubit<LoginStates> {
  LoginCubit() : super(InitialState());
  var formLoginKey = GlobalKey<FormState>();
  var isPassword = true;
  TextEditingController phoneController = TextEditingController();
  TextEditingController passwordController = TextEditingController();
  LoginModel? loginModel;
  static LoginCubit get(context) => BlocProvider.of(context);

  void changeVisiabilty() {
    isPassword = !isPassword;
    print('is password $isPassword');
    emit(ChangeVisiabilty());
  }

  void login() {
    emit(LoadingState());
    DioHelper.postData(
          LOGIN,
          data: {
            'phone': phoneController.text,
            'password': passwordController.text,
            'login_type': 'manual',
            'field_type': 'phone',
          },
        )
        .then((value) {
          print(value.data);

          showToast(message: 'Login Sccessfuly', state: ToastStates.SUCCESS);
          loginModel = LoginModel.fromJson(value.data);
          print('name is ${loginModel!.name}');
          CashHelper.get().saveData(key: 'token', value: loginModel!.token);
          emit(SuccessState(loginModel!));
        })
        .catchError((e) {
          showToast(message: e.toString(), state: ToastStates.ERROR);
          emit(FaildState());
        });
  }
}
