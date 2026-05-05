import 'package:flutter/material.dart';
import '../constants/colors.dart';

class ErrorScreen extends StatelessWidget {
  final String errorType;

  const ErrorScreen({super.key, required this.errorType});

  @override
  Widget build(BuildContext context) {
    final config = _getErrorConfig();

    return Scaffold(
      backgroundColor: AppColors.lightGray,
      appBar: AppBar(
        backgroundColor: AppColors.cyberBlue,
        elevation: 4,
        leading: IconButton(
          icon: const Icon(Icons.menu, color: Colors.white),
          onPressed: () {},
        ),
        title: const Text(
          'Upload Error',
          style: TextStyle(
            fontSize: 16,
            fontWeight: FontWeight.bold,
            color: Colors.white,
          ),
        ),
        centerTitle: true,
      ),
      body: Center(
        child: Padding(
          padding: const EdgeInsets.all(24),
          child: Container(
            padding: const EdgeInsets.all(32),
            decoration: BoxDecoration(
              color: Colors.white,
              borderRadius: BorderRadius.circular(20),
              boxShadow: [
                BoxShadow(
                  color: Colors.black.withOpacity(0.1),
                  blurRadius: 20,
                  offset: const Offset(0, 10),
                ),
              ],
            ),
            child: Column(
              mainAxisSize: MainAxisSize.min,
              children: [
                Container(
                  width: 80,
                  height: 80,
                  decoration: BoxDecoration(
                    color: config['color'].withOpacity(0.1),
                    shape: BoxShape.circle,
                  ),
                  child: Icon(
                    config['icon'],
                    size: 40,
                    color: config['color'],
                  ),
                ),
                const SizedBox(height: 24),

                Text(
                  config['title'],
                  style: const TextStyle(
                    fontSize: 20,
                    fontWeight: FontWeight.bold,
                    color: AppColors.darkGray,
                  ),
                  textAlign: TextAlign.center,
                ),
                const SizedBox(height: 12),

                Text(
                  config['description'],
                  style: const TextStyle(
                    fontSize: 14,
                    color: Colors.grey,
                    height: 1.5,
                  ),
                  textAlign: TextAlign.center,
                ),
                const SizedBox(height: 24),

                // Suggestions
                Container(
                  padding: const EdgeInsets.all(16),
                  decoration: BoxDecoration(
                    color: AppColors.lightGray,
                    borderRadius: BorderRadius.circular(10),
                    border: Border.all(color: Colors.grey.shade300),
                  ),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      const Text(
                        'Suggestions:',
                        style: TextStyle(
                          fontSize: 14,
                          fontWeight: FontWeight.bold,
                          color: AppColors.darkGray,
                        ),
                      ),
                      const SizedBox(height: 12),
                      ...config['suggestions'].map<Widget>(
                            (suggestion) => Padding(
                          padding: const EdgeInsets.only(bottom: 6),
                          child: Text(
                            suggestion,
                            style: const TextStyle(
                              fontSize: 12,
                              color: AppColors.darkGray,
                              height: 1.5,
                            ),
                          ),
                        ),
                      ),
                    ],
                  ),
                ),
                const SizedBox(height: 24),

                // Try Again Button
                SizedBox(
                  width: double.infinity,
                  child: ElevatedButton(
                    onPressed: () => Navigator.pop(context),
                    style: ElevatedButton.styleFrom(
                      backgroundColor: AppColors.cyberBlue,
                      padding: const EdgeInsets.symmetric(vertical: 16),
                      shape: RoundedRectangleBorder(
                        borderRadius: BorderRadius.circular(10),
                      ),
                    ),
                    child: const Text(
                      'Try Again',
                      style: TextStyle(
                        fontSize: 16,
                        fontWeight: FontWeight.w600,
                        color: Colors.white,
                      ),
                    ),
                  ),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }

  Map<String, dynamic> _getErrorConfig() {
    if (errorType == 'no-speech') {
      return {
        'title': 'No Speech Detected',
        'description':
        "We couldn't detect any speech in the audio file. Please ensure the file contains clear voice or spoken content.",
        'icon': Icons.error_outline,
        'color': AppColors.warningOrange,
        'suggestions': [
          '• Ensure the audio contains clear speech or voice',
          '• Check if the audio volume is sufficient',
          '• Avoid uploading instrumental or music-only files',
          '• Try a different audio file',
        ],
      };
    } else {
      return {
        'title': 'Unsupported File Format',
        'description':
        'The file format you uploaded is not supported. Please upload an audio file in MP3, WAV, or M4A format.',
        'icon': Icons.cancel_outlined,
        'color': AppColors.highRiskRed,
        'suggestions': [
          '• Upload audio files in MP3, WAV, or M4A format',
          '• Convert your file to a supported format',
          '• Ensure the file is not corrupted',
          '• File size should be under 50MB',
        ],
      };
    }
  }
}
