import 'package:flutter/material.dart';

import '../constants/app_defaults.dart';

class AppImage extends StatelessWidget {
  /// A bundled image with rounded corners that fills its parent
  const AppImage(
    this.src, {
    Key? key,
    this.fit = BoxFit.cover,
    this.radius = AppDefaults.radius,
    this.borderRadius,
  }) : super(key: key);

  /// Asset path
  final String src;
  final BoxFit fit;
  final double radius;
  final BorderRadius? borderRadius;

  @override
  Widget build(BuildContext context) {
    return ClipRRect(
      borderRadius: borderRadius ?? BorderRadius.all(Radius.circular(radius)),
      child: Container(
        decoration: BoxDecoration(
          image: DecorationImage(
            image: AssetImage(src),
            fit: fit,
          ),
        ),
      ),
    );
  }
}
