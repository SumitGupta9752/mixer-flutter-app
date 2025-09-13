import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import '../utils/app_colors.dart';
import '../widgets/bottom_navigation_widget.dart';
import 'mixer_screen.dart';
import 'blind_mixer_screen.dart';
import 'edit_profile_screen.dart';

class HomepageScreen extends StatefulWidget {
  const HomepageScreen({super.key});

  @override
  State<HomepageScreen> createState() => _HomepageScreenState();
}

class _HomepageScreenState extends State<HomepageScreen> {
  bool showFilters = false;
  int selectedNavIndex = 0; // Track selected bottom nav item

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,
      appBar: AppBar(
        backgroundColor: Colors.white,
        elevation: 0,
        title: Text(
          'Mixer',
          style: GoogleFonts.inter(
            fontSize: 18,
            fontWeight: FontWeight.w600,
            color: Colors.black,
          ),
        ),
        centerTitle: true,
        actions: [
          // Show boost/filter indicator when filters are active
          if (showFilters) ...[
            Container(
              margin: const EdgeInsets.only(right: 8),
              child: Stack(
                children: [
                  IconButton(
                    icon: const Icon(Icons.flash_on, color: Colors.black),
                    onPressed: () {},
                  ),
                  Positioned(
                    right: 8,
                    top: 8,
                    child: Container(
                      width: 20,
                      height: 20,
                      decoration: BoxDecoration(
                        color: AppColors.primary,
                        shape: BoxShape.circle,
                        border: Border.all(color: Colors.white, width: 2),
                      ),
                      child: const Center(
                        child: Text(
                          'B',
                          style: TextStyle(
                            color: Colors.white,
                            fontSize: 10,
                            fontWeight: FontWeight.bold,
                          ),
                        ),
                      ),
                    ),
                  ),
                ],
              ),
            ),
            Container(
              margin: const EdgeInsets.only(right: 4),
              child: Stack(
                children: [
                  IconButton(
                    icon: const Icon(Icons.person, color: Colors.black),
                    onPressed: () {},
                  ),
                  Positioned(
                    right: 6,
                    top: 6,
                    child: Container(
                      width: 24,
                      height: 24,
                      decoration: BoxDecoration(
                        color: Colors.orange,
                        shape: BoxShape.circle,
                        border: Border.all(color: Colors.white, width: 2),
                      ),
                    ),
                  ),
                ],
              ),
            ),
          ],
          IconButton(
            icon: const Icon(Icons.help_outline, color: Colors.black),
            onPressed: () {},
          ),
          IconButton(
            icon: const Icon(Icons.notifications_outlined, color: Colors.black),
            onPressed: () {},
          ),
        ],
      ),
      body: Column(
        children: [
          // Filter Section
          Container(
            padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 12),
            child: Row(
              children: [
                GestureDetector(
                  onTap: () => setState(() => showFilters = !showFilters),
                  child: Container(
                    padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 8),
                    decoration: BoxDecoration(
                      border: Border.all(color: AppColors.borderLight),
                      borderRadius: BorderRadius.circular(20),
                    ),
                    child: Row(
                      mainAxisSize: MainAxisSize.min,
                      children: [
                        const Icon(
                          Icons.tune,
                          size: 16,
                          color: AppColors.primary,
                        ),
                        const SizedBox(width: 6),
                        Text(
                          'Filters',
                          style: GoogleFonts.inter(
                            fontSize: 14,
                            fontWeight: FontWeight.w500,
                            color: AppColors.primary,
                          ),
                        ),
                      ],
                    ),
                  ),
                ),
                const SizedBox(width: 12),
                Expanded(
                  child: Row(
                    children: [
                      Flexible(child: _buildFilterChip('Age')),
                      const SizedBox(width: 8),
                      Flexible(child: _buildFilterChip('Height')),
                      const SizedBox(width: 8),
                      Flexible(child: _buildFilterChip('Hobbies')),
                    ],
                  ),
                ),
              ],
            ),
          ),
          
