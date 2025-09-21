import 'dart:convert';

import 'package:flutter/material.dart';
import 'package:http/http.dart';
import 'package:scanner/Models/outletlist_model.dart';
import 'package:scanner/Utils/utils.dart';
import 'package:scanner/Views/drawer_list.dart';
import 'package:scanner/Views/login_page.dart';
import 'package:scanner/Views/scan_qr_code_page.dart';
import 'package:scanner/urls.dart';
import 'package:shared_preferences/shared_preferences.dart';

class OutletPage extends StatefulWidget {
  const OutletPage({super.key});

  @override
  State<OutletPage> createState() => _OutletPageState();
}

class _OutletPageState extends State<OutletPage> {
  List<OutletListModel> outletList = [];

  Future<List<OutletListModel>> getOutletApi() async {
    try {
      // const token = "3|cExrvYj99uOf8tij7WzLXT5MN7aRwqFSU9yaagDDbd0ac281";
      final token = await getToken();

      if (token != null) {
        Response response = await get(
          Uri.parse(Appurl.outlet_list),
          headers: {
            'Content-Type': 'application/json',
            'Authorization':
                'Bearer $token', // Pass the token in the Authorization header
          },
        );

        if (response.statusCode == 200) {
          var data = jsonDecode(response.body.toString());
          print(data['data']);
          outletList.clear();
          for (Map i in data['data']) {
            outletList.add(OutletListModel.fromJson(i));
          }
        } else {
          var data = jsonDecode(response.body.toString());
          Utils().toastMessage(data['msg']);
        }
      } else {
        Utils().toastMessage("Token is not valid. Please login again.");
        Navigator.push(context,
            MaterialPageRoute(builder: (context) => const LoginPage()));
      }
    } catch (e) {
      print(e.toString());
    }
    print(outletList);
    return outletList;
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Outlet List'),
      ),
      drawer: const DrawerList(),

      body: Column(
        children: [
          Expanded(
            child: FutureBuilder(
              future: getOutletApi(),
              builder: (context, snapshot) {
                if (!snapshot.hasData) {
                  return Text("Loading");
                } else {
                  return ListView.builder(
                      itemCount: outletList.length,
                      itemBuilder: (context, index) {
                        return Card(
                          child: ListTile(
                            title: Center(
                              child: Text(
                                outletList[index].title ?? "", // just the title
                                textAlign: TextAlign.center,
                                style: const TextStyle(
                                    fontSize: 16,
                                    fontWeight: FontWeight
                                        .w500), // ensures text is centered
                              ),
                            ),
                            onTap: () {
                              Navigator.push(
                                context,
                                MaterialPageRoute(
                                  builder: (context) => ScanQRCodePage(
                                    outletId: outletList[index].id!,
                                  ),
                                ),
                              );
                            },
                          ),
                        );
                      });
                }
              },
            ),
          )
        ],
      ),
    );
  }

  
  Future<String?> getToken() async {
    final prefs = await SharedPreferences.getInstance();
    return prefs.getString('token');
  }
}
