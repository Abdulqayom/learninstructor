import 'package:academy_instructor/screens/course_manager.dart';
import 'package:flutter/material.dart';

class CustomAppBarTwo extends StatelessWidget implements PreferredSizeWidget {
  @override
  final Size preferredSize = const Size.fromHeight(70.0);
  final String title;

  CustomAppBarTwo({Key? key, required this.title}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        const SizedBox(height: 18),
        Container(
          color: Colors.white,
          child: Row(
            mainAxisAlignment: MainAxisAlignment.start,
            children: [
              IconButton(
                icon: const Icon(Icons.arrow_back),
                onPressed: () {
                  Navigator.of(context).pop();
                  Navigator.push(context, MaterialPageRoute(builder: (context) {
                    return const CourseManagerScreen();
                  }));
                },
              ),
              Expanded(
                flex: 1,
                child: SizedBox(
                  height: 75,
                  child: Padding(
                    padding: const EdgeInsets.all(8.0),
                      child: Center(
                        child: Align(
                          alignment: Alignment.centerLeft,
                          child: Text(
                          title,
                          style: const TextStyle(fontSize: 18),
                        ),
                      ),
                    ),
                  ),
                ),
              ),
            ],
          ),
        ),
      ],
    );
  }
}
