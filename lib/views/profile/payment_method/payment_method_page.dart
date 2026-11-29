import 'package:flutter/material.dart';

import '../../../core/constants/app_defaults.dart';

import '../../../core/components/app_back_button.dart';
import 'components/new_card_row.dart';
import 'components/default_card.dart';
import 'components/payment_option_tile.dart';

class PaymentMethodPage extends StatelessWidget {
  const PaymentMethodPage({Key? key}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        leading: const AppBackButton(),
        title: const Text('Payment Option'),
      ),
      body: Column(
        children: [
          const SizedBox(height: AppDefaults.padding),
          const AddNewCardRow(),
          const PaymentDefaultCard(),
          Align(
            alignment: Alignment.centerLeft,
            child: Padding(
              padding: const EdgeInsets.all(AppDefaults.padding),
              child: Text(
                'Other Payment Option',
                style: Theme.of(context).textTheme.bodyLarge?.copyWith(
                      fontWeight: FontWeight.bold,
                      color: Colors.black,
                    ),
              ),
            ),
          ),
          PaymentOptionTile(
            icon: 'assets/images/remote/payment_method_page.png',
            label: 'Paypal',
            accountName: 'you@pantry.example',
            onTap: () {},
          ),
          PaymentOptionTile(
            icon: 'assets/images/remote/payment_method_page_2.png',
            label: 'Cash on Delivery',
            accountName: 'Pay in Cash',
            onTap: () {},
          ),
          PaymentOptionTile(
            icon: 'assets/images/remote/payment_method_page_3.png',
            label: 'Apple Pay',
            accountName: 'applepay.com',
            onTap: () {},
          ),
        ],
      ),
    );
  }
}