          // Main Content
          Expanded(
            child: Padding(
              padding: const EdgeInsets.symmetric(horizontal: 20),
              child: Column(
                children: [
                  const SizedBox(height: 80),
                  
                  // Profile Pictures
                  Row(
                    mainAxisAlignment: MainAxisAlignment.center,
                    children: [
                      _buildProfileAvatar(
                        'assets/images/1.png',
                        Colors.pink,
                        -15,
                      ),
                      _buildProfileAvatar(
                        'assets/images/2.png',
                        Colors.grey.shade300,
                        0,
                      ),
                      _buildProfileAvatar(
                        'assets/images/3.png',
                        Colors.orange,
                        15,
                      ),
                    ],
                  ),
                  
                  const SizedBox(height: 50),
                  
                  // Title
                  Text(
                    showFilters 
                        ? 'You\'ve seen them all'
                        : 'You\'ve seen everyone nearby',
                    style: GoogleFonts.inter(
                      fontSize: 24,
                      fontWeight: FontWeight.w700,
                      color: Colors.black,
                    ),
                  ),
                  
                  const SizedBox(height: 16),
                  
                  // Subtitle
                  Text(
                    showFilters
                        ? 'No more profiles match your filters. Update your\npreferences to find more people.'
                        : 'No more profiles in your area. Check back later or\nexpand your location to see more people.',
                    textAlign: TextAlign.center,
                    style: GoogleFonts.inter(
                      fontSize: 16,
                      color: AppColors.textSecondary,
                      height: 1.4,
                    ),
                  ),
                  
                  const Spacer(),
                  
                  // Action Button
                  Container(
                    width: double.infinity,
                    height: 56,
                    margin: const EdgeInsets.only(bottom: 40),
                    decoration: BoxDecoration(
                      gradient: AppColors.primaryGradient,
                      borderRadius: BorderRadius.circular(28),
                    ),
                    child: Material(
                      color: Colors.transparent,
                      child: InkWell(
                        borderRadius: BorderRadius.circular(28),
                        onTap: () {
                          // Show location adjustment dialog or navigate to settings
                          _showLocationDialog();
                        },
                        child: Center(
                          child: Text(
                            'Adjust Location',
                            style: GoogleFonts.inter(
                              fontSize: 16,
                              fontWeight: FontWeight.w600,
                              color: Colors.white,
                            ),
                          ),
                        ),
                      ),
                    ),
                  ),
                ],
              ),
            ),
          ),
          
