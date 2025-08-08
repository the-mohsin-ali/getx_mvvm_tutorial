import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:getx_mvvm_project/res/components/round_button.dart';
import 'package:getx_mvvm_project/utils/utils.dart';
import 'package:getx_mvvm_project/viewmodels/controller/login/login_view_controller.dart';

class LoginView extends StatefulWidget {
  const LoginView({super.key});

  @override
  State<LoginView> createState() => _LoginViewState();
}

class _LoginViewState extends State<LoginView> {
  final loginController = Get.put(LoginViewController());
  final _formKey = GlobalKey<FormState>();

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text('Login View'), centerTitle: true),
      body: Padding(
        padding: const EdgeInsets.symmetric(horizontal: 20),
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          crossAxisAlignment: CrossAxisAlignment.center,
          children: [
            Form(
              key: _formKey,
              child: Column(
                children: [
                  TextFormField(
                    controller: loginController.emailController.value,
                    focusNode: loginController.emailFocusNode.value,
                    onFieldSubmitted: (value) {
                      Utils.fieldFocusChange(
                        context,
                        loginController.emailFocusNode.value,
                        loginController.passwordFocusNode.value,
                      );
                    },
                    validator: (value) {
                      if (value!.isEmpty) {
                        Utils.snackBar('Email', 'Enter Email');
                      }
                      return null;
                    },
                    decoration: InputDecoration(
                      hintText: 'email_hint'.tr,
                      border: OutlineInputBorder(
                        borderRadius: BorderRadius.circular(20),
                      ),
                    ),
                  ),
                  const SizedBox(height: 40),
                  TextFormField(
                    obscureText: true,
                    obscuringCharacter: '*',
                    controller: loginController.passwordController.value,
                    focusNode: loginController.passwordFocusNode.value,
                    onFieldSubmitted: (value) {
                      Utils.fieldFocusChange(
                        context,
                        loginController.emailFocusNode.value,
                        loginController.passwordFocusNode.value,
                      );
                    },
                    validator: (value) {
                      if (value!.isEmpty) {
                        Utils.snackBar('Password', 'Enter Password');
                      }
                      return null;
                    },
                    decoration: InputDecoration(
                      hintText: 'password_hint'.tr,
                      border: OutlineInputBorder(
                        borderRadius: BorderRadius.circular(20),
                      ),
                    ),
                  ),
                ],
              ),
            ),
            const SizedBox(height: 40),
            Obx(
              () => RoundButton(
                loading: LoginViewController.loading.value,
                title: 'login'.tr,
                onPress: () {
                  if (_formKey.currentState!.validate()) {
                    loginController.loginApi();
                  }
                },
                width: 200,
              ),
            ),
          ],
        ),
      ),
    );
  }
}
