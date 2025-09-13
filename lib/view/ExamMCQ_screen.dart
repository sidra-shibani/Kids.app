import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:kids_app/const/colors.dart';
import 'package:kids_app/controller/exam_server.dart';
import 'package:kids_app/cubit/answer_cubit.dart';
import 'package:kids_app/cubit/examResult_cubit.dart';
import 'package:kids_app/cubit/exam_cubit.dart';
import 'package:kids_app/cubit/exam_state.dart';
import 'package:kids_app/cubit/myCourses_cubit.dart';
import 'package:kids_app/model/answer_model.dart';
import 'package:kids_app/model/exam_model.dart';
import 'package:kids_app/model/exam_result_model.dart';
import 'package:kids_app/view/homepage_screen.dart';
import 'package:kids_app/widgets/FileUploadCard_widget.dart';
import 'package:kids_app/widgets/QuestionCard_widget.dart';

class ExamScreen extends StatefulWidget {
  final int courseId;

  const ExamScreen({super.key, required this.courseId});

  @override
  State<ExamScreen> createState() => _ExamScreenState();
}

class _ExamScreenState extends State<ExamScreen> {
  List<int> selectedOptions = [];

  @override
  Widget build(BuildContext context) {
    return MultiBlocProvider(
      providers: [
        BlocProvider(
          create: (_) =>
              ExamCubit(context.read<ExamServer>())..fetchExam(widget.courseId),
        ),
        BlocProvider(create: (_) => AnswerCubit(context.read<ExamServer>())),
        BlocProvider(
          create: (_) => ExamResultCubit(context.read<ExamServer>()),
        ),
      ],
      child: Scaffold(
        appBar: AppBar(title: const Text('Exam')),
        body: Padding(
          padding: const EdgeInsets.all(16.0),
          child: BlocBuilder<ExamCubit, ExamState<ExamResponse>>(
            builder: (context, examState) {
              if (examState is ExamLoading<ExamResponse>) {
                return const Center(child: CircularProgressIndicator());
              }

              if (examState is ExamError<ExamResponse>) {
                return Center(child: Text('Error: //${examState.message}'));
              }

              if (examState is ExamLoaded<ExamResponse>) {
                final exam = examState.exam.data.isNotEmpty
                    ? examState.exam.data.first
                    : null;

                if (exam == null) {
                  return const Center(child: Text('No exams available.'));
                }

                if (selectedOptions.length != exam.questions.length) {
                  selectedOptions = List.filled(exam.questions.length, -1);
                }

                return Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      exam.title,
                      style: const TextStyle(
                        fontSize: 22,
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                    const SizedBox(height: 16),
                    Text(
                      exam.description,
                      style: const TextStyle(fontSize: 16),
                    ),
                    const SizedBox(height: 16),
                    Expanded(
                      child: ListView.builder(
                        itemCount: exam.questions.length,
                        itemBuilder: (context, index) {
                          final question = exam.questions[index];
                          if (exam.examMode == "project") {
                            return FileUploadCard(
                              questionId: question.id.toString(),
                            );
                          } else {
                            return QuestionCard(
                              question: question,
                              selectedOption: selectedOptions[index],
                              onOptionSelected: (optionId) {
                                setState(() {
                                  selectedOptions[index] = optionId;
                                });
                              },
                            );
                          }
                        },
                      ),
                    ),
                    const SizedBox(height: 16),
                    BlocConsumer<AnswerCubit, ExamState>(
                      listener: (context, state) {
                        if (state is ExamLoaded) {
                          final result = state.exam;

                          ScaffoldMessenger.of(context).showSnackBar(
                            SnackBar(
                              content: Text('${result.message}'),
                              backgroundColor: Colors.green,
                              duration: const Duration(seconds: 5),
                            ),
                          );

                          Navigator.pushReplacement(
                            context,
                            MaterialPageRoute(builder: (_) => HomePageScreen()),
                          );
                        }
                      },
                      builder: (context, state) {
                        if (state is ExamLoading) {
                          return CircularProgressIndicator();
                        }
                        if (state is ExamInitial) {
                          return Center(
                            child: ElevatedButton(
                              onPressed: () async {
                                if (selectedOptions.contains(-1)) {
                                  ScaffoldMessenger.of(context).showSnackBar(
                                    const SnackBar(
                                      content: Text(
                                        'Please answer all questions!',
                                      ),
                                    ),
                                  );
                                  return;
                                }

                                final exam =
                                    (context.read<ExamCubit>().state
                                            as ExamLoaded)
                                        .exam
                                        .data
                                        .first;

                                final List<AnswerModelResponse> answers = [];

                                for (
                                  int i = 0;
                                  i < exam.questions.length;
                                  i++
                                ) {
                                  final question = exam.questions[i];
                                  final selectedOptionId = selectedOptions[i];

                                  answers.add(
                                    AnswerModelResponse(
                                      questionid: question.id.toString(),
                                      selectedid: selectedOptionId.toString(),
                                    ),
                                  );
                                }

                                await context.read<AnswerCubit>().submitAnswers(
                                  answers,
                                );
                                showDialog(
                                  context: context,
                                  barrierDismissible: false,
                                  builder: (_) => const Center(
                                    child: CircularProgressIndicator(),
                                  ),
                                );

                                await context
                                    .read<ExamResultCubit>()
                                    .fetchExamResult(exam.id);
                                Navigator.of(context).pop();
                                final resultState = context
                                    .read<ExamResultCubit>()
                                    .state;

                                if (resultState
                                    is ExamError<ExamResultResponse>) {
                                  ScaffoldMessenger.of(context).showSnackBar(
                                    SnackBar(
                                      content: Text(
                                        'Failed to get result: ${resultState.message}',
                                      ),
                                      backgroundColor: Colors.red,
                                    ),
                                  );
                                }
                              },

                              style: ElevatedButton.styleFrom(
                                backgroundColor: darkBlue,
                                padding: const EdgeInsets.symmetric(
                                  vertical: 15,
                                ),
                              ),
                              child: const Text('Submit'),
                            ),
                          );
                        }
                        return SizedBox.shrink();
                      },
                    ),
                  ],
                );
              }

              return const SizedBox.shrink();
            },
          ),
        ),
      ),
    );
  }
}
