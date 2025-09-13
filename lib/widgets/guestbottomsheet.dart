import 'package:flutter/material.dart';
import 'package:kids_app/const/colors.dart';
import 'package:kids_app/model/courses.dart';
import 'package:kids_app/view/login_screen.dart';

class GuestCourseDetailBottomSheet extends StatelessWidget {
  final Course course;

  const GuestCourseDetailBottomSheet({Key? key, required this.course})
    : super(key: key);

  @override
  Widget build(BuildContext context) {
    return DraggableScrollableSheet(
      expand: false,
      initialChildSize: 0.6,
      maxChildSize: 0.95,
      builder: (context, scrollController) {
        return Container(
          padding: EdgeInsets.all(20),
          decoration: BoxDecoration(
            color: Colors.white,
            borderRadius: BorderRadius.vertical(top: Radius.circular(25)),
          ),
          child: SingleChildScrollView(
            controller: scrollController,
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Center(
                  child: Container(
                    height: 5,
                    width: 40,
                    margin: EdgeInsets.only(bottom: 20),
                    decoration: BoxDecoration(
                      color: Colors.grey[300],
                      borderRadius: BorderRadius.circular(10),
                    ),
                  ),
                ),
                Text(
                  course.courseName,
                  style: TextStyle(fontSize: 24, fontWeight: FontWeight.bold),
                ),
                SizedBox(height: 8),
                Row(
                  children: [
                    Icon(Icons.star, color: Colors.amber, size: 20),
                    SizedBox(width: 5),
                    Text("${course.rating}", style: TextStyle(fontSize: 16)),
                  ],
                ),
                SizedBox(height: 12),
                Text(
                  "Description",
                  style: TextStyle(fontSize: 18, fontWeight: FontWeight.w600),
                ),
                Text(course.description),
                SizedBox(height: 12),
                Text("Status: ${course.status}"),
                Text("Start Date: ${course.startDate.toLocal()}"),
                Text("End Date: ${course.endDate.toLocal()}"),
                Text("Price: \$${course.price}"),
                SizedBox(height: 30),
                SizedBox(
                  width: double.infinity,
                  child: ElevatedButton(
                    onPressed: () {
                      showDialog(
                        context: context,
                        builder: (BuildContext context) {
                          return AlertDialog(
                            title: Text("Not Logged In"),
                            content: Text(
                              "You haven't logged in yet. Please log in to continue.",
                            ),
                            actions: [
                              TextButton(
                                onPressed: () {
                                  Navigator.of(context).pop();
                                },
                                child: Text("Cancel"),
                              ),
                              ElevatedButton(
                                onPressed: () {
                                  Navigator.of(context).pop();
                                  Navigator.push(
                                    context,
                                    MaterialPageRoute(
                                      builder: (_) => LoginScreen(),
                                    ),
                                  );
                                },
                                child: Text("Login Now"),
                              ),
                            ],
                          );
                        },
                      );
                    },
                    child: Text("Enroll"),
                  ),
                ),
              ],
            ),
          ),
        );
      },
    );
  }
}
