import 'dart:convert';

import 'package:flutter/material.dart';

import 'package:http/http.dart';
import 'package:qr_code_scanner_plus/qr_code_scanner_plus.dart';
import 'package:scanner/Widgets/round_button.dart';
import 'package:shared_preferences/shared_preferences.dart';

class HomePage extends StatefulWidget {
  const HomePage({super.key});

  @override
  State<HomePage> createState() => _HomePageState();
}

class _HomePageState extends State<HomePage> {
  final GlobalKey qrKey = GlobalKey(debugLabel: "QR");
  Barcode? result;
  QRViewController? controller;
  TextEditingController qrController = TextEditingController();

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Add Belt')),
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
                print ("tapped");
                  // postDataToServer(context);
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

  Future<void> _onQrViewCreated(QRViewController controller) async {
    this.controller = controller;
    controller.scannedDataStream.listen((scanData) async {
      setState(() {
        result = scanData;
        qrController.text = scanData.code ?? '';
      });
    });
  }

//   // Future<void> postDataToServer(String? barcodeData) async {
// void postDataToServer(BuildContext context) async{
//     // if (barcodeData == null) return;

//     try {
//       const token = "29|Nx0xIGs0aC81A95fZ3OHgd2xmXY8ge1Pl6ECiX34036b1207";

//       if (token != null) {
//         final body = jsonEncode({
//           'action': 'add_belt_for_sell',
//           'barcode': qrController.text,
//         });

//         Response response = await post(Uri.parse(Appurl.create_scanner),
//             headers: {
//               'Content-Type': 'application/json',
//               'Authorization':
//                   'Bearer $token', // Pass the token in the Authorization header
//             },
//             body: body);

//         if (response.statusCode == 200) {
//           var data = jsonDecode(response.body.toString());

//           if (data['type'] == 'success') {
//             Utils().toastMessage(data['msg']);

//             if (!mounted) return;

//           } else {
//             Utils().toastMessage(data['msg']);
//           }
//         } else {
//           var data = jsonDecode(response.body.toString());
//           Utils().toastMessage(data['msg']);
//         }
//       } else {
//         Utils().toastMessage("Token is not valid. Please login again.");
//         Navigator.push(context,
//               MaterialPageRoute(builder: (context) => const LoginPage()));
//       }
//     } catch (e) {
//       print(e.toString());
//     }
//   }



  Future<String?> getToken() async {
    final prefs = await SharedPreferences.getInstance();
    return prefs.getString('token');
  }
}
