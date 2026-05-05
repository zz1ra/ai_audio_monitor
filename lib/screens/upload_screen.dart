import 'package:flutter/material.dart';
import 'package:file_picker/file_picker.dart';
import '../constants/colors.dart';
import 'processing_screen.dart';

class UploadScreen extends StatefulWidget {
  const UploadScreen({super.key});

  @override
  State<UploadScreen> createState() => _UploadScreenState();
}

class _UploadScreenState extends State<UploadScreen> {
  String? _selectedFileName;
  String? _selectedFilePath;
  double? _selectedFileSize;

  // ── NEW ──────────────────────────────────────────────
  final TextEditingController _urlController = TextEditingController();
  String _detectedPlatform = 'Unknown';
  String _pastedUrl = '';

  // Auto-detect platform from URL
  void _onUrlChanged(String value) {
    final lower = value.toLowerCase();
    String platform = 'Unknown';

    if (lower.contains('facebook.com') || lower.contains('fb.watch')) {
      platform = 'Facebook';
    } else if (lower.contains('instagram.com')) {
      platform = 'Instagram';
    } else if (lower.contains('tiktok.com')) {
      platform = 'TikTok';
    } else if (lower.contains('youtube.com') || lower.contains('youtu.be')) {
      platform = 'YouTube';
    } else if (lower.contains('twitter.com') || lower.contains('x.com')) {
      platform = 'X (Twitter)';
    } else if (lower.contains('wa.me') || lower.contains('whatsapp.com')) {
      platform = 'WhatsApp';
    } else if (value.trim().isNotEmpty) {
      platform = 'Other';
    } else {
      platform = 'Unknown';
    }

    setState(() {
      _pastedUrl = value.trim();
      _detectedPlatform = platform;
    });
  }

  // Platform icon
  IconData _platformIcon(String platform) {
    switch (platform) {
      case 'Facebook':   return Icons.facebook;
      case 'Instagram':  return Icons.camera_alt;
      case 'TikTok':     return Icons.music_note;
      case 'YouTube':    return Icons.play_circle_fill;
      case 'X (Twitter)':return Icons.tag;
      case 'WhatsApp':   return Icons.chat;
      default:           return Icons.link;
    }
  }

  // Platform badge color
  Color _platformColor(String platform) {
    switch (platform) {
      case 'Facebook':    return const Color(0xFF1877F2);
      case 'Instagram':   return const Color(0xFFE1306C);
      case 'TikTok':      return const Color(0xFF010101);
      case 'YouTube':     return const Color(0xFFFF0000);
      case 'X (Twitter)': return const Color(0xFF1DA1F2);
      case 'WhatsApp':    return const Color(0xFF25D366);
      default:            return AppColors.darkGray;
    }
  }
  // ── END NEW ──────────────────────────────────────────

  Future<void> _pickFile() async {
    FilePickerResult? result = await FilePicker.platform.pickFiles(
      type: FileType.audio,
    );

    if (result != null) {
      setState(() {
        _selectedFileName = result.files.single.name;
        _selectedFilePath = result.files.single.path;
        _selectedFileSize = result.files.single.size / (1024 * 1024);
      });
    }
  }

  void _handleAnalyze() {
    if (_selectedFileName != null && _selectedFilePath != null) {
      Navigator.push(
        context,
        MaterialPageRoute(
          builder: (context) => ProcessingScreen(
            fileName: _selectedFileName!,
            filePath: _selectedFilePath!,
            platform: _detectedPlatform,   // ← NEW
            sourceUrl: _pastedUrl,          // ← NEW
          ),
        ),
      );
    }
  }

  void _handleClear() {
    setState(() {
      _selectedFileName = null;
      _selectedFilePath = null;
      _selectedFileSize = null;
      _urlController.clear();              // ← NEW
      _detectedPlatform = 'Unknown';       // ← NEW
      _pastedUrl = '';                     // ← NEW
    });
  }

