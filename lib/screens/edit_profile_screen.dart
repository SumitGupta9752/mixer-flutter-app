import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import '../utils/app_colors.dart';
import '../widgets/bottom_navigation_widget.dart';
import 'homepage_screen.dart';
import 'mixer_screen.dart';
import 'blind_mixer_screen.dart';

class EditProfileScreen extends StatelessWidget {
  const EditProfileScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,
      appBar: AppBar(
        backgroundColor: Colors.white,
        elevation: 0,
        leading: IconButton(
          icon: const Icon(Icons.arrow_back, color: Colors.black),
          onPressed: () => Navigator.pop(context),
        ),
        title: Text(
          'Edit Profile',
          style: GoogleFonts.inter(
            fontSize: 18,
            fontWeight: FontWeight.w600,
            color: Colors.black,
          ),
        ),
        centerTitle: true,
        actions: [
          IconButton(
            icon: const Icon(Icons.share, color: Colors.black),
            onPressed: () {},
          ),
        ],
      ),
      body: SingleChildScrollView(
        child: Column(
          children: [
            const SizedBox(height: 20),
            
            // Photo Grid
            Padding(
              padding: const EdgeInsets.symmetric(horizontal: 20),
              child: GridView.count(
                shrinkWrap: true,
                physics: const NeverScrollableScrollPhysics(),
                crossAxisCount: 3,
                crossAxisSpacing: 8,
                mainAxisSpacing: 8,
                children: [
                  _buildPhotoSlot(true, 'assets/images/4.jpg'),
                  _buildPhotoSlot(true, 'assets/images/5.jpg'),
                  _buildPhotoSlot(true, 'assets/images/6.jpg'),
                  _buildPhotoSlot(true, 'assets/images/1.png'),
                  _buildPhotoSlot(true, 'assets/images/2.png'),
                  _buildPhotoSlot(false, null),
                ],
              ),
            ),
            
            const SizedBox(height: 30),
            
            // Profile Details Section
            Container(
              padding: const EdgeInsets.symmetric(horizontal: 20),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    'Your details',
                    style: GoogleFonts.inter(
                      fontSize: 18,
                      fontWeight: FontWeight.w600,
                      color: Colors.black,
                    ),
                  ),
                  const SizedBox(height: 20),
                  
                  // Profile Detail Items
                  _buildDetailItem(Icons.info_outline, 'About me (Bio)', ''),
                  _buildDetailItem(Icons.work_outline, 'What are you looking for?', ''),
                  _buildDetailItem(Icons.school_outlined, 'Gender', ''),
                  _buildDetailItem(Icons.cake_outlined, 'Birthday (Age)', ''),
                  _buildDetailItem(Icons.straighten, 'Height', ''),
                  _buildDetailItem(Icons.favorite_outline, 'Sexuality', ''),
                  _buildDetailItem(Icons.handshake_outlined, 'Relationship', ''),
                  _buildDetailItem(Icons.diversity_1_outlined, 'Ethnicity', ''),
                  _buildDetailItem(Icons.child_care, 'Kids', ''),
                  _buildDetailItem(Icons.local_bar_outlined, 'Drinking', ''),
                  _buildDetailItem(Icons.smoking_rooms_outlined, 'Smoking', ''),
                  _buildDetailItem(Icons.spa_outlined, 'Marijuana', ''),
                  _buildDetailItem(Icons.church_outlined, 'Religious Beliefs', ''),
                  _buildDetailItem(Icons.how_to_vote_outlined, 'Political Views', ''),
                  _buildDetailItem(Icons.interests_outlined, 'Interests and Hobbies', ''),
                  _buildDetailItem(Icons.psychology_outlined, 'Values & Lifestyle', ''),
                ],
              ),
            ),
            
            const SizedBox(height: 30),
            
