import 'dart:convert';
import 'package:academy_instructor/models/user.dart';
import 'package:academy_instructor/providers/auth.dart';
import 'package:academy_instructor/screens/account_screen.dart';
import 'package:academy_instructor/screens/course_create_screen.dart';
import 'package:academy_instructor/screens/course_manager.dart';
import 'package:academy_instructor/screens/payout_report_screen.dart';
import 'package:academy_instructor/screens/sales_report_screen.dart';
import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:shared_preferences/shared_preferences.dart';

class NavDrawer extends StatefulWidget {
  const NavDrawer({Key? key}) : super(key: key);

  @override
  // ignore: library_private_types_in_public_api
  _NavDrawerState createState() => _NavDrawerState();
}

class _NavDrawerState extends State<NavDrawer> {
  // ignore: unused_field
  User _user = User();
  bool _isInit = true;
  dynamic userName;
  dynamic userEmail;
  dynamic userImage;

  @override
  void didChangeDependencies() async {
    if (_isInit) {
      await Provider.of<Auth>(context).getUserInfo().then((_) {
        setState(() {
          _user = Provider.of<Auth>(context, listen: false).user;
        });
      });
    }
    _isInit = false;
    super.didChangeDependencies();
  }

  Future<void> getUserInfo() async {
    dynamic userData;
    final prefs = await SharedPreferences.getInstance();
    setState(() {
      userData = (prefs.getString('userData') ?? '');
    });
    if (userData != null && userData.isNotEmpty) {
      final response = jsonDecode(userData);
      setState(() {
        userName = response['first_name'] + " " + response['last_name'];
        userEmail = response['email'];
        userImage = response['image'];
      });
    }
  }

  @override
  void initState() {
    super.initState();
    getUserInfo();
  }

  @override
  Widget build(BuildContext context) {
    return Drawer(
      child: Container(
        color: const Color.fromRGBO(244, 244, 244, 1),
        child: Padding(
          padding: const EdgeInsets.all(15.0),
          child: ListView(
            children: [
              Padding(
                padding:
                    const EdgeInsets.only(left: 15.0, bottom: 10.0, top: 10),
                child: Container(
                  alignment: Alignment.centerLeft,
                  child: userImage == null
                      ? const CircleAvatar(
                          radius: 50,
                          backgroundImage: AssetImage('assets/loading_animated.gif'),
                          backgroundColor: Colors.grey,
                        )
                      : CircleAvatar(
                          radius: 50,
                          backgroundImage: NetworkImage(userImage),
                          backgroundColor: Colors.grey,
                        ),
                ),
              ),
              Padding(
                padding: const EdgeInsets.only(
                  left: 15.0,
                ),
                child: userName == null
                    ? const Text('')
                    : Text(
                        userName,
                        style: const TextStyle(
                            fontWeight: FontWeight.w700, fontSize: 16),
                      ),
              ),
              Padding(
                padding: const EdgeInsets.only(left: 15.0),
                child: userEmail == null
                    ? const Text('')
                    : Text(
                        userEmail,
                        style: const TextStyle(color: Colors.black54),
                      ),
              ),
              const Divider(
                color: Colors.black45,
              ),
              InkWell(
                onTap: () {
                  Navigator.of(context).pop();
                  Navigator.push(context, MaterialPageRoute(builder: (context) {
                    return const CourseManagerScreen();
                  }));
                },
                child: const ListTile(
                  title: Align(
                      alignment: Alignment(-1.35, 0),
                      child: Text('Course Manager')),
                  leading: Icon(
                    Icons.local_mall_outlined,
                    color: Colors.black45,
                  ),
                ),
              ),
              InkWell(
                onTap: () {
                  Navigator.of(context).pop();
                  Navigator.push(context, MaterialPageRoute(builder: (context) {
                    return const CourseCreateScreen();
                  }));
                },
                child: const ListTile(
                  title: Align(
                      alignment: Alignment(-1.30, 0),
                      child: Text('Create Course')),
                  leading: Icon(
                    Icons.create_outlined,
                    color: Colors.black45,
                  ),
                ),
              ),
              InkWell(
                onTap: () {
                  Navigator.of(context).pop();
                  Navigator.push(context, MaterialPageRoute(builder: (context) {
                    return const SalesReportScreen();
                  }));
                },
                child: const ListTile(
                  title: Align(
                      alignment: Alignment(-1.25, 0),
                      child: Text('Sales Report')),
                  leading: Icon(
                    Icons.double_arrow_sharp,
                    color: Colors.black45,
                  ),
                ),
              ),
              InkWell(
                onTap: () {
                  Navigator.of(context).pop();
                  Navigator.push(context, MaterialPageRoute(builder: (context) {
                    return const PayoutReportScreen();
                  }));
                },
                child: const ListTile(
                  title: Align(
                      alignment: Alignment(-1.25, 0),
                      child: Text('Payout Report')),
                  leading: Icon(
                    Icons.payment,
                    color: Colors.black45,
                  ),
                ),
              ),
              InkWell(
                onTap: () {
                  Navigator.of(context).pop();
                  Navigator.of(context).pushNamed(AccountScreen.routeName);
                },
                child: const ListTile(
                  title: Align(
                      alignment: Alignment(-1.15, 0), child: Text('Profile')),
                  leading: Icon(Icons.person, color: Colors.black45),
                ),
              ),
              const Divider(
                color: Colors.black45,
              ),
              InkWell(
                onTap: () {
                  Navigator.of(context).pop();
                  Provider.of<Auth>(context, listen: false).logout().then((_) =>
                      Navigator.pushNamedAndRemoveUntil(
                          context, '/auth', (r) => false));
                },
                child: const ListTile(
                  title: Align(
                      alignment: Alignment(-1.15, 0), child: Text('Sign Out')),
                  leading: Icon(
                    Icons.logout,
                    color: Colors.black45,
                  ),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