          // Bottom Navigation Bar
          BottomNavigationWidget(
            selectedIndex: 0,
            onTap: (index) {
              switch (index) {
                case 0: // Already on home
                  break;
                case 1: // Your Mix
                  Navigator.pushReplacement(
                    context,
                    MaterialPageRoute(builder: (context) => const MixerScreen()),
                  );
                  break;
                case 2: // Events
                  Navigator.pushReplacement(
                    context,
                    MaterialPageRoute(builder: (context) => const MixerScreen()),
                  );
                  break;
                case 3: // Blind Mix
                  Navigator.pushReplacement(
                    context,
                    MaterialPageRoute(builder: (context) => const BlindMixerScreen()),
                  );
                  break;
                case 4: // Profile
                  Navigator.pushReplacement(
                    context,
                    MaterialPageRoute(builder: (context) => const EditProfileScreen()),
                  );
                  break;
              }
            },
          ),
        ],
      ),
    );
  }

  Widget _buildFilterChip(String label) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 6),
      decoration: BoxDecoration(
        border: Border.all(color: AppColors.borderLight),
        borderRadius: BorderRadius.circular(16),
      ),
      child: Row(
        mainAxisSize: MainAxisSize.min,
        children: [
          Flexible(
            child: Text(
              label,
              style: GoogleFonts.inter(
                fontSize: 12,
                color: AppColors.textSecondary,
              ),
              overflow: TextOverflow.ellipsis,
            ),
          ),
          const SizedBox(width: 4),
          const Icon(
            Icons.keyboard_arrow_down,
            size: 16,
            color: AppColors.textSecondary,
          ),
        ],
      ),
    );
  }

  Widget _buildProfileAvatar(String imagePath, Color borderColor, double offset) {
    LinearGradient backgroundGradient;
    LinearGradient overlayGradient;
    
    if (borderColor == Colors.pink) {
      backgroundGradient = const LinearGradient(
        begin: Alignment.topLeft,
        end: Alignment.bottomRight,
        colors: [
          Color(0xFFFFC0CB),
          Color(0xFFFFB6C1),
        ],
      );
      overlayGradient = LinearGradient(
        begin: Alignment.topLeft,
        end: Alignment.bottomRight,
        colors: [
          const Color(0xFFFFC0CB).withOpacity(0.3),
          const Color(0xFFFFB6C1).withOpacity(0.3),
        ],
      );
    } else if (borderColor == Colors.orange) {
      backgroundGradient = const LinearGradient(
        begin: Alignment.topLeft,
        end: Alignment.bottomRight,
        colors: [
          Color(0xFFFFB347),
          Color(0xFFFF8C42),
        ],
      );
      overlayGradient = LinearGradient(
        begin: Alignment.topLeft,
        end: Alignment.bottomRight,
        colors: [
          const Color(0xFFFFB347).withOpacity(0.3),
          const Color(0xFFFF8C42).withOpacity(0.3),
        ],
      );
    } else {
      // Default/grey - no gradient
      backgroundGradient = LinearGradient(
        colors: [Colors.grey.shade300, Colors.grey.shade300],
      );
      overlayGradient = LinearGradient(
        colors: [Colors.transparent, Colors.transparent],
      );
    }
    
    return Transform.translate(
      offset: Offset(offset, 0),
      child: Container(
        width: 90,
        height: 90,
        decoration: BoxDecoration(
          shape: BoxShape.circle,
          gradient: backgroundGradient,
        ),
        child: Padding(
          padding: const EdgeInsets.all(3),
          child: Container(
            decoration: const BoxDecoration(
              shape: BoxShape.circle,
              color: Colors.white,
            ),
            child: Padding(
              padding: const EdgeInsets.all(2),
              child: ClipOval(
                child: Stack(
                  children: [
                    // Base image
                    Image.asset(
                      imagePath,
                      width: 84,
                      height: 84,
                      fit: BoxFit.cover,
                      errorBuilder: (context, error, stackTrace) {
                        return Container(
                          color: Colors.grey.shade300,
                          child: const Icon(
                            Icons.person,
                            size: 42,
                            color: Colors.white,
                          ),
                        );
                      },
                    ),
                    // Gradient overlay
                    Container(
                      width: 84,
                      height: 84,
                      decoration: BoxDecoration(
                        shape: BoxShape.circle,
                        gradient: overlayGradient,
                      ),
                    ),
                  ],
                ),
              ),
            ),
          ),
        ),
      ),
    );
  }

  void _showLocationDialog() {
    showDialog(
      context: context,
      builder: (BuildContext context) {
        return AlertDialog(
          title: Text(
            'Adjust Location',
            style: GoogleFonts.inter(
              fontSize: 18,
              fontWeight: FontWeight.w600,
            ),
          ),
          content: Text(
            'Expand your search radius to find more people nearby.',
            style: GoogleFonts.inter(
              fontSize: 14,
              color: AppColors.textSecondary,
            ),
          ),
          actions: [
            TextButton(
              onPressed: () => Navigator.pop(context),
              child: Text(
                'Cancel',
                style: GoogleFonts.inter(
                  color: AppColors.textSecondary,
                ),
              ),
            ),
            ElevatedButton(
              onPressed: () {
                Navigator.pop(context);
                // Simulate expanding location - could reload with new profiles
                ScaffoldMessenger.of(context).showSnackBar(
                  SnackBar(
                    content: Text(
                      'Location expanded! New profiles coming soon.',
                      style: GoogleFonts.inter(color: Colors.white),
                    ),
                    backgroundColor: AppColors.primary,
                  ),
                );
              },
              style: ElevatedButton.styleFrom(
                backgroundColor: AppColors.primary,
                foregroundColor: Colors.white,
              ),
              child: Text(
                'Expand',
                style: GoogleFonts.inter(
                  fontWeight: FontWeight.w600,
                ),
              ),
            ),
          ],
        );
      },
    );
  }
}
