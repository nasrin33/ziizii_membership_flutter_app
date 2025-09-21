import 'dart:convert';

import 'package:flutter/material.dart';
import 'package:http/http.dart';
import 'package:scanner/Utils/utils.dart';
import 'package:scanner/Views/drawer_list.dart';
import 'package:scanner/Views/login_page.dart';
import 'package:scanner/Widgets/color_button.dart';
import 'package:scanner/Widgets/title_value.dart';
import 'package:scanner/urls.dart';
import 'package:shared_preferences/shared_preferences.dart';

class SubscriptionDetails extends StatefulWidget {
  final int subscriptionId;
  final String validTillDate, subscriptionDate, paymentMethod, paymentStatus, name, outletTitle, lastScanAt;
  
  const SubscriptionDetails({super.key, required this.subscriptionId, required this.validTillDate, required this.subscriptionDate, required this.paymentMethod, required this.paymentStatus, required this.outletTitle, required this.lastScanAt, required this.name});

  @override
  State<SubscriptionDetails> createState() => _SubscriptionDetailsState();
}

class _SubscriptionDetailsState extends State<SubscriptionDetails> {
  @override
  Widget build(BuildContext context) {
   return Scaffold(
      appBar: AppBar(
        title: const Text("Subscription Details"),
      ),
      drawer: const DrawerList(),

      body: Padding(
        padding: const EdgeInsets.all(16.0),
        child: Card(
          elevation: 4,
          shape:
              RoundedRectangleBorder(borderRadius: BorderRadius.circular(16)),
          child: Padding(
            padding: const EdgeInsets.all(16.0),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              mainAxisSize: MainAxisSize.min,
              children: [
                // Subtitle texts
                Text("Name: ${widget.name}",
                    style: const TextStyle(fontSize: 14)),
                 Text("Last Scan: ${widget.lastScanAt}",
                    style: const TextStyle(fontSize: 14)),
                Text("Subscription Date: ${widget.subscriptionDate}",
                    style: const TextStyle(fontSize: 14)),
                Text("Valid till: ${widget.validTillDate}",
                    style: const TextStyle(fontSize: 14)),
                Text("Method: ${widget.paymentMethod}",
                    style: const TextStyle(fontSize: 14)),
                Text("Payment Status: ${widget.paymentStatus}",
                    style: const TextStyle(fontSize: 14)),
                Text("Outlet: ${widget.outletTitle}",
                    style: const TextStyle(fontSize: 14)),

                const SizedBox(height: 20),

                // 5 fixed buttons
                Wrap(
                  alignment: WrapAlignment.center,
                  spacing: 8,
                  runSpacing: 12,
                  children: [
                    ColorButton(
                      text: "Ziiziian",
                      color: Colors.blue,
                      onTap: () {

                        getZiiZiianData(context, widget.subscriptionId);
                        // showZiiZiianDialog(context);
                      },
                    ),
                    ColorButton(
                      text: "Sponsor",
                      color: Colors.green,
                      onTap: () {
                        getSponsorData(context, widget.subscriptionId);
                        // showSponsorDialog(context);
                      },
                    ),
                    ColorButton(
                      text: "Package",
                      color: Colors.orange,
                      onTap: () {
                        getPackageData(context, widget.subscriptionId);
                      },
                    ),
                    ColorButton(
                      text: "Delete",
                      color: Colors.red,
                      onTap: () {
                        showDeleteDialog(context, widget.subscriptionId);
                      },
                    ),
                    ColorButton(
                      text: "Scan History",
                      color: Colors.purple,
                      onTap: () {
                        getScanHistory(context, widget.subscriptionId);
                      },
                    ),
                  ],
                ),
              ],
            ),
          ),
        ),
      ),
    );

  }

    
  Future<String?> getToken() async {
    final prefs = await SharedPreferences.getInstance();
    return prefs.getString('token');
  }
  
  void showZiiZiianDialog(BuildContext context, subscription) {
    showDialog(
      context: context,
      builder: (BuildContext context) {
        return Dialog(
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(20),
          ),
          child: Padding(
            padding: const EdgeInsets.all(20),
            child: Column(
              mainAxisSize: MainAxisSize.min,
              children: [
                const Text(
                  "ZiiZiian",
                  style: TextStyle(
                    fontSize: 20,
                    fontWeight: FontWeight.bold,
                  ),
                ),

                // Profile image
                const CircleAvatar(
                  radius: 50,
                  backgroundImage: AssetImage("images/logo.png"), // your image
                ),
                const SizedBox(height: 16),

                // Name
                 Text(
                  subscription['name'],
                  style: const TextStyle(
                    fontSize: 16,
                    fontWeight: FontWeight.bold,
                  ),
                ),

                const SizedBox(height: 12),

                // Details
                 TitleValue(title: "Date of Birth", value: subscription['dob']),
                 TitleValue(
                    title: "Age", value: subscription['age']),
                 TitleValue(title: "Gender", value: subscription['gender'],),
                 TitleValue(title: "School", value: subscription['school']),
                 TitleValue(title: "Class", value: subscription['class']),

                const SizedBox(height: 20),

                // Close button

                ColorButton(
                  text: "Close",
                  color: Colors.red,
                  onTap: () {
                    Navigator.of(context).pop();
                  },
                ),
              ],
            ),
          ),
        );
      },
    );
  }


  void showSponsorDialog(BuildContext context, subscription) {
    showDialog(
      context: context,
      builder: (BuildContext context) {
        return Dialog(
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(20),
          ),
          child: Padding(
            padding: const EdgeInsets.all(20),
            child: Column(
              mainAxisSize: MainAxisSize.min,
              children: [
                const Text(
                  "Sponsor",
                  style: TextStyle(
                    fontSize: 20,
                    fontWeight: FontWeight.bold,
                  ),
                ),

                // Profile image
                const CircleAvatar(
                  radius: 50,
                  backgroundImage: AssetImage("images/logo.png"), // your image
                ),
                const SizedBox(height: 16),

                // Name
                const Text(
                  "Primary Sponsor",
                  style: TextStyle(
                    fontSize: 16,
                    fontWeight: FontWeight.bold,
                  ),
                ),

                const SizedBox(height: 12),

                // Details
                TitleValue(title: "Name", value: subscription['primary_guardian']['name']),
                TitleValue(
                    title: "Phone", value: subscription['primary_guardian']['phone']),
                TitleValue(title: "Relation", value: subscription['primary_guardian']['relation']),
                TitleValue(title: "Address", value: subscription['primary_guardian']['address']),

                const SizedBox(height: 10),

                const Text(
                  "Secondary Sponsor",
                  style: TextStyle(
                    fontSize: 16,
                    fontWeight: FontWeight.bold,
                  ),
                ),

                const SizedBox(height: 12),

                // Details
                TitleValue(title: "Name", value: subscription['secondary_guardian']['name']),
                TitleValue(
                    title: "Phone", value: subscription['secondary_guardian']['phone']),
                TitleValue(title: "Relation", value: subscription['secondary_guardian']['relation']),

                const SizedBox(height: 20),

                // Close button

                ColorButton(
                  text: "Close",
                  color: Colors.red,
                  onTap: () {
                    Navigator.of(context).pop();
                  },
                ),
              ],
            ),
          ),
        );
      },
    );
  }
  
  
  void showPackageDialog(BuildContext context, subscription) {
               
    showDialog(
      context: context,
      builder: (BuildContext context) {
        return Dialog(
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(20),
          ),
          child: Padding(
            padding: const EdgeInsets.all(20),
            child: Column(
              mainAxisSize: MainAxisSize.min,
              children: [
                const Text(
                  "Package",
                  style: TextStyle(
                    fontSize: 20,
                    fontWeight: FontWeight.bold,
                  ),
                ),

                // Profile image
                const CircleAvatar(
                  radius: 50,
                  backgroundImage: AssetImage("images/logo.png"), // your image
                ),
                const SizedBox(height: 16),

                // Name
                const Text(
                  "Package Information",
                  style: TextStyle(
                    fontSize: 16,
                    fontWeight: FontWeight.bold,
                  ),
                ),

                const SizedBox(height: 12),

                // Details
                TitleValue(title: "Package Name", value: subscription['package_name'].toString()),
                TitleValue(
                    title: "Price", value: subscription['price']),
                TitleValue(title: "Duration days", value: subscription['duration_days']),
                TitleValue(title: "Max Entry", value: subscription['max_entry']),
                TitleValue(title: "Daily Limit", value: subscription['daily_limit']),


                const SizedBox(height: 10),


             

              
                // Close button

                ColorButton(
                  text: "Close",
                  color: Colors.red,
                  onTap: () {
                    Navigator.of(context).pop();
                  },
                ),
              ],
            ),
          ),
        );
      },
    );
  }
  


  void getZiiZiianData(BuildContext context, int? id) async{
     try {
      // const token = "3|cExrvYj99uOf8tij7WzLXT5MN7aRwqFSU9yaagDDbd0ac281";
      final token = await getToken();

      print (id);

      if (token != null) {
        final body = jsonEncode({
          'id': id,
          'type':'ziiziian'
        });


        Response response =
            await post(Uri.parse(Appurl.subscription_info),
                headers: {
                  'Content-Type': 'application/json',
                  'Authorization':
                      'Bearer $token', // Pass the token in the Authorization header
                },
                body: body);

        print (response.statusCode);

        if (response.statusCode == 200) {
          var data = jsonDecode(response.body.toString());
          print(data);

          if (data['success'] == true) {
            var subscription = data['subscription'];
            showZiiZiianDialog(context, subscription);
            print (subscription['name']);
            if (!mounted) return;

        
          } else {
            // var subscription = data['subscriptions'];

            // print first id
            Utils().toastMessage(data['alerts'][0]);
            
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


  void getSponsorData(BuildContext context, int? id) async{
     try {
      // const token = "3|cExrvYj99uOf8tij7WzLXT5MN7aRwqFSU9yaagDDbd0ac281";
      final token = await getToken();

      print (id);

      if (token != null) {
        final body = jsonEncode({
          'id': id,
          'type':'sponsor'
        });


        Response response =
            await post(Uri.parse(Appurl.subscription_info),
                headers: {
                  'Content-Type': 'application/json',
                  'Authorization':
                      'Bearer $token', // Pass the token in the Authorization header
                },
                body: body);

        print (response.statusCode);

        if (response.statusCode == 200) {
          var data = jsonDecode(response.body.toString());
          print(data);

          if (data['success'] == true) {
            var subscription = data['subscription'];
            showSponsorDialog(context, subscription);
            if (!mounted) return;

        
          } else {
            // var subscription = data['subscriptions'];

            // print first id
            Utils().toastMessage(data['alerts'][0]);
            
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

  
  void getPackageData(BuildContext context, int? id) async{
     try {
      // const token = "3|cExrvYj99uOf8tij7WzLXT5MN7aRwqFSU9yaagDDbd0ac281";
      final token = await getToken();

      print (id);

      if (token != null) {
        final body = jsonEncode({
          'id': id,
          'type':'package'
        });


        Response response =
            await post(Uri.parse(Appurl.subscription_info),
                headers: {
                  'Content-Type': 'application/json',
                  'Authorization':
                      'Bearer $token', // Pass the token in the Authorization header
                },
                body: body);

        print (response.statusCode);

        if (response.statusCode == 200) {
          var data = jsonDecode(response.body.toString());
          print(data);

          if (data['success'] == true) {
            var subscription = data['subscription'];
            showPackageDialog(context, subscription);
            if (!mounted) return;

        
          } else {
            // var subscription = data['subscriptions'];

            // print first id
            Utils().toastMessage(data['alerts'][0]);
            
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
  
  void showDeleteDialog(BuildContext context, int? id) {

    showDialog(
    context: context,
    builder: (BuildContext context) {
      return AlertDialog(
        title: const Text("Confirm Delete"),
        content: const Text("Are you sure you want to delete this subscription?"),
        actions: [
          TextButton(
            onPressed: () {
              Navigator.of(context).pop(); // Close the dialog
            },
            child: const Text("Cancel"),
          ),
          TextButton(
            onPressed: () {
              postDeleteToServer(context, id);
              Navigator.of(context).pop(); // Close the dialog
              // Add delete logic here
              print("Deleted");
            },
            child: const Text("Delete"),
          ),
        ],
      );
    },
  );
  }
  
  void postDeleteToServer(BuildContext context, int? id) async {

    try {
      final token = await getToken();
      // const token = "3|cExrvYj99uOf8tij7WzLXT5MN7aRwqFSU9yaagDDbd0ac281";


    if (token != null) {

      Response response = await delete(Uri.parse(Appurl.deleteSubscription(id as int)),
          headers: {
            'Content-Type': 'application/json',
            'Authorization':
                'Bearer $token', // Pass the token in the Authorization header
          },
          );

      if (response.statusCode == 200) {
        var data = jsonDecode(response.body.toString());

        if (data['type'] == 'success') {
          Utils().toastMessage(data['message']);
        } else {
          var data = jsonDecode(response.body.toString());
          Utils().toastMessage(data['message']);
        }
      } else {
        Utils().toastMessage("Token is not valid. Please login again.");
        Navigator.push(context,
            MaterialPageRoute(builder: (context) => const LoginPage()));
      }
    }
  } catch (e) {
    print(e.toString());
  }
  }

 
  void getScanHistory(BuildContext context, int? id) async{
     try {

      
      final token = await getToken();
      print (id);

      if (token != null) {
       

        Response response =
            await post(Uri.parse(Appurl.scanHistory(id as int)),
                headers: {
                  'Content-Type': 'application/json',
                  'Authorization':
                      'Bearer $token', // Pass the token in the Authorization header
                },
              );

        print (response.statusCode);

        if (response.statusCode == 200) {
          var data = jsonDecode(response.body.toString());
          print(data);

          if (data['success'] == true) {
            var history = data['history'];
            showScanHistoryDialog(context, history);
            print (history);
            if (!mounted) return;

        
          } else {
            // var subscription = data['subscriptions'];

            // print first id
            Utils().toastMessage(data['alerts'][0]);
            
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
  

  void showScanHistoryDialog(BuildContext context, List<dynamic> history) {
  showDialog(
    context: context,
    builder: (BuildContext context) {
      return Dialog(
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(20),
        ),
        child: Padding(
          padding: const EdgeInsets.all(16.0),
          child: SingleChildScrollView(
            child: Column(
              mainAxisSize: MainAxisSize.min,
              children: [
                const Text(
                  "Scan History",
                  style: TextStyle(
                    fontSize: 20,
                    fontWeight: FontWeight.bold,
                  ),
                ),

                const SizedBox(height: 16),

                SingleChildScrollView(
                  scrollDirection: Axis.horizontal, // allow horizontal scroll
                  child: DataTable(
                    columns: const [
                      DataColumn(label: Text("ID")),
                      DataColumn(label: Text("Scanned By")),
                      DataColumn(label: Text("Scan DateTime")),
                      DataColumn(label: Text("Scan IP")),
                    ],
                    rows: history.map((item) {
                      String dateTime = "${item['scan_time'] ?? ''}";
                      return DataRow(cells: [
                        DataCell(Text(item['id'].toString())),
                        DataCell(Text(item['scanned_by'].toString())),
                         DataCell(Text(dateTime)),
                        DataCell(Text(item['scan_ip'] ?? "")),
                      ]);
                    }).toList(),
                  ),
                ),

                const SizedBox(height: 20),

                ColorButton(
                  text: "Close",
                  color: Colors.red,
                  onTap: () {
                    Navigator.of(context).pop();
                  },
                ),
              ],
            ),
          ),
        ),
      );
    },
  );
}


}