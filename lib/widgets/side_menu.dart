import 'package:flutter/material.dart';
import '../constants/colors.dart';

class SideMenu extends StatelessWidget {
  final String currentPage;
  final Function(String) onNavigate;
  final VoidCallback onLogout;

  const SideMenu({
    super.key,
    required this.currentPage,
    required this.onNavigate,
    required this.onLogout,
  });

  @override
  Widget build(BuildContext context) {
    return Drawer(
      child: Container(
        color: Colors.white.withOpacity(0.95),
        child: Column(
          children: [
            // Header
            Container(
              padding: const EdgeInsets.all(20),
              decoration: BoxDecoration(
                border: Border(
                  bottom: BorderSide(color: Colors.grey.shade200),
                ),
              ),
              child: SafeArea(
                child: Row(
                  children: [
                    Container(
                      width: 48,
                      height: 48,
                      decoration: const BoxDecoration(
                        gradient: LinearGradient(
                          colors: [AppColors.cyberBlue, AppColors.tealBlue],
                          begin: Alignment.topLeft,
                          end: Alignment.bottomRight,
                        ),
                        borderRadius: BorderRadius.all(Radius.circular(12)),
                      ),
                      child: const Icon(
                        Icons.volume_up,
                        color: Colors.white,
                        size: 24,
                      ),
                    ),
                    const SizedBox(width: 12),
                    const Expanded(
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Text(
                            'AI Audio Monitor',
                            style: TextStyle(
                              fontSize: 16,
                              fontWeight: FontWeight.bold,
                              color: AppColors.darkGray,
                            ),
                          ),
                          Text(
                            'Navigation',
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
              ),
            ),

            // Menu Items
            Expanded(
              child: ListView(
                padding: const EdgeInsets.all(16),
                children: [
                  _buildMenuItem(
                    context,
                    'dashboard',
                    'Dashboard',
                    Icons.dashboard,
                  ),
                  _buildMenuItem(
                    context,
                    'upload',
                    'Upload & Monitor',
                    Icons.upload_file,
                  ),
                  _buildMenuItem(
                    context,
                    'history',
                    'History',
                    Icons.history,
                  ),
                  _buildMenuItem(
                    context,
                    'profile',
                    'Profile',
                    Icons.person,
                  ),
                  _buildMenuItem(
                    context,
                    'awareness',
                    'Info & Awareness',
                    Icons.info_outline,
                  ),
                ],
              ),
            ),

            // Logout Button
            Container(
              padding: const EdgeInsets.all(16),
              decoration: BoxDecoration(
                border: Border(
                  top: BorderSide(color: Colors.grey.shade200),
                ),
              ),
              child: ListTile(
                leading: const Icon(
                  Icons.logout,
                  color: AppColors.highRiskRed,
                ),
                title: const Text(
                  'Logout',
                  style: TextStyle(
                    fontSize: 14,
                    fontWeight: FontWeight.w500,
                    color: AppColors.highRiskRed,
                  ),
                ),
                onTap: () {
                  Navigator.pop(context);
                  onLogout();
                },
                shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(10),
                ),
                hoverColor: AppColors.highRiskRed.withOpacity(0.1),
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildMenuItem(
      BuildContext context,
      String id,
      String label,
      IconData icon,
      ) {
    final isActive = currentPage == id;

    return Padding(
      padding: const EdgeInsets.only(bottom: 8),
      child: ListTile(
        leading: Icon(
          icon,
          color: isActive ? Colors.white : AppColors.darkGray,
        ),
        title: Text(
          label,
          style: TextStyle(
            fontSize: 14,
            fontWeight: FontWeight.w500,
            color: isActive ? Colors.white : AppColors.darkGray,
          ),
        ),
        onTap: () {
          Navigator.pop(context);
          onNavigate(id);
        },
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(10),
        ),
        tileColor: isActive ? AppColors.cyberBlue : null,
        hoverColor: AppColors.lightGray,
      ),
    );
  }
}
