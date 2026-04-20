import 'dart:convert';
import 'package:academy_instructor/models/common_functions.dart';
import 'package:academy_instructor/models/courses.dart';
import 'package:academy_instructor/providers/auth.dart';
import 'package:academy_instructor/providers/fetch_data.dart';
import 'package:academy_instructor/widgets/courses_list_item.dart';
import 'package:academy_instructor/widgets/custom_app_bar.dart';
import 'package:academy_instructor/widgets/nav_drawer.dart';
import 'package:flutter/material.dart';
import 'package:html_unescape/html_unescape.dart';
import 'package:provider/provider.dart';
import 'package:http/http.dart' as http;
import '../constants.dart';

class CourseManagerScreen extends StatefulWidget {
  static const routeName = '/home';
  const CourseManagerScreen({Key? key}) : super(key: key);

  @override
  // ignore: library_private_types_in_public_api
  _CourseManagerScreenState createState() => _CourseManagerScreenState();
}

class _CourseManagerScreenState extends State<CourseManagerScreen> {
  var _isInit = true;
  var _isLoading = false;
  List<Courses> myCourses = [];
  dynamic liveClassStatus = false;
  dynamic user;

  @override
  void didChangeDependencies() async {
    if (_isInit) {
      setState(() {
        _isLoading = true;
      });

      Provider.of<FetchData>(context).fetchCourses().then((_) {
        setState(() {
          myCourses = Provider.of<FetchData>(context, listen: false).myCourses;
          _isLoading = false;
        });
      });
      Provider.of<Auth>(context).getUserInfo().then((_) {
        setState(() {
          user = Provider.of<Auth>(context, listen: false).user;
        });
      });
    }
    _isInit = false;
    super.didChangeDependencies();
  }

  Future<void> addonStatus() async {
    var url =
        '$BASE_URL/api_instructor/addon_status?unique_identifier=live-class';
    final response = await http.get(Uri.parse(url));
    setState(() {
      liveClassStatus = json.decode(response.body)['status'];
      _isLoading = false;
    });
  }

  @override
  void initState() {
    super.initState();
    addonStatus();
  }

  Future<void> refreshList() async {
    try {
      setState(() {
        _isLoading = true;
      });

      Provider.of<FetchData>(context, listen: false).fetchCourses().then((_) {
        setState(() {
          myCourses = Provider.of<FetchData>(context, listen: false).myCourses;
          _isLoading = false;
        });
      });

      Provider.of<Auth>(context, listen: false).getUserInfo().then((_) {
        setState(() {
          user = Provider.of<Auth>(context, listen: false).user;
        });
      });
    } catch (error) {
      const errorMsg = 'Could not refresh!';
      CommonFunctions.showErrorDialog(errorMsg, context);
    }

    return;
  }

  @override
  void dispose() {
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: CustomAppBar(),
      backgroundColor: kBackgroundColor,
      drawer: const NavDrawer(),
      body: RefreshIndicator(
        onRefresh: refreshList,
        child: _isLoading
            ? const Center(
                child: CircularProgressIndicator(),
              )
            : SingleChildScrollView(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Padding(
                      padding: const EdgeInsets.symmetric(
                        horizontal: 15,
                        vertical: 8,
                      ),
                      child: Text(
                        "Total ${myCourses.length} Courses",
                        style: const TextStyle(
                            fontWeight: FontWeight.bold, fontSize: 20),
                      ),
                    ),
                    Padding(
                      padding: const EdgeInsets.symmetric(horizontal: 8),
                      child: ListView.builder(
                        shrinkWrap: true,
                        physics: const NeverScrollableScrollPhysics(),
                        itemCount: myCourses.length,
                        itemBuilder: (ctx, index) {
                          var unescape = HtmlUnescape();
                          var title = unescape
                              .convert(myCourses[index].title.toString());
                          return CoursesListItem(
                              id: myCourses[index].id.toString(),
                              title: title,
                              status: myCourses[index].status.toString(),
                              addonStatus: liveClassStatus);
                        },
                      ),
                    ),
                  ],
                ),
              ),
      ),
    );
  }
}
