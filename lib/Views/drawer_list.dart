import 'package:flutter/material.dart';
import 'package:scanner/Views/activelist_page.dart';
import 'package:scanner/Views/expiredlist_page.dart';
import 'package:scanner/Views/login_page.dart';
import 'package:scanner/Views/outlet_page.dart';
import 'package:scanner/Views/scan_qr_code_page.dart';
import 'package:scanner/Views/unpaidlist_page.dart';
import 'package:shared_preferences/shared_preferences.dart';

class DrawerList extends StatelessWidget {
  const DrawerList({super.key});

  @override
  Widget build(BuildContext context) {
    return Drawer(
      child: Column(
        children: <Widget>[
          Container(
            width: double.infinity,
            padding: const EdgeInsets.all(20),
            color: Theme.of(context).primaryColor,
            child: Center(
              child: Column(
                children: <Widget>[
                  Container(
                    width: 100,
                    height: 100,
                    margin: const EdgeInsets.only(top: 30, bottom: 10),
                    decoration: const BoxDecoration(
                        shape: BoxShape.rectangle,
                        image: DecorationImage(
                            image: AssetImage('images/logo.png'),
                            fit: BoxFit.fill)),
                  ),
                  const Text("ZiiZiisland",
                      style: TextStyle(fontSize: 22, color: Colors.white)),
                ],
              ),
            ),
          ),
          ListTile(
            leading: const Icon(Icons.qr_code),
            title: const Text(
              "Outlet",
              style: TextStyle(fontSize: 18),
            ),
            onTap: () {
              Navigator.pop(context);
              Navigator.push(
                context,
                MaterialPageRoute(builder: (context) => const OutletPage()),
              );
            },
          ),
          ListTile(
            leading: const Icon(Icons.view_quilt_rounded),
            title: const Text(
              "Active Subsription List",
              style: TextStyle(fontSize: 18),
            ),
            onTap: () {
              Navigator.pop(context);
              Navigator.push(
                context,
                MaterialPageRoute(builder: (context) => const ActivelistPage()),
              );
            },
          ),
          ListTile(
            leading: const Icon(Icons.sell),
            title: const Text(
              "Expired Subsription List",
              style: TextStyle(fontSize: 18),
            ),
            onTap: () {
              Navigator.pop(context);
              Navigator.push(
                context,
                MaterialPageRoute(builder: (context) => const ExpiredList()),
              );
            },
          ),
          ListTile(
            leading: const Icon(Icons.qr_code_scanner),
            title: const Text(
              "Unpaid Subsription List",
              style: TextStyle(fontSize: 18),
            ),
            onTap: () {
              Navigator.pop(context);
              Navigator.push(
                context,
                MaterialPageRoute(builder: (context) => const UnpaidList()),
              );
            },
          ),
         
           ListTile(
            leading: const Icon(Icons.person_search),
            title:  const Text(
              "Log Out",
              style: TextStyle(fontSize: 18),
            ),
            onTap: () async{
              final prefs = await SharedPreferences.getInstance();
              prefs.setBool("isLoggedIn", false);
              await prefs.remove('token'); 

              // ignore: use_build_context_synchronously
              Navigator.pop(context);
              Navigator.push(
                // ignore: use_build_context_synchronously
                context,
                MaterialPageRoute(builder: (context) => const LoginPage()),
              );
            }
          ),

        ],
      ),
    );
  }
}
