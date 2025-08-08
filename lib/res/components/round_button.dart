import 'package:flutter/material.dart';
import 'package:getx_mvvm_project/res/colors/app_colors.dart';

class RoundButton extends StatelessWidget {
  final bool loading;
  final String title;
  final double height, width;
  final VoidCallback? onPress;
  final Color textColor, buttonColor;
  const RoundButton({super.key, required this.loading, required this.title, this.height = 50, this.width = 60, this.onPress, this.textColor = AppColors.primary, this.buttonColor = AppColors.secondary});

  @override
  Widget build(BuildContext context) {
    return InkWell(
      onTap: onPress,
      child: Container(
        height: height,
        width: width,
        decoration: BoxDecoration(
          color: buttonColor,
          borderRadius: BorderRadius.circular(50),  
        ),
        child: loading ? Center(child: CircularProgressIndicator()) : Center(
          child: Text(
            title,
            style: TextStyle(color: textColor),
          )
        ),
      ),
    );
  }
}