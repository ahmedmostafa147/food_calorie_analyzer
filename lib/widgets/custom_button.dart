import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';


/// A customizable button widget that can be used throughout the app.
/// Supports various styles, sizes, and states with consistent design.
class CustomButton extends StatelessWidget {
  CustomButton({
    Key? key,
    this.height,
    this.width,
    this.text,
    this.margin,
    this.padding,
    this.onTap,
    this.alignment,
    this.decoration,
    this.textStyle,
    this.buttonTextAlignment = Alignment.center,
    this.prefixWidget,
    this.suffixWidget,
    this.backgroundColor,
    this.borderRadius,
    
  }) : super(key: key);

  final double? height;
  final double? width;
  final String? text;
  final EdgeInsetsGeometry? margin;
  final EdgeInsetsGeometry? padding;
  final VoidCallback? onTap;
  final Alignment? alignment;
  final BoxDecoration? decoration;
  final TextStyle? textStyle;
  final Alignment buttonTextAlignment;
  final Widget? prefixWidget;
  final Widget? suffixWidget;
  final Color? backgroundColor;
  final BorderRadius? borderRadius;

  @override
  Widget build(BuildContext context) {
    return alignment != null
        ? Align(alignment: alignment!, child: _buildButtonWidget())
        : _buildButtonWidget();
  }

  Widget _buildButtonWidget() {
    return Padding(
      padding: margin ?? EdgeInsets.zero,
      child: InkWell(
        onTap: onTap,
        child: Container(
          height: height ?? 56.h,
          width: width ?? double.infinity,
          padding: padding,
          decoration: decoration ??
              BoxDecoration(
                color: backgroundColor ?? Color(0xFF1E232C),
                borderRadius: borderRadius ?? BorderRadius.circular(8.h),
              ),
          child: _buildButtonContent(),
        ),
      ),
    );
  }

  Widget _buildButtonContent() {
    List<Widget> children = [];

    if (prefixWidget != null) {
      children.add(prefixWidget!);
    }

    if (text != null && text!.isNotEmpty) {
      children.add(
        Flexible(
          child: Text(
            text!,
           
            textAlign: TextAlign.center,
          ),
        ),
      );
    }

    if (suffixWidget != null) {
      children.add(suffixWidget!);
    }

    return Align(
      alignment: buttonTextAlignment,
      child: children.length > 1
          ? Row(
              mainAxisSize: MainAxisSize.min,
              mainAxisAlignment: MainAxisAlignment.center,
              children: children,
            )
          : children.first,
    );
  }
}
