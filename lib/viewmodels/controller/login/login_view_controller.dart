import 'package:flutter/widgets.dart';
import 'package:get/get.dart';
import 'package:getx_mvvm_project/repository/login_repository/login_repository.dart';
import 'package:getx_mvvm_project/utils/utils.dart';

class LoginViewController extends GetxController {
  final _api = LoginRepository();

  final emailController = TextEditingController().obs;
  final passwordController = TextEditingController().obs;

  final emailFocusNode = FocusNode().obs;
  final passwordFocusNode = FocusNode().obs;

  static RxBool loading = false.obs;

  void loginApi() {
    loading.value = true;
    Map data = {
      'username': emailController.value.text,
      'password': passwordController.value.text,
    };
    _api
        .loginApi(data)
        .then((value) {
          loading.value = false;
          if(value['error'] == false){
            Utils.toastMessage(value['error']);
          }else{
            Utils.toastMessage(value['login successfully']);
          }
          Utils.snackBar('Login', 'Login successful');
        })
        .onError((error, stackTrace) {
          loading.value = false;
          Utils.snackBar('Error', error.toString());
        });
  }
}
