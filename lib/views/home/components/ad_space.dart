import 'package:flutter/material.dart';

import '../../../core/components/app_image.dart';
import '../../../core/constants/constants.dart';

class AdSpace extends StatelessWidget {
  const AdSpace({
    Key? key,
  }) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: AppDefaults.padding),
      child: SizedBox(
        width: MediaQuery.of(context).size.width,
        child: const AspectRatio(
          aspectRatio: 16 / 9,
          child: AppImage(
            'assets/images/remote/home_page_banner.png',
            fit: BoxFit.contain,
          ),
        ),
      ),
    );
  }
}
