import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:getx_mvvm_project/res/colors/app_colors.dart';

class GeneralExceptionsWidget extends StatefulWidget {
  final VoidCallback onPress;
  const GeneralExceptionsWidget({super.key, required this.onPress});

  @override
  State<GeneralExceptionsWidget> createState() =>
      _GeneralExceptionsWidgetState();
}

class _GeneralExceptionsWidgetState extends State<GeneralExceptionsWidget> {
  @override
  Widget build(BuildContext context) {
    final height = MediaQuery.of(context).size.height;
    return Padding(
      padding: EdgeInsetsGeometry.all(8.0),
      child: Column(
        children: [
          SizedBox(height: height * 0.15),
          Icon(Icons.cloud_off, color: AppColors.orange, size: 50),
          Padding(
            padding: EdgeInsetsGeometry.only(top: 30),
            child: Center(
              child: Text('internet_exception'.tr, textAlign: TextAlign.center),
            ),
          ),
          SizedBox(height: height * 0.15),
          InkWell(
            onTap: widget.onPress,
            child: Container(
              height: 44,
              width: 160,
              decoration: BoxDecoration(
                color: AppColors.black,
                borderRadius: BorderRadius.circular(50),
              ),
              child: Center(
                child: Text(
                  'retry',
                  style: Theme.of(
                    context,
                  ).textTheme.titleMedium!.copyWith(color: AppColors.white),
                ),
              ),
            ),
          ),
        ],
      ),
    );
  }
}
