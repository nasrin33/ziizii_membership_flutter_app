import 'dart:convert';
import 'dart:ui';

import 'package:flutter/material.dart';
import 'package:http/http.dart';
import 'package:qr_code_scanner_plus/qr_code_scanner_plus.dart';
import 'package:scanner/Utils/utils.dart';
import 'package:scanner/Views/drawer_list.dart';
import 'package:scanner/Views/login_page.dart';
import 'package:scanner/Views/subscription_details.dart';
import 'package:scanner/Widgets/round_button.dart';
import 'package:scanner/urls.dart';
import 'package:shared_preferences/shared_preferences.dart';

class ScanQRCodePage extends StatefulWidget {
  final int outletId;
  const ScanQRCodePage({super.key, required this.outletId});

  @override
  State<ScanQRCodePage> createState() => _ScanQRCodePageState();
}

class _ScanQRCodePageState extends State<ScanQRCodePage> {
  final GlobalKey qrKey = GlobalKey(debugLabel: "QR");
  Barcode? result;
  QRViewController? controller;
  TextEditingController qrController = TextEditingController();

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Scan QR Code')),
      drawer: const DrawerList(),

      body: Padding(
        padding: const EdgeInsets.symmetric(horizontal: 20),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.center,
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Expanded(
              flex: 5,
              child: QRView(key: qrKey, onQRViewCreated: _onQrViewCreated),
            ),
            const SizedBox(
              height: 10,
            ),
            TextFormField(
              keyboardType: TextInputType.text,
              controller: qrController,
              obscureText: false,
              decoration: const InputDecoration(
                  labelText: "Enter QR Code",
                  border: OutlineInputBorder(),
                  suffixIcon: Icon(Icons.qr_code)),
              validator: (value) {
                if (value!.isEmpty) {
                  return 'Enter QR Code';
                }

                return null;
              },
            ),
            const SizedBox(
              height: 20,
            ),
            RoundButton(
              title: 'Post',
              onTap: () {
                // print ("tapped");
                postDataToServer(context);
              },
            ),
            const SizedBox(
              height: 10,
            ),
          ],
        ),
      ),
    );
  }


  Future<String?> getToken() async {
    final prefs = await SharedPreferences.getInstance();
    return prefs.getString('token');
  }

  Future<void> _onQrViewCreated(QRViewController controller) async {
    this.controller = controller;
    controller.scannedDataStream.listen((scanData) async {
      setState(() {
        result = scanData;
        qrController.text = scanData.code ?? '';
      });
    });
  }

  void postDataToServer(BuildContext context) async {
    // if (barcodeData == null) return;

    try {

      final token = await getToken();

      // const token = "3|cExrvYj99uOf8tij7WzLXT5MN7aRwqFSU9yaagDDbd0ac281";

      if (token != null) {
        final body = jsonEncode({
          'qr_code': qrController.text,
        });

        print(Appurl.createScanner(widget.outletId));

        Response response =
            await post(Uri.parse(Appurl.createScanner(widget.outletId)),
                headers: {
                  'Content-Type': 'application/json',
                  'Authorization':
                      'Bearer $token', // Pass the token in the Authorization header
                },
                body: body);

        if (response.statusCode == 200) {
          var data = jsonDecode(response.body.toString());
          print(data);

          if (data['success'] == true) {
            var subscriptions = data['subscriptions'];
            if (!mounted) return;

             Navigator.push(
              context,
              MaterialPageRoute(
                builder: (context) => SubscriptionDetails(
                  subscriptionId: subscriptions[0]['id']!,
                  name: subscriptions[0]['kid_name']!,
                  paymentStatus: subscriptions[0]['payment_status']!,
                  paymentMethod: subscriptions[0]['payment_method']!,
                  subscriptionDate: subscriptions[0]['subscription_date']!,
                  validTillDate: subscriptions[0]['valid_till_date']!,
                  outletTitle: subscriptions[0]['outlet_title']!,
                  lastScanAt: subscriptions[0]['last_scan_at']!,

                ),
              ),
             );

          } else {
            var subscriptions = data['subscriptions'];

            // print first id
            print(subscriptions[0]['id']);
            Utils().toastMessage(data['alerts'][0]);
            Navigator.push(
              context,
              MaterialPageRoute(
                builder: (context) => SubscriptionDetails(
                  subscriptionId: subscriptions[0]['id']!,
                  name: subscriptions[0]['kid_name']!,
                  paymentStatus: subscriptions[0]['payment_status']!,
                  paymentMethod: subscriptions[0]['payment_method']!,
                  subscriptionDate: subscriptions[0]['subscription_date']!,
                  validTillDate: subscriptions[0]['valid_till_date']!,
                  outletTitle: subscriptions[0]['outlet_title']!,
                  lastScanAt: subscriptions[0]['last_scan_at']!,

                ),
              ),
            );
          }
        } else {
          // var data = jsonDecode(response.body.toString());
          Utils().toastMessage("Failed");
        }
      } else {
        Utils().toastMessage("Token is not valid. Please login again.");
        Navigator.push(context,
            MaterialPageRoute(builder: (context) => const LoginPage()));
      }
    } catch (e) {
      print(e.toString());
    }
  }

}
