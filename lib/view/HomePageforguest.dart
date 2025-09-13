import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:kids_app/cubit/courses_cubit.dart';

import 'package:kids_app/model/courses.dart';

import 'package:kids_app/widgets/allcoursesforguest.dart';
import 'package:kids_app/widgets/custom_drawer.dart';

import '../../const/colors.dart';

class HomePageForGuestScreen extends StatelessWidget {
  const HomePageForGuestScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: lightBlue,
      appBar: AppBar(backgroundColor: Colors.transparent, elevation: 0),

      body: Column(
        children: [
          SizedBox(
            height: MediaQuery.of(context).size.height * 0.3,
            width: MediaQuery.of(context).size.width,
            child: Padding(
              padding: EdgeInsets.symmetric(horizontal: 20),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Text(
                            "Hello",
                            style: TextStyle(fontSize: 20, fontFamily: 'circe'),
                          ),
                        ],
                      ),
                      Container(
                        width: 80,
                        height: 80,
                        decoration: BoxDecoration(
                          image: DecorationImage(
                            image: AssetImage("assets/images/cloud.png"),
                            fit: BoxFit.contain,
                          ),
                        ),
                      ),
                    ],
                  ),

                  Container(
                    height: 30,
                    decoration: BoxDecoration(
                      borderRadius: BorderRadius.all(Radius.circular(20)),
                      color: Colors.white,
                    ),
                    child: Row(
                      children: [
                        IconButton(
                          onPressed: () {},
                          icon: Icon(
                            Icons.search,
                            color: Colors.black,
                            size: 20,
                          ),
                        ),
                        Expanded(
                          child: TextField(
                            style: TextStyle(fontSize: 15, fontFamily: 'circe'),
                            decoration: InputDecoration(
                              border: InputBorder.none,
                              hintText: "Search for Courses ",
                            ),
                          ),
                        ),
                      ],
                    ),
                  ),
                  SizedBox(height: 30),
                ],
              ),
            ),
          ),

          Expanded(
            child: Container(
              padding: EdgeInsets.all(30),
              width: MediaQuery.of(context).size.width,
              color: Colors.white,
              child: Column(
                children: [
                  Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      Text(
                        "Browse our new courses",
                        style: TextStyle(
                          fontSize: 16,
                          fontWeight: FontWeight.w600,
                        ),
                      ),
                    ],
                  ),
                  Expanded(
                    child:
                        BlocBuilder<CoursesCubit, CoursesState<CourseResponse>>(
                          builder: (context, state) {
                            if (state is CourseLoading<CourseResponse>) {
                              return const Center(
                                child: CircularProgressIndicator(),
                              );
                            }

                            if (state is CoursesError<CourseResponse>) {
                              return Center(child: Text(state.message));
                            }

                            if (state is CoursesLoaded<CourseResponse>) {
                              final courses = state.courses.data;

                              if (courses.isEmpty) {
                                return const Center(
                                  child: Text("No courses available"),
                                );
                              }

                              return ListView.builder(
                                itemCount: courses.length,
                                itemBuilder: (context, index) {
                                  final course = courses[index];
                                  return allcoursesforguestWidget(
                                    context,
                                    course,
                                  );
                                },
                              );
                            }

                            return const SizedBox();
                          },
                        ),
                  ),
                ],
              ),
            ),
          ),
        ],
      ),
    );
  }
}
