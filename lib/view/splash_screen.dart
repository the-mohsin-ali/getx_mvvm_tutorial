import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:getx_mvvm_project/res/assets/image_assets.dart';
import 'package:getx_mvvm_project/res/colors/app_colors.dart';
import 'package:getx_mvvm_project/res/components/general_exceptions.dart';
import 'package:getx_mvvm_project/res/components/round_button.dart';
import 'package:getx_mvvm_project/res/fonts/app_fonts.dart';
import 'package:getx_mvvm_project/utils/utils.dart';
import 'package:getx_mvvm_project/viewmodels/services/splash_services.dart';

class SplashScreen extends StatefulWidget {
  const SplashScreen({super.key});

  @override
  State<SplashScreen> createState() => _SplashScreenState();
}

class _SplashScreenState extends State<SplashScreen> {
  SplashServices splashServices = SplashServices();

  @override
  void initState() {
    super.initState();
    splashServices.isLogin();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        backgroundColor: AppColors.orange,
        title: Text('email_hint'.tr, style: TextStyle(color: AppColors.white)),
      ),
      body: SingleChildScrollView(
        child: Column(
          children: [
            Center(
              child: Column(
                // mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  ElevatedButton(
                    onPressed: () {
                      var locale = const Locale('ur', 'PK');
                      Get.updateLocale(locale);
                    },
                    child: Text('Urdu'),
                  ),
                  ElevatedButton(
                    onPressed: () {
                      var locale = const Locale('en', 'US');
                      Get.updateLocale(locale);
                    },
                    child: Text('English'),
                  ),
                ],
              ),
            ),
            const SizedBox(height: 30),
            Image(image: const AssetImage(ImageAssets.splashScreen)),
            const SizedBox(height: 30),
            Text(
              'This is Schyler Font Text',
              style: TextStyle(fontFamily: AppFonts.schuyler, fontSize: 20),
            ),
            const SizedBox(height: 30),
            GeneralExceptionsWidget(onPress: () {}),
            const SizedBox(height: 30),
            RoundButton(loading: true, title: 'Login', width: 200),
            const SizedBox(height: 30),
            RoundButton(loading: false, title: 'Signup', width: 200),
            const SizedBox(height: 30),
            Center(
              child: Text(
                'welcome_back'.tr,
                style: TextStyle(color: AppColors.black),
              ),
            ),
          ],
        ),
      ),

      floatingActionButton: FloatingActionButton(
        onPressed: () {
          Utils.toastMessageCenter("Hello");
          Utils.toastMessage("Hello");
        },
      ),
    );
  }
}
