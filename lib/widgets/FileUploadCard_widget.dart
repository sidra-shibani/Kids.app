import 'dart:io';

import 'package:file_picker/file_picker.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:kids_app/cubit/projectSubmit_cubit.dart';
import 'package:kids_app/cubit/exam_state.dart';

class FileUploadCard extends StatefulWidget {
  final String questionId;

  const FileUploadCard({Key? key, required this.questionId}) : super(key: key);

  @override
  State<FileUploadCard> createState() => _FileUploadCardState();
}

class _FileUploadCardState extends State<FileUploadCard> {
  File? _selectedFile;

  Future<void> _pickFile() async {
    FilePickerResult? result = await FilePicker.platform.pickFiles();

    if (result != null && result.files.single.path != null) {
      setState(() {
        _selectedFile = File(result.files.single.path!);
      });
    }
  }

  void _submitFile() {
    if (_selectedFile == null) {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(content: Text('Please select a file first')),
      );
      return;
    }

    context.read<ProjectSubmitCubit>().submitProject(
      widget.questionId,
      _selectedFile!.path,
    );
  }

  @override
  Widget build(BuildContext context) {
    return BlocConsumer<ProjectSubmitCubit, ExamState>(
      listener: (context, state) {
        if (state is ExamLoaded) {
          ScaffoldMessenger.of(
            context,
          ).showSnackBar(SnackBar(content: Text('Success: ${state.exam}')));
        } else if (state is ExamError) {
          ScaffoldMessenger.of(
            context,
          ).showSnackBar(SnackBar(content: Text('Error: ${state.message}')));
        }
      },
      builder: (context, state) {
        return Card(
          margin: const EdgeInsets.all(16),
          child: Padding(
            padding: const EdgeInsets.all(16.0),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                const Text(
                  'Upload your project file',
                  style: TextStyle(fontSize: 16, fontWeight: FontWeight.bold),
                ),
                const SizedBox(height: 8),
                ElevatedButton(
                  onPressed: _pickFile,
                  child: const Text('Choose File'),
                ),
                const SizedBox(height: 8),
                Text(
                  _selectedFile?.path.split('/').last ?? 'No file selected',
                  style: const TextStyle(color: Colors.grey),
                ),
                const SizedBox(height: 16),
                state is ExamLoading
                    ? const Center(child: CircularProgressIndicator())
                    : ElevatedButton(
                        onPressed: _submitFile,
                        child: const Text('Submit Project'),
                      ),
              ],
            ),
          ),
        );
      },
    );
  }
}
