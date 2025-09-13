import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import '../utils/app_colors.dart';
import '../widgets/subscription_card.dart';
import '../widgets/bottom_navigation_widget.dart';
import 'homepage_screen.dart';
import 'blind_mixer_screen.dart';
import 'edit_profile_screen.dart';
import 'mixer_screen.dart';

class MixerVipScreen extends StatefulWidget {
  const MixerVipScreen({super.key});
  
  @override
  State<MixerVipScreen> createState() => _MixerVipScreenState();
}

class _MixerVipScreenState extends State<MixerVipScreen> {
  bool isVipSelected = true; // VIP is selected by default on this screen

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,
        appBar: AppBar(
          backgroundColor: Colors.white,
          elevation: 0,
          leading: IconButton(
            icon: const Icon(Icons.close, color: Colors.black),
            onPressed: () => Navigator.pop(context),
          ),
          title: Text(
            'Mixer',
            style: GoogleFonts.inter(
              fontSize: 18,
              fontWeight: FontWeight.w600,
              color: Colors.black,
            ),
          ),
          centerTitle: true,
        ),
      body: SingleChildScrollView(
        child: Padding(
          padding: const EdgeInsets.all(24.0),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              const SizedBox(height: 20),
              Text(
                'Level Up Your Mixer Experience',
                style: GoogleFonts.inter(
                  fontSize: 24,
                  fontWeight: FontWeight.w700,
                  color: Colors.black,
                  height: 1.2,
                ),
              ),
              const SizedBox(height: 32),
              Text(
                'Select a plan',
                style: GoogleFonts.inter(
                  fontSize: 16,
                  fontWeight: FontWeight.w500,
                  color: Colors.black.withOpacity(0.8),
                ),
              ),
              const SizedBox(height: 20),
              
              // Subscription Cards
              Row(
                children: [
                  Expanded(
                    child: SubscriptionCard(
                      title: 'Mixer',
                      price: '\$24.99',
                      subtitle: 'All of the below',
                      features: const [
                      
                      ],
                      isSelected: !isVipSelected,
                      isVip: false,
                      onTap: () {
                        setState(() {
                          isVipSelected = false;
                        });
                        // Navigate to regular mixer screen
                        Navigator.pushReplacement(
                          context,
                          MaterialPageRoute(builder: (context) => const MixerScreen()),
                        );
                      },
                    ),
                  ),
                  const SizedBox(width: 16),
                  Expanded(
                    child: SubscriptionCard(
                      title: 'Mixer VIP',
                      price: '\$99.99',
                      subtitle: 'Mixer + VIP seating, food & beverages',
                      features: const [
                     
                      ],
                      isSelected: isVipSelected,
                      isVip: true,
                      onTap: () {
                        setState(() {
                          isVipSelected = true;
                        });
                      },
                    ),
                  ),
                ],
              ),
              
              const SizedBox(height: 32),
              
              // Features Section for VIP Selected
              Container(
                width: double.infinity,
                padding: const EdgeInsets.all(20),
                decoration: BoxDecoration(
                  gradient: LinearGradient(
                    begin: Alignment.topLeft,
                    end: Alignment.bottomRight,
                    colors: [AppColors.primary, AppColors.secondary],
                  ),
                  borderRadius: BorderRadius.circular(16),
                ),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    // Header
                    Container(
                      padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 6),
                      decoration: BoxDecoration(
                        color: Colors.white.withOpacity(0.2),
                        borderRadius: BorderRadius.circular(20),
                      ),
                      child: Text(
                        'Included with Mixer VIP',
                        style: GoogleFonts.inter(
                          fontSize: 12,
                          color: Colors.white,
                          fontWeight: FontWeight.w500,
                        ),
                      ),
                    ),
                    
                    const SizedBox(height: 16),
                    
                    // Features List
                    _buildFeatureItem('Unlimited Likes'),
                    _buildFeatureItem('See who liked you'),
                    _buildFeatureItem('Find people with wide range'),
                    _buildFeatureItem('Access to events'),
                  ],
                ),
              ),
              
              const SizedBox(height: 32),
              
              // Continue Button - VIP Version
              Container(
                width: double.infinity,
                height: 56,
                decoration: BoxDecoration(
                  gradient: AppColors.secondaryGradient,
                  borderRadius: BorderRadius.circular(28),
                ),
                child: Material(
                  color: Colors.transparent,
                  child: InkWell(
                    borderRadius: BorderRadius.circular(28),
                    onTap: () {
                      _showPurchaseDialog();
                    },
                    child: Center(
                      child: Row(
                        mainAxisAlignment: MainAxisAlignment.center,
                        children: [
                          const Icon(
                            Icons.star,
                            color: Colors.white,
                            size: 20,
                          ),
                          const SizedBox(width: 8),
                          Text(
                            'Continue - \$99.99 total',
                            style: GoogleFonts.inter(
                              fontSize: 16,
                              fontWeight: FontWeight.w600,
                              color: Colors.white,
                            ),
                          ),
                        ],
                      ),
                    ),
                  ),
                ),
              ),
              
              const SizedBox(height: 16),
              
              // Terms Text
              Center(
                child: Text(
                  'By continuing, you agree to be charged with auto-renewal until cancelled.\nIn App Store settings under Mixer\'s Terms.',
                  textAlign: TextAlign.center,
                  style: GoogleFonts.inter(
                    fontSize: 12,
                    color: Colors.black.withOpacity(0.7),
                    height: 1.4,
                  ),
                ),
              ),
            ],
          ),
        ),
      ),
      bottomNavigationBar: BottomNavigationWidget(
        selectedIndex: 1,
        onTap: (index) {
          switch (index) {
            case 0: // Home
              Navigator.pushReplacement(
                context,
                MaterialPageRoute(builder: (context) => const HomepageScreen()),
              );
              break;
            case 1: // Already on mixer/subscription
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
    );
  }

  Widget _buildFeatureItem(String feature) {
    return Padding(
      padding: const EdgeInsets.only(bottom: 8),
      child: Row(
        children: [
          Container(
            width: 16,
            height: 16,
            decoration: BoxDecoration(
              color: Colors.white,
              borderRadius: BorderRadius.circular(8),
            ),
            child: Icon(
              Icons.check,
              size: 12,
              color: AppColors.primary,
            ),
          ),
          const SizedBox(width: 12),
          Text(
            feature,
            style: GoogleFonts.inter(
              fontSize: 14,
              color: Colors.white,
              fontWeight: FontWeight.w400,
            ),
          ),
        ],
      ),
    );
  }

  void _showPurchaseDialog() {
    showDialog(
      context: context,
      builder: (BuildContext context) {
        return AlertDialog(
          title: Text(
            'Purchase Confirmation',
            style: GoogleFonts.inter(
              fontSize: 18,
              fontWeight: FontWeight.w600,
            ),
          ),
          content: Text(
            'You\'ve selected Mixer VIP for \$99.99. Confirm your purchase?',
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
                  fontSize: 14,
                  color: AppColors.textSecondary,
                ),
              ),
            ),
            ElevatedButton(
              onPressed: () {
                Navigator.pop(context);
                ScaffoldMessenger.of(context).showSnackBar(
                  SnackBar(
                    content: Text(
                      'Mixer VIP purchased successfully!',
                      style: GoogleFonts.inter(color: Colors.white),
                    ),
                    backgroundColor: AppColors.primary,
                    duration: const Duration(seconds: 2),
                  ),
                );
              },
              style: ElevatedButton.styleFrom(
                backgroundColor: AppColors.primary,
                foregroundColor: Colors.white,
              ),
              child: Text(
                'Confirm',
                style: GoogleFonts.inter(
                  fontSize: 14,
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

