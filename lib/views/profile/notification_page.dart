import 'package:flutter/material.dart';

import '../../core/components/app_back_button.dart';
import '../../core/components/app_image.dart';
import '../../core/constants/app_defaults.dart';

class NotificationPage extends StatelessWidget {
  const NotificationPage({Key? key}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        leading: const AppBackButton(),
        title: const Text(
          'Notification',
        ),
      ),
      body: ListView(
        padding: const EdgeInsets.only(top: AppDefaults.padding),
        children: const [
          NotificationTile(
            imageLink: 'assets/images/remote/notification_page.png',
            title: 'Gifts Offer',
            subtitle: 'Hot Deal Buy one get free on Offfer Hery...',
            time: 'Now',
          ),
          NotificationTile(
            imageLink: 'assets/images/remote/notification_page_2.png',
            title: 'Coupon Offer',
            subtitle: 'Hot Deal Buy one get free on Offfer Hery...',
            time: '10 Minutes Ago',
          ),
          NotificationTile(
            imageLink: 'assets/images/remote/notification_page_3.png',
            title: 'Congratulations',
            subtitle: 'You get your order...',
            time: '15 Minutes Ago',
          ),
          NotificationTile(
            imageLink: 'assets/images/remote/notification_page_4.png',
            title: 'Your Order Cancelled',
            subtitle: 'Hot Deal Buy one get free on Offfer Hery...',
            time: '15 Minutes Ago',
          ),
          NotificationTile(
            imageLink: 'assets/images/remote/notification_page_5.png',
            title: 'Great Winter Discounts',
            subtitle: 'Hot Deal Buy one get free on Offfer Hery...',
            time: '15 Minutes Ago',
          ),
          NotificationTile(
            imageLink: 'assets/images/remote/notification_page_6.png',
            title: '20% off vegetables',
            subtitle: 'Hot Deal Buy one get free on Offfer Hery...',
            time: '15 Minutes Ago',
          ),
          NotificationTile(
            imageLink: 'assets/images/remote/notification_page_5.png',
            title: 'Great Winter Discounts',
            subtitle: 'Hot Deal Buy one get free on Offfer Hery...',
            time: '15 Minutes Ago',
          ),
          NotificationTile(
            imageLink: 'assets/images/remote/notification_page_6.png',
            title: '20% off vegetables',
            subtitle: 'Hot Deal Buy one get free on Offfer Hery...',
            time: '15 Minutes Ago',
          ),
          NotificationTile(
            imageLink: 'assets/images/remote/notification_page_3.png',
            title: 'Congratulations',
            subtitle: 'You get your order...',
            time: '15 Minutes Ago',
          ),
        ],
      ),
    );
  }
}

class NotificationTile extends StatelessWidget {
  const NotificationTile({
    Key? key,
    this.imageLink,
    required this.title,
    required this.subtitle,
    required this.time,
  }) : super(key: key);

  final String? imageLink;
  final String title;
  final String subtitle;
  final String time;

  @override
  Widget build(BuildContext context) {
    return InkWell(
      onTap: () {},
      child: Padding(
        padding: const EdgeInsets.all(8.0),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            ListTile(
              leading: imageLink != null
                  ? AspectRatio(
                      aspectRatio: 1 / 1,
                      child: AppImage(imageLink!),
                    )
                  : null,
              title: Text(
                title,
                style: Theme.of(context).textTheme.bodyLarge?.copyWith(
                      fontWeight: FontWeight.bold,
                      color: Colors.black,
                    ),
              ),
              subtitle: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                mainAxisSize: MainAxisSize.min,
                children: [
                  const SizedBox(height: 4),
                  Text(subtitle),
                  const SizedBox(height: 4),
                  Text(
                    time,
                    style: Theme.of(context).textTheme.bodySmall,
                  ),
                ],
              ),
            ),
            const Padding(
              padding: EdgeInsets.only(left: 86),
              child: Divider(thickness: 0.1),
            ),
          ],
        ),
      ),
    );
  }
}