  @override
  void dispose() {
    _urlController.dispose();              // ← NEW
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.lightGray,
      appBar: AppBar(
        backgroundColor: AppColors.cyberBlue,
        elevation: 4,
        leading: IconButton(
          icon: const Icon(Icons.arrow_back, color: Colors.white),
          onPressed: () => Navigator.pop(context),
        ),
        title: const Text(
          'Upload & Monitor',
          style: TextStyle(
            fontSize: 16,
            fontWeight: FontWeight.bold,
            color: Colors.white,
          ),
        ),
        centerTitle: true,
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            const Text(
              'Audio Detection Analysis',
              style: TextStyle(
                fontSize: 20,
                fontWeight: FontWeight.bold,
                color: AppColors.darkNavyBlue,
              ),
            ),
            const SizedBox(height: 8),
            const Text(
              'Upload audio to detect misleading advertisement content',
              style: TextStyle(fontSize: 14, color: AppColors.darkGray),
            ),
            const SizedBox(height: 20),

            // ── NEW: Source URL Card ──────────────────────────────
            Container(
              padding: const EdgeInsets.all(20),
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
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  // Card header
                  Row(
                    children: [
                      Container(
                        width: 36,
                        height: 36,
                        decoration: BoxDecoration(
                          color: AppColors.cyberBlue.withOpacity(0.1),
                          borderRadius: BorderRadius.circular(8),
                        ),
                        child: const Icon(
                          Icons.link,
                          color: AppColors.cyberBlue,
                          size: 20,
                        ),
                      ),
                      const SizedBox(width: 12),
                      const Expanded(
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Text(
                              'Social Media Source',
                              style: TextStyle(
                                fontSize: 15,
                                fontWeight: FontWeight.bold,
                                color: AppColors.darkGray,
                              ),
                            ),
                            Text(
                              'Optional — paste the original post URL',
                              style: TextStyle(
                                fontSize: 12,
                                color: Colors.grey,
                              ),
                            ),
                          ],
                        ),
                      ),
                    ],
                  ),
                  const SizedBox(height: 16),

                  // URL text field
                  TextField(
                    controller: _urlController,
                    onChanged: _onUrlChanged,
                    keyboardType: TextInputType.url,
                    decoration: InputDecoration(
                      hintText:
                      'e.g. https://www.tiktok.com/@user/video/...',
                      hintStyle: const TextStyle(
                        fontSize: 13,
                        color: Colors.grey,
                      ),
                      prefixIcon: const Icon(
                        Icons.insert_link,
                        color: AppColors.cyberBlue,
                      ),
                      suffixIcon: _urlController.text.isNotEmpty
                          ? IconButton(
                        icon: const Icon(Icons.clear, size: 18),
                        color: Colors.grey,
                        onPressed: () {
                          _urlController.clear();
                          _onUrlChanged('');
                        },
                      )
                          : null,
                      filled: true,
                      fillColor: AppColors.lightGray,
                      border: OutlineInputBorder(
                        borderRadius: BorderRadius.circular(10),
                        borderSide: BorderSide(color: Colors.grey.shade300),
                      ),
                      enabledBorder: OutlineInputBorder(
                        borderRadius: BorderRadius.circular(10),
                        borderSide: BorderSide(color: Colors.grey.shade300),
                      ),
                      focusedBorder: OutlineInputBorder(
                        borderRadius: BorderRadius.circular(10),
                        borderSide: const BorderSide(
                          color: AppColors.tealBlue,
                          width: 2,
                        ),
                      ),
                      contentPadding: const EdgeInsets.symmetric(
                        horizontal: 12,
                        vertical: 14,
                      ),
                    ),
                  ),
                  const SizedBox(height: 12),

                  // Platform detection badge
                  Row(
                    children: [
                      const Text(
                        'Detected platform: ',
                        style: TextStyle(fontSize: 13, color: Colors.grey),
                      ),
                      Container(
                        padding: const EdgeInsets.symmetric(
                          horizontal: 10,
                          vertical: 4,
                        ),
                        decoration: BoxDecoration(
                          color: _detectedPlatform == 'Unknown'
                              ? Colors.grey.shade200
                              : _platformColor(_detectedPlatform)
                              .withOpacity(0.12),
                          borderRadius: BorderRadius.circular(20),
                          border: Border.all(
                            color: _detectedPlatform == 'Unknown'
                                ? Colors.grey.shade300
                                : _platformColor(_detectedPlatform)
                                .withOpacity(0.4),
                          ),
                        ),
                        child: Row(
                          mainAxisSize: MainAxisSize.min,
                          children: [
                            Icon(
                              _platformIcon(_detectedPlatform),
                              size: 14,
                              color: _detectedPlatform == 'Unknown'
                                  ? Colors.grey
                                  : _platformColor(_detectedPlatform),
                            ),
                            const SizedBox(width: 6),
                            Text(
                              _detectedPlatform,
                              style: TextStyle(
                                fontSize: 12,
                                fontWeight: FontWeight.w600,
                                color: _detectedPlatform == 'Unknown'
                                    ? Colors.grey
                                    : _platformColor(_detectedPlatform),
                              ),
                            ),
                          ],
                        ),
                      ),
                    ],
                  ),

                  // Helper note
                  if (_detectedPlatform != 'Unknown') ...[
                    const SizedBox(height: 10),
                    Container(
                      padding: const EdgeInsets.all(10),
                      decoration: BoxDecoration(
                        color: AppColors.tealBlue.withOpacity(0.07),
                        borderRadius: BorderRadius.circular(8),
                        border: Border.all(
                          color: AppColors.tealBlue.withOpacity(0.2),
                        ),
                      ),
                      child: Row(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          const Icon(
                            Icons.info_outline,
                            size: 16,
                            color: AppColors.tealBlue,
                          ),
                          const SizedBox(width: 8),
                          Expanded(
                            child: Text(
                              'Download the audio from $_detectedPlatform manually, then upload the file below for analysis.',
                              style: const TextStyle(
                                fontSize: 12,
                                color: AppColors.darkGray,
                                height: 1.4,
                              ),
                            ),
                          ),
                        ],
                      ),
                    ),
                  ],
                ],
              ),
            ),
            // ── END NEW ──────────────────────────────────────────

            const SizedBox(height: 16),

            // Upload Section (unchanged UI, same as before)
            Container(
              padding: const EdgeInsets.all(20),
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
                children: [
                  Container(
                    padding: const EdgeInsets.all(24),
                    decoration: BoxDecoration(
                      border: Border.all(
                        color: Colors.grey.shade300,
                        width: 2,
                        style: BorderStyle.solid,
                      ),
                      borderRadius: BorderRadius.circular(15),
                    ),
                    child: _selectedFileName == null
                        ? Column(
                      children: [
                        const Icon(Icons.audio_file,
                            size: 48, color: Colors.grey),
                        const SizedBox(height: 12),
                        const Text(
                          'Tap to select audio file',
                          style: TextStyle(
                            fontSize: 14,
                            color: AppColors.darkGray,
                          ),
                        ),
                        const SizedBox(height: 6),
                        const Text(
                          'MP3, WAV, M4A supported',
                          style: TextStyle(
                              fontSize: 12, color: Colors.grey),
                        ),
                        const SizedBox(height: 16),
                        ElevatedButton.icon(
                          onPressed: _pickFile,
                          icon: const Icon(Icons.upload_file, size: 18),
                          label: const Text('Select Audio File'),
                          style: ElevatedButton.styleFrom(
                            backgroundColor: AppColors.cyberBlue,
                            foregroundColor: Colors.white,
                            padding: const EdgeInsets.symmetric(
                                horizontal: 20, vertical: 12),
                            shape: RoundedRectangleBorder(
                              borderRadius: BorderRadius.circular(10),
                            ),
                          ),
                        ),
                      ],
                    )
                        : Column(
                      children: [
                        const Icon(Icons.check_circle,
                            size: 48, color: AppColors.safeGreen),
                        const SizedBox(height: 12),
                        Text(
                          _selectedFileName!,
                          style: const TextStyle(
                            fontSize: 14,
                            fontWeight: FontWeight.w500,
                            color: AppColors.darkGray,
                          ),
                          textAlign: TextAlign.center,
                        ),
                        const SizedBox(height: 6),
                        Text(
                          '${_selectedFileSize!.toStringAsFixed(2)} MB',
                          style: const TextStyle(
                              fontSize: 12, color: Colors.grey),
                        ),
                        const SizedBox(height: 16),
                        Row(
                          mainAxisAlignment: MainAxisAlignment.center,
                          children: [
                            ElevatedButton(
                              onPressed: _handleAnalyze,
                              style: ElevatedButton.styleFrom(
                                backgroundColor: AppColors.cyberBlue,
                                foregroundColor: Colors.white,
                                padding: const EdgeInsets.symmetric(
                                    horizontal: 20, vertical: 12),
                                shape: RoundedRectangleBorder(
                                  borderRadius: BorderRadius.circular(10),
                                ),
                              ),
                              child: const Text('Analyze Audio'),
                            ),
                            const SizedBox(width: 12),
                            OutlinedButton(
                              onPressed: _handleClear,
                              style: OutlinedButton.styleFrom(
                                foregroundColor: AppColors.darkGray,
                                side: BorderSide(
                                    color: Colors.grey.shade300),
                                padding: const EdgeInsets.symmetric(
                                    horizontal: 20, vertical: 12),
                                shape: RoundedRectangleBorder(
                                  borderRadius: BorderRadius.circular(10),
                                ),
                              ),
                              child: const Text('Clear'),
                            ),
                          ],
                        ),
                      ],
                    ),
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }
}