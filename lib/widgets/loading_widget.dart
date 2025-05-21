import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:loading_animation_widget/loading_animation_widget.dart';

class LoadingWidget extends StatelessWidget {
  final double? size;
  final String? message;
  final bool isCircular;

  const LoadingWidget({
    super.key,
    this.size = 100,
    this.message,
    this.isCircular = false,
  });

  @override
  Widget build(BuildContext context) {
    return Center(
      child: LoadingAnimationWidget.beat(
        size: size! * 0.25,
        color: Theme.of(context).primaryColor,
      ),
    );
  }
}
