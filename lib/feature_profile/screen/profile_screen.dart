import 'package:easy_localization/easy_localization.dart';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:glow_app/app_colors.dart';
import 'package:shimmer/shimmer.dart';

class ProfileScreen extends StatefulWidget {
  final String? userName;
  const ProfileScreen({super.key, required this.userName});

  @override
  State<ProfileScreen> createState() => _ProfileScreenState();
}

class _ProfileScreenState extends State<ProfileScreen> {
  bool _dataLoaded = false; 

  @override
  void initState() {
    super.initState();
   
    Future.delayed(const Duration(seconds: 2), () {
      setState(() {
        _dataLoaded = true;
      });
    });
  }
  

  Widget _buildShimmer() {
    return Shimmer.fromColors(
      baseColor: Colors.grey.shade300,
      highlightColor: Colors.grey.shade100,
      child: ListView(
        children: [
          // profile section
          Container(
            padding: const EdgeInsets.all(16),
            child: Row(
              children: [
                CircleAvatar(radius: 35, backgroundColor: Colors.white),
                const SizedBox(width: 16),
                Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Container(height: 20, width: 120, color: Colors.white),
                    const SizedBox(height: 8),
                    Container(height: 14, width: 180, color: Colors.white),
                  ],
                ),
              ],
            ),
          ),
          const Divider(),
          // Account title
          Container(height: 16, width: 120, margin: const EdgeInsets.all(8), color: Colors.white),
          // Account list items
          Container(height: 50, margin: const EdgeInsets.symmetric(horizontal: 16, vertical: 4), color: Colors.white),
          Container(height: 50, margin: const EdgeInsets.symmetric(horizontal: 16, vertical: 4), color: Colors.white),
          const Divider(),
          // Orders title
          Container(height: 16, width: 120, margin: const EdgeInsets.all(8), color: Colors.white),
          // Orders list items
          Container(height: 50, margin: const EdgeInsets.symmetric(horizontal: 16, vertical: 4), color: Colors.white),
          Container(height: 50, margin: const EdgeInsets.symmetric(horizontal: 16, vertical: 4), color: Colors.white),
          const Divider(),
          // Logout item
          Container(height: 50, margin: const EdgeInsets.symmetric(horizontal: 16, vertical: 4), color: Colors.white),
        ],
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title:  Text(tr("Profile")),
        centerTitle: true,
      ),
      body: _dataLoaded
          ? ListView(
              children: [
                Container(
                  padding: const EdgeInsets.all(16),
                  child: Row(
                    children: [
                      CircleAvatar(
                        radius: 35,
                        backgroundImage: AssetImage('assets/images/profile_pic.jpg'),
                      ),
                      const SizedBox(width: 16),
                      Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Text(
                             widget.userName!,
                            style: TextStyle(
                                fontSize: 18,
                                fontWeight: FontWeight.bold,
                                color: AppColors.primary),
                          ),
                          Text(
                            "user@example.com",
                            style: TextStyle(color: AppColors.grey),
                          ),
                        ],
                      ),
                    ],
                  ),
                ),
                const Divider(),
                // Account section
                Padding(
                  padding: EdgeInsets.all(8.0),
                  child: Text(
                    tr("account"),
                    style: TextStyle(fontSize: 16, fontWeight: FontWeight.bold),
                  ),
                ),
                ListTile(
                  leading: Icon(Icons.person, color: AppColors.primary),
                  title:  Text(tr("your_profile")),
                  onTap: () {},
                ),
                ListTile(
                  leading: Icon(Icons.lock, color: AppColors.primary),
                  title:  Text(tr("change_password")),
                  onTap: () {},
                ),
                Divider(),
                // Orders section
                Padding(
                  padding: EdgeInsets.all(8.0),
                  child: Text(
                    tr("orders"),
                    style: TextStyle(fontSize: 16, fontWeight: FontWeight.bold),
                  ),
                ),
                ListTile(
                  leading: Icon(Icons.list_alt, color: AppColors.primary),
                  title:  Text(tr("my_orders")),
                  onTap: () {},
                ),
                ListTile(
                  leading: Icon(Icons.local_shipping, color: AppColors.primary),
                  title:  Text(tr("track_orders")),
                  onTap: () {},
                ),
                const Divider(),
                // Logout
                ListTile(
                  leading: Icon(Icons.logout, color: AppColors.primary),
                  title:  Text(tr("logout")),
                  onTap: () {
                    showDialog(
                        context: context,
                        builder: (context) {
                          return AlertDialog(
                            backgroundColor: Colors.white,
                            title: Text('confirm_logout',
                                style: Theme.of(context).textTheme.titleMedium),
                            content: Text(tr("logout_message"),
                                style: Theme.of(context).textTheme.titleSmall),
                            actions: [
                              TextButton(
                                  onPressed: () {
                                    Navigator.pop(context);
                                  },
                                  child:  Text(tr('cancel'))),
                              ElevatedButton(
                                onPressed: () {
                                  SystemNavigator.pop();
                                },
                                child: Text(tr('logout'),
                                    style: TextStyle(color: AppColors.primary)),
                              )
                            ],
                          );
                        });
                  },
                ),
              ],
            )
          : _buildShimmer(),
    );
  }
}
