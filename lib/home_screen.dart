import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:google_pay/payment_configurations.dart' as payment_configurations;
import 'dart:io';

import 'package:pay/pay.dart';

class HomeScreen extends StatefulWidget {
  const HomeScreen({super.key});

  @override
  State<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> {
  String os = Platform.operatingSystem;


  @override
  Widget build(BuildContext context) {
    int totalAmount = 1000;
    var width = MediaQuery.of(context).size.width;
    List<PaymentItem> paymentItems = [
      PaymentItem(amount: totalAmount.toString(), label: 'Test',status: PaymentItemStatus.final_price),
      // PaymentItem(amount: amount, label: label),
      // PaymentItem(amount: amount, label: label),
    ];

    // We have to create custom logic for the payment items
    // Google Pay Button
    var googlePayButton = GooglePayButton(
      paymentConfiguration: PaymentConfiguration.fromJsonString(
      payment_configurations.defaultGooglePay),
      paymentItems: paymentItems,
      type: GooglePayButtonType.pay,
      width: double.maxFinite,
      height: 80,
      onPaymentResult: (result){
        debugPrint('Payment Result: $result');
        Get.snackbar(
          "", // Leave title empty since you're using `titleText`
          "",
          titleText: Text(
            "Google Pay",
            style: TextStyle(fontSize: 16, fontWeight: FontWeight.bold, color: Colors.grey),
          ),
          messageText: Text(
            "Payment Successful!",
            style: TextStyle(color: Colors.white),
          ),
          backgroundColor: Colors.black,
          snackStyle: SnackStyle.FLOATING,
          snackPosition: SnackPosition.TOP,
          duration: Duration(seconds: 5),
          icon: Icon(Icons.done, color: Colors.white),
          margin: EdgeInsets.symmetric(horizontal: 16, vertical: 10), // Optional
          borderRadius: 8, // Optional
        );

      },
      margin: EdgeInsets.symmetric(vertical: 15),
      loadingIndicator: Center(
        child: CircularProgressIndicator(
          color: Colors.black,
        ),
      ),
    );

    var applePayButton = ApplePayButton(
      paymentConfiguration: PaymentConfiguration.fromJsonString(
          payment_configurations.defaultApplePay),
      paymentItems: [
        PaymentItem(
          label: 'Total',
          amount: '99.99',
          status: PaymentItemStatus.final_price,
        ),
      ],
      style: ApplePayButtonStyle.black,
      width: double.maxFinite,
      type: ApplePayButtonType.buy,
      height: 50,
      onPaymentResult: (result) => debugPrint('Payment Result: $result'),
      margin: EdgeInsets.symmetric(vertical: 15),
      loadingIndicator: Center(
        child: CircularProgressIndicator(
          color: Colors.black,
        ),
      ),
    );



    return Scaffold(
      backgroundColor: Colors.grey,
      appBar: AppBar(
        title: Text(
          'Google Pay & Apple Pay',
          style: TextStyle(color: Colors.white),
        ),
        centerTitle: true,
        backgroundColor: Colors.black,
      ),
      body: Padding(
        padding: EdgeInsets.symmetric(vertical: 20),
        child: Center(
            child: Platform.isIOS
                ? Container(
                    width: MediaQuery.of(context).size.width * 0.8,
                    child: applePayButton,
                  )
                : Container(
                    width: MediaQuery.of(context).size.width * 0.8,
                    child: googlePayButton,
                  )),
      ),
    );
  }
}
