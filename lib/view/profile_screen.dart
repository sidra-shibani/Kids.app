import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:kids_app/const/colors.dart';
import 'package:kids_app/cubit/profile_cubit.dart';
import 'package:kids_app/cubit/username_cubit.dart';
import 'package:kids_app/model/profile_model.dart';

class ProfileDetailsScreen extends StatelessWidget {
  const ProfileDetailsScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: lightBlue,
      appBar: AppBar(
        title: const Text('Profile Details'),
        backgroundColor: darkBlue,
      ),
      body: BlocBuilder<ProfileCubit, UserState<ProfileResponse>>(
        builder: (context, state) {
          if (state is UserLoading<ProfileResponse>) {
            return const Center(child: CircularProgressIndicator());
          }

          if (state is UserError<ProfileResponse>) {
            return Center(child: Text(state.message));
          }

          if (state is UserLoaded<ProfileResponse>) {
            final profile = state.user.data;
            final details = profile.profileDetails;

            return SingleChildScrollView(
              padding: const EdgeInsets.all(20),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  if (details?.profilePhoto != null)
                    Center(
                      child: CircleAvatar(
                        radius: 40,
                        backgroundImage: NetworkImage(details!.profilePhoto!),
                      ),
                    ),
                  const SizedBox(height: 20),
                  _infoRow("Username", profile.username),
                  _infoRow("Email", profile.email),
                  _infoRow("Approved", profile.isApproved == 1 ? "Yes" : "No"),
                  _infoRow("Course Count", profile.courseCount.toString()),
                  const SizedBox(height: 20),
                  const Text(
                    "Profile Details",
                    style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
                  ),
                  _infoRow("First Name", details?.firstName ?? "not found"),
                  _infoRow("Last Name", details?.lastName ?? "not found"),
                  _infoRow(
                    "Date of birth",
                    details?.dateOfBirth ?? "not found",
                  ),
                  _infoRow("Phone", details?.phoneNumber ?? "not found"),
                  const SizedBox(height: 20),
                  const Text(
                    "Courses",
                    style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
                  ),
                  if (profile.courses.isEmpty)
                    const Text("No courses available.")
                  else
                    ListView.separated(
                      shrinkWrap: true,
                      physics: const NeverScrollableScrollPhysics(),
                      itemCount: profile.courses.length,
                      separatorBuilder: (_, __) => const Divider(),
                      itemBuilder: (context, index) {
                        final course = profile.courses[index];
                        return ListTile(
                          title: Text(course.courseName),
                          subtitle: Text(course.description),
                          trailing: Text('\$${course.price}'),
                        );
                      },
                    ),
                ],
              ),
            );
          }

          return const SizedBox();
        },
      ),
    );
  }

  Widget _infoRow(String label, String value) {
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 4),
      child: Row(
        children: [
          Text("$label: ", style: const TextStyle(fontWeight: FontWeight.bold)),
          Expanded(child: Text(value)),
        ],
      ),
    );
  }
}