            // Discover Section
            Container(
              margin: const EdgeInsets.symmetric(horizontal: 20),
              padding: const EdgeInsets.all(20),
              decoration: BoxDecoration(
                color: AppColors.surfaceColor,
                borderRadius: BorderRadius.circular(16),
              ),
              child: Column(
                children: [
                  Text(
                    'Discover your Perfect Match',
                    style: GoogleFonts.inter(
                      fontSize: 16,
                      fontWeight: FontWeight.w600,
                      color: Colors.black,
                    ),
                  ),
                  const SizedBox(height: 16),
                  Row(
                    mainAxisAlignment: MainAxisAlignment.center,
                    children: [
                      _buildProfileAvatar(
                        'assets/images/1.png',
                        Colors.pink,
                        -8,
                      ),
                      _buildProfileAvatar(
                        'assets/images/2.png',
                        Colors.grey.shade300,
                        0,
                      ),
                      _buildProfileAvatar(
                        'assets/images/3.png',
                        Colors.orange,
                        8,
                      ),
                    ],
                  ),
                  const SizedBox(height: 20),
                  Container(
                    width: double.infinity,
                    height: 48,
                    decoration: BoxDecoration(
                      gradient: AppColors.primaryGradient,
                      borderRadius: BorderRadius.circular(24),
                    ),
                    child: Material(
                      color: Colors.transparent,
                      child: InkWell(
                        borderRadius: BorderRadius.circular(24),
                        onTap: () {},
                        child: Center(
                          child: Text(
                            'Take the quiz again',
                            style: GoogleFonts.inter(
                              fontSize: 14,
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
            
            const SizedBox(height: 40),
          ],
        ),
      ),
      bottomNavigationBar: BottomNavigationWidget(
        selectedIndex: 4,
        onTap: (index) {
          switch (index) {
            case 0: // Home
              Navigator.pushReplacement(
                context,
                MaterialPageRoute(builder: (context) => const HomepageScreen()),
              );
              break;
            case 1: // Subscription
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
            case 4: // Already on profile
              break;
          }
        },
      ),
    );
  }

  Widget _buildPhotoSlot(bool hasPhoto, [String? imagePath]) {
    return Container(
      decoration: BoxDecoration(
        color: hasPhoto ? Colors.grey.shade300 : Colors.grey.shade100,
        borderRadius: BorderRadius.circular(12),
        border: Border.all(
          color: AppColors.borderLight,
          width: 1,
        ),
      ),
      child: hasPhoto
          ? ClipRRect(
              borderRadius: BorderRadius.circular(12),
              child: imagePath != null
                  ? Image.asset(
                      imagePath,
                      fit: BoxFit.cover,
                      errorBuilder: (context, error, stackTrace) {
                        return Container(
                          color: Colors.grey.shade300,
                          child: const Center(
                            child: Icon(
                              Icons.person,
                              size: 40,
                              color: Colors.white,
                            ),
                          ),
                        );
                      },
                    )
                  : Container(
                      color: Colors.grey.shade300,
                      child: const Center(
                        child: Icon(
                          Icons.person,
                          size: 40,
                          color: Colors.white,
                        ),
                      ),
                    ),
            )
          : const Center(
              child: Icon(
                Icons.add,
                size: 30,
                color: AppColors.textLight,
              ),
            ),
    );
  }

  Widget _buildDetailItem(IconData icon, String title, String value, {bool isHighlighted = false}) {
    return Container(
      margin: const EdgeInsets.only(bottom: 12),
      padding: const EdgeInsets.symmetric(vertical: 16, horizontal: 16),
      decoration: BoxDecoration(
        border: Border.all(
          color: isHighlighted ? AppColors.error : AppColors.borderLight,
          width: isHighlighted ? 2 : 1,
        ),
        borderRadius: BorderRadius.circular(12),
        color: Colors.white,
      ),
      child: Row(
        children: [
          Icon(
            icon,
            size: 20,
            color: AppColors.textSecondary,
          ),
          const SizedBox(width: 12),
          Expanded(
            child: Text(
              title,
              style: GoogleFonts.inter(
                fontSize: 14,
                fontWeight: FontWeight.w500,
                color: Colors.black,
              ),
            ),
          ),
          const Icon(
            Icons.chevron_right,
            size: 20,
            color: AppColors.textLight,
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
        width: 60,
        height: 60,
        decoration: BoxDecoration(
          shape: BoxShape.circle,
          gradient: backgroundGradient,
        ),
        child: Padding(
          padding: const EdgeInsets.all(2),
          child: Container(
            decoration: const BoxDecoration(
              shape: BoxShape.circle,
              color: Colors.white,
            ),
            child: Padding(
              padding: const EdgeInsets.all(1),
              child: ClipOval(
                child: Stack(
                  children: [
                    // Base image
                    Image.asset(
                      imagePath,
                      width: 56,
                      height: 56,
                      fit: BoxFit.cover,
                      errorBuilder: (context, error, stackTrace) {
                        return Container(
                          color: Colors.grey.shade300,
                          child: const Icon(
                            Icons.person,
                            size: 28,
                            color: Colors.white,
                          ),
                        );
                      },
                    ),
                    // Gradient overlay
                    Container(
                      width: 56,
                      height: 56,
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
}
