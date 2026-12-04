import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

import 'custom_text.dart';

class CustomButton extends StatefulWidget {
  const CustomButton({
    super.key,
    this.buttonType = 'elevated',
    required this.buttonName,
    this.fontColor = Colors.black,
    required this.onPressed,
    this.outlineColor = Colors.black,
  });

  final String buttonType;
  final String buttonName;
  final Color fontColor;
  final VoidCallback onPressed;
  final Color outlineColor;

  @override
  State<CustomButton> createState() => _CustomButtonState();
}

class _CustomButtonState extends State<CustomButton> {
  @override
  Widget build(BuildContext context) {
    final padding = EdgeInsets.symmetric(
      horizontal: ScreenUtil().setWidth(30),
      vertical: ScreenUtil().setHeight(10),
    );
    final shape = RoundedRectangleBorder(
      borderRadius: BorderRadius.circular(10),
    );
    final label = CustomText(
      text: widget.buttonName,
      fontSize: ScreenUtil().setSp(12),
      color: widget.fontColor,
    );
    final buttonType = widget.buttonType.toLowerCase();

    if (buttonType == 'outlined') {
      return OutlinedButton(
        onPressed: widget.onPressed,
        style: OutlinedButton.styleFrom(
          padding: padding,
          shape: shape,
          side: BorderSide(color: widget.outlineColor),
        ),
        child: label,
      );
    }

    if (buttonType == 'text') {
      return TextButton(
        onPressed: widget.onPressed,
        style: TextButton.styleFrom(padding: padding, shape: shape),
        child: label,
      );
    }

    return ElevatedButton(
      onPressed: widget.onPressed,
      style: ElevatedButton.styleFrom(padding: padding, shape: shape),
      child: label,
    );
  }
}
