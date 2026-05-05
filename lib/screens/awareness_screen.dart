import 'package:flutter/material.dart';
import 'package:url_launcher/url_launcher.dart';
import '../constants/colors.dart';

class AwarenessScreen extends StatelessWidget {
  const AwarenessScreen({super.key});

  Future<void> _launchURL() async {
    final Uri url = Uri.parse('https://www.mcmc.gov.my');
    if (!await launchUrl(url)) {
      throw Exception('Could not launch $url');
    }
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
          'Info & Awareness',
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
          children: [
            // What is Misleading Advertising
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
                  Row(
                    children: [
                      Container(
                        width: 40,
                        height: 40,
                        decoration: BoxDecoration(
                          color: AppColors.highRiskRed.withOpacity(0.1),
                          borderRadius: BorderRadius.circular(10),
                        ),
                        child: const Icon(
                          Icons.error_outline,
                          color: AppColors.highRiskRed,
                          size: 24,
                        ),
                      ),
                      const SizedBox(width: 12),
                      const Expanded(
                        child: Text(
                          'What is Misleading Advertising?',
                          style: TextStyle(
                            fontSize: 16,
                            fontWeight: FontWeight.bold,
                            color: AppColors.darkGray,
                          ),
                        ),
                      ),
                    ],
                  ),
                  const SizedBox(height: 16),

                  const Text(
                    'Misleading advertising refers to any promotional content that contains false, deceptive, or exaggerated claims about products or services. This includes:',
                    style: TextStyle(
                      fontSize: 14,
                      color: AppColors.darkGray,
                      height: 1.5,
                    ),
                  ),
                  const SizedBox(height: 12),

                  _buildBulletPoint('False claims about product effectiveness or benefits'),
                  _buildBulletPoint('Exaggerated testimonials or fake reviews'),
                  _buildBulletPoint('Hidden fees or misleading pricing information'),
                  _buildBulletPoint('Unsubstantiated health or medical claims'),
                  _buildBulletPoint('Deceptive use of AI-generated voices to impersonate real people'),
                ],
              ),
            ),
            const SizedBox(height: 16),

            // Malaysian Laws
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
                  Row(
                    children: [
                      Container(
                        width: 40,
                        height: 40,
                        decoration: BoxDecoration(
                          color: AppColors.cyberBlue.withOpacity(0.1),
                          borderRadius: BorderRadius.circular(10),
                        ),
                        child: const Icon(
                          Icons.balance,
                          color: AppColors.cyberBlue,
                          size: 24,
                        ),
                      ),
                      const SizedBox(width: 12),
                      const Expanded(
                        child: Text(
                          'Related Malaysian Laws',
                          style: TextStyle(
                            fontSize: 16,
                            fontWeight: FontWeight.bold,
                            color: AppColors.darkGray,
                          ),
                        ),
                      ),
                    ],
                  ),
                  const SizedBox(height: 16),

                  // Consumer Protection Act 1999
                  const Row(
                    children: [
                      Icon(Icons.shield, size: 16, color: AppColors.tealBlue),
                      SizedBox(width: 8),
                      Text(
                        'Consumer Protection Act 1999',
                        style: TextStyle(
                          fontSize: 14,
                          fontWeight: FontWeight.bold,
                          color: AppColors.darkGray,
                        ),
                      ),
                    ],
                  ),
                  const SizedBox(height: 8),

                  const Text(
                    'Protects consumers from misleading and deceptive conduct in trade. Part III specifically addresses:',
                    style: TextStyle(
                      fontSize: 14,
                      color: AppColors.darkGray,
                      height: 1.5,
                    ),
                  ),
                  const SizedBox(height: 8),

                  Container(
                    padding: const EdgeInsets.all(12),
                    decoration: BoxDecoration(
                      color: AppColors.lightGray,
                      borderRadius: BorderRadius.circular(10),
                      border: Border.all(color: Colors.grey.shade300),
                    ),
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: const [
                        Text(
                          '• Prohibition of false or misleading representations',
                          style: TextStyle(fontSize: 12, color: AppColors.darkGray),
                        ),
                        SizedBox(height: 6),
                        Text(
                          '• Penalties for misleading conduct (up to RM250,000 or 3 years imprisonment)',
                          style: TextStyle(fontSize: 12, color: AppColors.darkGray),
                        ),
                        SizedBox(height: 6),
                        Text(
                          '• Consumer rights to seek redress',
                          style: TextStyle(fontSize: 12, color: AppColors.darkGray),
                        ),
                      ],
                    ),
                  ),
                  const SizedBox(height: 16),

                  // MCMC Guidelines
                  const Row(
                    children: [
                      Icon(Icons.shield, size: 16, color: AppColors.tealBlue),
                      SizedBox(width: 8),
                      Text(
                        'MCMC Guidelines',
                        style: TextStyle(
                          fontSize: 14,
                          fontWeight: FontWeight.bold,
                          color: AppColors.darkGray,
                        ),
                      ),
                    ],
                  ),
                  const SizedBox(height: 8),

                  const Text(
                    'Malaysian Communications and Multimedia Commission (MCMC) regulates online content:',
                    style: TextStyle(
                      fontSize: 14,
                      color: AppColors.darkGray,
                      height: 1.5,
                    ),
                  ),
                  const SizedBox(height: 8),

                  Container(
                    padding: const EdgeInsets.all(12),
                    decoration: BoxDecoration(
                      color: AppColors.lightGray,
                      borderRadius: BorderRadius.circular(10),
                      border: Border.all(color: Colors.grey.shade300),
                    ),
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: const [
                        Text(
                          '• Communications and Multimedia Act 1998',
                          style: TextStyle(fontSize: 12, color: AppColors.darkGray),
                        ),
                        SizedBox(height: 6),
                        Text(
                          '• Guidelines on misleading online advertisements',
                          style: TextStyle(fontSize: 12, color: AppColors.darkGray),
                        ),
                        SizedBox(height: 6),
                        Text(
                          '• Social media content regulations',
                          style: TextStyle(fontSize: 12, color: AppColors.darkGray),
                        ),
                        SizedBox(height: 6),
                        Text(
                          '• Reporting mechanisms for fraudulent content',
                          style: TextStyle(fontSize: 12, color: AppColors.darkGray),
                        ),
                      ],
                    ),
                  ),
                  const SizedBox(height: 16),

                  // Visit MCMC Button
                  SizedBox(
                    width: double.infinity,
                    child: ElevatedButton.icon(
                      onPressed: _launchURL,
                      icon: const Icon(Icons.open_in_new, size: 16),
                      label: const Text('Visit MCMC Website'),
                      style: ElevatedButton.styleFrom(
                        backgroundColor: AppColors.cyberBlue,
                        foregroundColor: Colors.white,
                        padding: const EdgeInsets.symmetric(vertical: 12),
                        shape: RoundedRectangleBorder(
                          borderRadius: BorderRadius.circular(10),
                        ),
                      ),
                    ),
                  ),
                ],
              ),
            ),
            const SizedBox(height: 16),

            // Tips for Users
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
                  Row(
                    children: [
                      Container(
                        width: 40,
                        height: 40,
                        decoration: BoxDecoration(
                          color: AppColors.warningOrange.withOpacity(0.1),
                          borderRadius: BorderRadius.circular(10),
                        ),
                        child: const Icon(
                          Icons.lightbulb_outline,
                          color: AppColors.warningOrange,
                          size: 24,
                        ),
                      ),
                      const SizedBox(width: 12),
                      const Expanded(
                        child: Text(
                          'Tips for Users',
                          style: TextStyle(
                            fontSize: 16,
                            fontWeight: FontWeight.bold,
                            color: AppColors.darkGray,
                          ),
                        ),
                      ),
                    ],
                  ),
                  const SizedBox(height: 16),

                  _buildTipCard(
                    '✓ Verify Claims Independently',
                    'Always cross-check product claims with official sources or independent reviews',
                  ),
                  _buildTipCard(
                    '✓ Check for AI-Generated Content',
                    'Be cautious of overly perfect voices or unnatural speech patterns in advertisements',
                  ),
                  _buildTipCard(
                    '✓ Report Suspicious Ads',
                    'Use this app to analyze audio ads and report misleading content to authorities',
                  ),
                  _buildTipCard(
                    '✓ Beware of "Too Good to Be True"',
                    'Extreme discounts, guaranteed results, or time-limited offers often indicate misleading ads',
                  ),
                  _buildTipCard(
                    '✓ Research the Seller',
                    'Check business registration, reviews, and presence on multiple platforms before purchasing',
                  ),
                  _buildTipCard(
                    '✓ Know Your Rights',
                    'Familiarize yourself with consumer protection laws and available remedies',
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildBulletPoint(String text) {
    return Padding(
      padding: const EdgeInsets.only(bottom: 8),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          const Text(
            '• ',
            style: TextStyle(
              fontSize: 14,
              color: AppColors.cyberBlue,
              fontWeight: FontWeight.bold,
            ),
          ),
          Expanded(
            child: Text(
              text,
              style: const TextStyle(
                fontSize: 14,
                color: AppColors.darkGray,
              ),
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildTipCard(String title, String description) {
    return Container(
      margin: const EdgeInsets.only(bottom: 12),
      padding: const EdgeInsets.all(12),
      decoration: BoxDecoration(
        color: AppColors.lightGray,
        borderRadius: BorderRadius.circular(10),
        border: Border.all(color: Colors.grey.shade300),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            title,
            style: const TextStyle(
              fontSize: 14,
              fontWeight: FontWeight.bold,
              color: AppColors.darkGray,
            ),
          ),
          const SizedBox(height: 4),
          Text(
            description,
            style: const TextStyle(
              fontSize: 12,
              color: AppColors.darkGray,
              height: 1.4,
            ),
          ),
        ],
      ),
    );
  }
}