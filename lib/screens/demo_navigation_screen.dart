import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import '../utils/app_colors.dart';
import 'homepage_screen.dart';
import 'mixer_screen.dart';
import 'mixer_vip_screen.dart';
import 'blind_mixer_screen.dart';
import 'edit_profile_screen.dart';

class DemoNavigationScreen extends StatelessWidget {
  const DemoNavigationScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,
      appBar: AppBar(
        backgroundColor: Colors.white,
        elevation: 0,
        title: Text(
          'Mixer App Demo',
          style: GoogleFonts.inter(
            fontSize: 18,
            fontWeight: FontWeight.w600,
            color: Colors.black,
          ),
        ),
        centerTitle: true,
      ),
      body: Padding(
        padding: const EdgeInsets.all(24.0),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(
              'Figma to Flutter Demo',
              style: GoogleFonts.inter(
                fontSize: 24,
                fontWeight: FontWeight.w700,
                color: Colors.black,
              ),
            ),
            const SizedBox(height: 8),
            Text(
              'Pixel-perfect implementation of Figma designs',
              style: GoogleFonts.inter(
                fontSize: 16,
                color: AppColors.textSecondary,
              ),
            ),
            const SizedBox(height: 32),
            
            Text(
              'Available Screens',
              style: GoogleFonts.inter(
                fontSize: 18,
                fontWeight: FontWeight.w600,
                color: Colors.black,
              ),
            ),
            const SizedBox(height: 16),
            
            Expanded(
              child: ListView(
                children: [
                  _buildScreenTile(
                    context,
                    'Homepage - Seen Everyone',
                    'Main screen showing no more profiles',
                    Icons.home,
                    () => Navigator.push(
                      context,
                      MaterialPageRoute(builder: (context) => const HomepageScreen()),
                    ),
                  ),
                  _buildScreenTile(
                    context,
                    'Mixer Screen',
                    'Standard Mixer subscription selected',
                    Icons.favorite,
                    () => Navigator.push(
                      context,
                      MaterialPageRoute(builder: (context) => const MixerScreen()),
                    ),
                  ),
                  _buildScreenTile(
                    context,
                    'Mixer VIP Screen',
                    'VIP Mixer subscription selected',
                    Icons.star,
                    () => Navigator.push(
                      context,
                      MaterialPageRoute(builder: (context) => const MixerVipScreen()),
                    ),
                  ),
                  _buildScreenTile(
                    context,
                    'Blind Mixer Screen',
                    'Upcoming blind date feature',
                    Icons.visibility_off,
                    () => Navigator.push(
                      context,
                      MaterialPageRoute(builder: (context) => const BlindMixerScreen()),
                    ),
                  ),
                  _buildScreenTile(
                    context,
                    'Edit Profile Screen',
                    'User profile editing interface',
                    Icons.person,
                    () => Navigator.push(
                      context,
                      MaterialPageRoute(builder: (context) => const EditProfileScreen()),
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

  Widget _buildScreenTile(
    BuildContext context,
    String title,
    String subtitle,
    IconData icon,
    VoidCallback onTap,
  ) {
    return Container(
      margin: const EdgeInsets.only(bottom: 12),
      decoration: BoxDecoration(
        border: Border.all(color: AppColors.borderLight),
        borderRadius: BorderRadius.circular(12),
        color: Colors.white,
      ),
      child: ListTile(
        leading: Container(
          padding: const EdgeInsets.all(8),
          decoration: BoxDecoration(
            gradient: AppColors.primaryGradient,
            borderRadius: BorderRadius.circular(8),
          ),
          child: Icon(
            icon,
            color: Colors.white,
            size: 20,
          ),
        ),
        title: Text(
          title,
          style: GoogleFonts.inter(
            fontSize: 16,
            fontWeight: FontWeight.w600,
            color: Colors.black,
          ),
        ),
        subtitle: Text(
          subtitle,
          style: GoogleFonts.inter(
            fontSize: 14,
            color: AppColors.textSecondary,
          ),
        ),
        trailing: const Icon(
          Icons.arrow_forward_ios,
          size: 16,
          color: AppColors.textLight,
        ),
        onTap: onTap,
      ),
    );
  }
}
