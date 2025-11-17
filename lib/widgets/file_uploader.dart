import 'package:flutter/material.dart';
import 'package:file_picker/file_picker.dart';

class FileUploader extends StatelessWidget {
  final Function(FilePickerResult) onFileUpload;
  final bool isProcessing;

  const FileUploader({
    super.key,
    required this.onFileUpload,
    required this.isProcessing,
  });

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        ElevatedButton(
          onPressed: isProcessing
              ? null
              : () async {
                  final result = await FilePicker.platform.pickFiles(
                    type: FileType.custom,
                    allowedExtensions: ['xlsx', 'xls', 'csv'],
                  );
                  if (result != null) {
                    onFileUpload(result);
                  }
                },
          style: ElevatedButton.styleFrom(
            backgroundColor: Colors.blue.shade600,
            foregroundColor: Colors.white,
            minimumSize: const Size(double.infinity, 50),
            disabledBackgroundColor: Colors.grey.shade400,
          ),
          child: Text(
            isProcessing ? 'Processing...' : 'Upload Excel File',
            style: const TextStyle(fontWeight: FontWeight.bold),
          ),
        ),
        const SizedBox(height: 8),
        Text(
          'Supported formats: .xlsx, .xls, .csv',
          style: TextStyle(
            fontSize: 12,
            color: Colors.grey.shade600,
          ),
        ),
      ],
    );
  }
}