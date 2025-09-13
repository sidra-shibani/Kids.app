import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:kids_app/const/colors.dart';
import 'package:kids_app/const/strings.dart';
import 'package:kids_app/controller/courser_web_servers.dart';
import 'package:kids_app/controller/exam_server.dart';
import 'package:kids_app/cubit/courses_cubit.dart';
import 'package:kids_app/cubit/exam_cubit.dart';
import 'package:kids_app/cubit/exam_state.dart';
import 'package:kids_app/cubit/videos_cubit.dart';
import 'package:kids_app/model/exam_model.dart';
import 'package:kids_app/model/videos_model.dart';
import 'package:kids_app/view/ExamMCQ_screen.dart';
import 'package:kids_app/view/VideoPlayerScreen.dart';

class CourseVideosScreen extends StatefulWidget {
  final int courseId;
  final String courseName;
  final String courseEndDate;

  const CourseVideosScreen({
    super.key,
    required this.courseId,
    required this.courseName,
    required this.courseEndDate,
  });

  @override
  State<CourseVideosScreen> createState() => _CourseVideosScreenState();
}

class _CourseVideosScreenState extends State<CourseVideosScreen> {
  final Map<int, int> watchedSecondsMap = {};

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: lightBlue,
      body: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Padding(
            padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 12),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  widget.courseName,
                  style: TextStyle(
                    fontSize: 28,
                    fontWeight: FontWeight.bold,
                    color: darkBlue,
                  ),
                ),
                const SizedBox(height: 4),
                Text(
                  "Ends on: ${widget.courseEndDate}",
                  style: TextStyle(
                    fontSize: 16,
                    fontWeight: FontWeight.w500,
                    color: darkBlue.withOpacity(0.7),
                  ),
                ),
              ],
            ),
          ),
          Expanded(
            child: BlocProvider(
              create: (_) =>
                  VideoCubit(context.read<CoursesService>())
                    ..fetchVideos(widget.courseId),
              child: BlocBuilder<VideoCubit, CoursesState<VideoResponse>>(
                builder: (context, state) {
                  if (state is CourseLoading<VideoResponse>) {
                    return const Center(child: CircularProgressIndicator());
                  }

                  if (state is CoursesError<VideoResponse>) {
                    return Center(child: Text('Error: ${state.message}'));
                  }

                  if (state is CoursesLoaded<VideoResponse>) {
                    final videos = state.courses.data;

                    if (videos.isEmpty) {
                      return Center(child: Text("No videos found."));
                    }

                    // Check if all videos are fully watched
                    bool allWatched = videos.every((video) {
                      final totalSeconds = _parseDuration(video.duration);
                      final watchedSeconds = watchedSecondsMap[video.id] ?? 0;
                      return watchedSeconds >= totalSeconds;
                    });

                    return Column(
                      children: [
                        Expanded(
                          child: ListView.builder(
                            itemCount: videos.length,
                            itemBuilder: (context, index) {
                              final video = videos[index];
                              final watchedSeconds =
                                  watchedSecondsMap[video.id] ?? 0;
                              final totalSeconds = _parseDuration(
                                video.duration,
                              );
                              final percent = totalSeconds > 0
                                  ? watchedSeconds / totalSeconds
                                  : 0.0;

                              return ListTile(
                                leading: Image.network(
                                  Strings.baseUrlForimage + video.poster,
                                  width: 60,
                                  height: 60,
                                  fit: BoxFit.cover,
                                  errorBuilder: (context, error, stackTrace) {
                                    return const Icon(
                                      Icons.broken_image,
                                      size: 60,
                                    );
                                  },
                                  loadingBuilder: (context, child, progress) {
                                    if (progress == null) return child;
                                    return const SizedBox(
                                      width: 60,
                                      height: 60,
                                      child: Center(
                                        child: CircularProgressIndicator(
                                          strokeWidth: 2,
                                        ),
                                      ),
                                    );
                                  },
                                ),
                                title: Text(video.title),
                                subtitle: Column(
                                  crossAxisAlignment: CrossAxisAlignment.start,
                                  children: [
                                    Text("Duration: ${video.duration}"),
                                    const SizedBox(height: 6),
                                    Slider(
                                      value: percent.clamp(0.0, 1.0),
                                      onChanged: null, // Read-only for now
                                      min: 0,
                                      max: 1,
                                    ),
                                    Text(
                                      '${(percent * 100).toStringAsFixed(0)}% watched',
                                      style: const TextStyle(fontSize: 12),
                                    ),
                                  ],
                                ),
                                onTap: () async {
                                  await Navigator.push(
                                    context,
                                    MaterialPageRoute(
                                      builder: (_) => VideoPlayerScreen(
                                        videoUrl:
                                            'https://flutter.github.io/assets-for-api-docs/assets/videos/bee.mp4',
                                        videoTitle: video.title,
                                        onVideoCompleted: () {
                                          setState(() {
                                            watchedSecondsMap[video.id] =
                                                _parseDuration(video.duration);
                                          });
                                        },
                                      ),
                                    ),
                                  );
                                },
                              );
                            },
                          ),
                        ),
                        // if (allWatched)
                        ElevatedButton(
                          onPressed: () {
                            Navigator.push(
                              context,
                              MaterialPageRoute(
                                builder: (context) => ExamScreen(
                                  courseId: widget.courseId,
                                  // Ensure you have an `exam` object here
                                ),
                              ),
                            );
                          },
                          child: const Text('Ready to take Exam'),
                        ),
                      ],
                    );
                  }

                  return const SizedBox.shrink();
                },
              ),
            ),
          ),
        ],
      ),
    );
  }

  int _parseDuration(String durationStr) {
    try {
      final parts = durationStr.split(':').map(int.parse).toList();
      if (parts.length == 3) {
        return parts[0] * 3600 + parts[1] * 60 + parts[2];
      } else if (parts.length == 2) {
        return parts[0] * 60 + parts[1];
      } else {
        return int.parse(durationStr);
      }
    } catch (e) {
      return 0;
    }
  }
}
