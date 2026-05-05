import 'package:flutter/material.dart';
import 'package:intl/intl.dart';
import '../constants/colors.dart';
import '../models/analysis_data.dart';
import 'upload_screen.dart';

class ResultScreen extends StatelessWidget {
  final AnalysisData data;

  const ResultScreen({super.key, required this.data});

  @override
  Widget build(BuildContext context) {
    final formattedDate = DateFormat('d MMM y, HH:mm').format(
      DateTime.parse(data.timestamp),
    );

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
          'Analysis Result',
          style: TextStyle(
            fontSize: 16,
            fontWeight: FontWeight.bold,
            color: Colors.white,
          ),
        ),
        centerTitle: true,
        actions: [
          IconButton(
            icon: const Icon(Icons.share, color: Colors.white),
            onPressed: () {},
          ),
        ],
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(16),
        child: Column(
          children: [
            // Detection Status Card
            Container(
              padding: const EdgeInsets.all(24),
              decoration: BoxDecoration(
                color: data.isMisleading
                    ? AppColors.warningOrange.withOpacity(0.1)
                    : AppColors.safeGreen.withOpacity(0.1),
                borderRadius: BorderRadius.circular(20),
                border: Border.all(
                  color: data.isMisleading
                      ? AppColors.warningOrange
                      : AppColors.safeGreen,
                  width: 2,
                ),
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
                  Row(
                    children: [
                      Container(
                        width: 64,
                        height: 64,
                        decoration: BoxDecoration(
                          color: data.isMisleading
                              ? AppColors.warningOrange
                              : AppColors.safeGreen,
                          shape: BoxShape.circle,
                        ),
                        child: Center(
                          child: Text(
                            data.isMisleading ? '⚠️' : '✅',
                            style: const TextStyle(fontSize: 32),
                          ),
                        ),
                      ),
                      const SizedBox(width: 16),
                      Expanded(
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Text(
                              data.isMisleading
                                  ? 'Potentially Misleading'
                                  : 'Trusted Advertisement',
                              style: TextStyle(
                                fontSize: 18,
                                fontWeight: FontWeight.bold,
                                color: data.isMisleading
                                    ? AppColors.warningOrange
                                    : AppColors.safeGreen,
                              ),
                            ),
                            const SizedBox(height: 4),
                            Text(
                              data.isMisleading
                                  ? 'This audio may contain misleading claims'
                                  : 'This audio appears to be legitimate',
                              style: const TextStyle(
                                fontSize: 14,
                                color: AppColors.darkGray,
                              ),
                            ),
                          ],
                        ),
                      ),
                    ],
                  ),
                  const SizedBox(height: 16),

                  // File Info
                  Container(
                    padding: const EdgeInsets.all(12),
                    decoration: BoxDecoration(
                      color: Colors.white.withOpacity(0.7),
                      borderRadius: BorderRadius.circular(10),
                    ),
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        _buildInfoRow('File Name', data.fileName),
                        _buildInfoRow(
                          'Confidence Score',
                          '${data.confidence.toStringAsFixed(1)}%',
                        ),
                        _buildInfoRow('Platform Source', data.platform),
                        _buildInfoRow('Timestamp', formattedDate),

                        // ── NEW: Source URL row ────────────────────
                        if (data.sourceUrl.isNotEmpty) ...[
                          const Padding(
                            padding: EdgeInsets.symmetric(vertical: 4),
                            child: Divider(height: 1, color: Colors.black12),
                          ),
                          const Text(
                            'Source URL',
                            style: TextStyle(
                              fontSize: 12,
                              fontWeight: FontWeight.w500,
                              color: AppColors.darkGray,
                            ),
                          ),
                          const SizedBox(height: 4),
                          Row(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              const Icon(
                                Icons.link,
                                size: 14,
                                color: AppColors.cyberBlue,
                              ),
                              const SizedBox(width: 6),
                              Expanded(
                                child: Text(
                                  data.sourceUrl,
                                  style: const TextStyle(
                                    fontSize: 11,
                                    color: AppColors.cyberBlue,
                                    decoration: TextDecoration.underline,
                                    height: 1.4,
                                  ),
                                  maxLines: 2,
                                  overflow: TextOverflow.ellipsis,
                                ),
                              ),
                            ],
                          ),
                        ],
                        // ── END NEW ───────────────────────────────
                      ],
                    ),
                  ),
                ],
              ),
            ),
            const SizedBox(height: 16),

            // Detailed Analysis Card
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
                  const Text(
                    'Detailed Analysis',
                    style: TextStyle(
                      fontSize: 16,
                      fontWeight: FontWeight.bold,
                      color: AppColors.darkGray,
                    ),
                  ),
                  const SizedBox(height: 16),
                  _buildAnalysisBar(
                    'Spectral Analysis',
                    data.analysis['spectralAnalysis']!,
                  ),
                  _buildAnalysisBar(
                    'Temporal Consistency',
                    data.analysis['temporalConsistency']!,
                  ),
                  _buildAnalysisBar(
                    'Artifact Detection',
                    data.analysis['artifactDetection']!,
                  ),
                  _buildAnalysisBar(
                    'Voice Pattern Analysis',
                    data.analysis['voicePattern']!,
                  ),
                ],
              ),
            ),
            const SizedBox(height: 16),

            // Recommendation Card
            Container(
              padding: const EdgeInsets.all(16),
              decoration: BoxDecoration(
                color: data.isMisleading
                    ? AppColors.warningOrange.withOpacity(0.1)
                    : AppColors.safeGreen.withOpacity(0.1),
                borderRadius: BorderRadius.circular(20),
                border: Border.all(
                  color: data.isMisleading
                      ? AppColors.warningOrange
                      : AppColors.safeGreen,
                  width: 2,
                ),
              ),
              child: Row(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Icon(
                    data.isMisleading
                        ? Icons.warning_amber
                        : Icons.check_circle,
                    color: data.isMisleading
                        ? AppColors.warningOrange
                        : AppColors.safeGreen,
                    size: 20,
                  ),
                  const SizedBox(width: 12),
                  Expanded(
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(
                          'Recommendation',
                          style: TextStyle(
                            fontSize: 14,
                            fontWeight: FontWeight.bold,
                            color: data.isMisleading
                                ? AppColors.warningOrange
                                : AppColors.safeGreen,
                          ),
                        ),
                        const SizedBox(height: 4),
                        Text(
                          data.isMisleading
                              ? 'This audio shows signs of potentially misleading content. We recommend further verification before sharing or acting on the claims made. Report to MCMC if you believe this violates Malaysian advertising laws.'
                              : 'This audio appears to contain legitimate advertising content. However, always verify claims independently and exercise caution with financial or health-related advertisements.',
                          style: const TextStyle(
                            fontSize: 12,
                            color: AppColors.darkGray,
                            height: 1.5,
                          ),
                        ),
                      ],
                    ),
                  ),
                ],
              ),
            ),
            const SizedBox(height: 16),

            // Action Buttons
            Row(
              children: [
                Expanded(
                  child: ElevatedButton(
                    onPressed: () {
                      Navigator.pushAndRemoveUntil(
                        context,
                        MaterialPageRoute(
                          builder: (context) => const UploadScreen(),
                        ),
                            (route) => route.isFirst,
                      );
                    },
                    style: ElevatedButton.styleFrom(
                      backgroundColor: AppColors.cyberBlue,
                      padding: const EdgeInsets.symmetric(vertical: 16),
                      shape: RoundedRectangleBorder(
                        borderRadius: BorderRadius.circular(10),
                      ),
                    ),
                    child: const Text(
                      'Analyze Another',
                      style: TextStyle(
                        fontSize: 16,
                        fontWeight: FontWeight.w600,
                        color: Colors.white,
                      ),
                    ),
                  ),
                ),
                const SizedBox(width: 12),
                OutlinedButton(
                  onPressed: () {},
                  style: OutlinedButton.styleFrom(
                    padding: const EdgeInsets.symmetric(
                      horizontal: 24,
                      vertical: 16,
                    ),
                    side: BorderSide(color: Colors.grey.shade300),
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(10),
                    ),
                  ),
                  child: const Text(
                    'Save',
                    style: TextStyle(
                      fontSize: 16,
                      fontWeight: FontWeight.w600,
                      color: AppColors.darkGray,
                    ),
                  ),
                ),
              ],
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildInfoRow(String label, String value) {
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 4),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          Text(
            label,
            style: const TextStyle(
              fontSize: 12,
              fontWeight: FontWeight.w500,
              color: AppColors.darkGray,
            ),
          ),
          Flexible(
            child: Text(
              value,
              style: const TextStyle(
                fontSize: 12,
                fontWeight: FontWeight.w600,
                color: AppColors.darkGray,
              ),
              textAlign: TextAlign.right,
              overflow: TextOverflow.ellipsis,
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildAnalysisBar(String label, double value) {
    return Container(
      margin: const EdgeInsets.only(bottom: 12),
      padding: const EdgeInsets.all(12),
      decoration: BoxDecoration(
        color: AppColors.lightGray,
        borderRadius: BorderRadius.circular(10),
        border: Border.all(color: Colors.grey.shade300),
      ),
      child: Column(
        children: [
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Text(
                label,
                style: const TextStyle(
                  fontSize: 12,
                  fontWeight: FontWeight.w500,
                  color: AppColors.darkGray,
                ),
              ),
              Text(
                '${value.toStringAsFixed(1)}%',
                style: const TextStyle(
                  fontSize: 12,
                  fontWeight: FontWeight.bold,
                  color: AppColors.darkGray,
                ),
              ),
            ],
          ),
          const SizedBox(height: 8),
          ClipRRect(
            borderRadius: BorderRadius.circular(5),
            child: LinearProgressIndicator(
              value: value / 100,
              minHeight: 8,
              backgroundColor: Colors.grey.shade300,
              valueColor: const AlwaysStoppedAnimation<Color>(
                AppColors.tealBlue,
              ),
            ),
          ),
        ],
      ),
    );
  }
}