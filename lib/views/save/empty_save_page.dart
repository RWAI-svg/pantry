import 'package:flutter/material.dart';

import '../../core/components/app_image.dart';
import '../../core/constants/app_defaults.dart';

class EmptySavePage extends StatelessWidget {
  const EmptySavePage({Key? key}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return Column(
      mainAxisAlignment: MainAxisAlignment.center,
      children: [
        const Spacer(flex: 2),
        SizedBox(
          width: MediaQuery.of(context).size.width * 0.7,
          child: const Padding(
            padding: EdgeInsets.all(AppDefaults.padding * 2),
            child: AspectRatio(
              aspectRatio: 1 / 1,
              child:
                  AppImage('assets/images/remote/empty_save_page.png'),
            ),
          ),
        ),
        Text(
          'Oppss!',
          style: Theme.of(context)
              .textTheme
              .titleLarge
              ?.copyWith(fontWeight: FontWeight.bold, color: Colors.black),
        ),
        const SizedBox(height: 8),
        const Text('Sorry, you have no product in your wishlist'),
        const Spacer(),
        SizedBox(
          width: double.infinity,
          child: Padding(
            padding: const EdgeInsets.all(AppDefaults.padding * 2),
            child: ElevatedButton(
              onPressed: () {},
              child: const Text('Start Adding'),
            ),
          ),
        ),
        const Spacer(),
      ],
    );
  }
}
