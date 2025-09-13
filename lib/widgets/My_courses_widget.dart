import 'package:flutter/material.dart';
import 'package:kids_app/const/colors.dart';
import 'package:kids_app/const/strings.dart';
import 'package:kids_app/model/Mycourses_model.dart';
import 'package:kids_app/model/courses.dart';
import 'package:kids_app/view/CourseVideosScreen.dart';
import 'package:kids_app/widgets/CourseDetailBottomSheet.dart';

String getFullImageUrl(String poster) {
  if (poster.startsWith('http://') || poster.startsWith('https://')) {
    return poster;
  }
  return Strings.baseUrlForimage + poster;
}

Widget MycoursesWidget(BuildContext context, MyCourses course) {
  return InkWell(
    onTap: () {
      Navigator.push(
        context,
        MaterialPageRoute(
          builder: (_) => CourseVideosScreen(
            courseId: course.id,
            courseName:
                course.courseName, // or course.name if that is your field
            courseEndDate: course.endDate.toIso8601String(),
          ),
        ),
      );
    },
    child: Container(
      margin: EdgeInsets.only(top: 20),
      height: 160,
      decoration: BoxDecoration(
        borderRadius: BorderRadius.all(Radius.circular(30)),
        color: lightBlue.withOpacity(0.5),
      ),
      child: Row(
        children: [
          Container(
            child: Stack(
              children: [
                ClipRRect(
                  borderRadius: const BorderRadius.only(
                    topLeft: Radius.circular(30),
                  ),
                  child: Container(
                    height: 150,
                    width: 150,
                    decoration: BoxDecoration(
                      image: DecorationImage(
                        image: NetworkImage(
                          getFullImageUrl(course.poster), // Use helper here
                        ),
                        fit: BoxFit
                            .cover, // Use cover or contain based on your need
                      ),
                    ),
                  ),
                ),
                Container(
                  height: 130,
                  padding: EdgeInsets.only(left: 5, top: 5),
                  child: Stack(
                    children: [
                      SizedBox(
                        width: 60,
                        height: 60,
                        child: RotatedBox(
                          quarterTurns: 2,
                          child: Icon(Icons.star, color: darkBlue, size: 60),
                        ),
                      ),
                      SizedBox(
                        width: 60,
                        height: 60,
                        child: Center(
                          child: Text(
                            "${course.rating.toStringAsFixed(1)}",
                            style: TextStyle(
                              fontSize: 10,
                              fontWeight: FontWeight.w700,
                              color: Colors.white,
                            ),
                          ),
                        ),
                      ),
                    ],
                  ),
                ),
                Positioned(
                  left: 50,
                  child: Hero(
                    tag: course.poster,
                    child: Container(
                      width: 50,
                      height: 50,
                      decoration: BoxDecoration(
                        image: DecorationImage(
                          image: AssetImage('assets/images/draw.avif'),
                          fit: BoxFit.cover,
                        ),
                      ),
                    ),
                  ),
                ),
              ],
            ),
          ),
          Expanded(
            child: Container(
              padding: EdgeInsets.all(15),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  SizedBox(height: 5),
                  Text(
                    course.courseName,
                    style: TextStyle(fontSize: 19, fontWeight: FontWeight.w700),
                  ),
                  Text(
                    course.status,
                    style: TextStyle(
                      fontSize: 13,
                      fontWeight: FontWeight.w500,
                      color: darkBlue,
                    ),
                  ),

                  Expanded(
                    child: Column(
                      mainAxisAlignment: MainAxisAlignment.center,
                      children: [
                        Text(
                          "\$${course.price.toStringAsFixed(2)}",
                          style: TextStyle(
                            fontSize: 15,
                            fontWeight: FontWeight.w500,
                          ),
                        ),
                      ],
                    ),
                  ),
                ],
              ),
            ),
          ),
        ],
      ),
    ),
  );
}
