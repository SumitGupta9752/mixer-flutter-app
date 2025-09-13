import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import '../utils/app_colors.dart';
import '../widgets/subscription_card.dart';
import '../widgets/bottom_navigation_widget.dart';
import 'homepage_screen.dart';
import 'blind_mixer_screen.dart';
import 'edit_profile_screen.dart';

class SubscriptionScreen extends StatefulWidget {
  const SubscriptionScreen({super.key});

  @override
  State<SubscriptionScreen> createState() => _SubscriptionScreenState();
}

class _SubscriptionScreenState extends State<SubscriptionScreen> {
  bool isStandardSelected = true; // Track which plan is selected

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
                  color: AppColors.textSecondary,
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
                        'Unlimited Likes',
                        'See who liked you',
                        'Find people with wide range',
                        'Access to eventsaaaaa',
                      ],
                      isSelected: isStandardSelected,
                      isVip: false,
                      onTap: () {
                        setState(() {
                          isStandardSelected = true;
                        });
                      },
                    ),
                  ),
                  const SizedBox(width: 16),
                  Expanded(
                    child: SubscriptionCard(
                      title: 'Mixer VIP',
                      price: '\$99.99',
                      subtitle: 'All 3 + VIP seating, food, and beverages',
                      features: const [
                        'Unlimited Likes',
                        'See who liked you',
                        'Find people with wide range',
                        'Access to events',
                        'VIP seating, food & beverages',
                      ],
                      isSelected: !isStandardSelected,
                      isVip: true,
                      onTap: () {
                        setState(() {
                          isStandardSelected = false;
                        });
                      },
                    ),
                  ),
                ],
              ),
              
              const SizedBox(height: 32),
              
              // Continue Button
              Container(
                width: double.infinity,
                height: 56,
                decoration: BoxDecoration(
                  gradient: AppColors.primaryGradient,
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
                          Icon(
                            isStandardSelected ? Icons.favorite : Icons.star,
                            color: Colors.white,
                            size: 20,
                          ),
                          const SizedBox(width: 8),
                          Text(
                            isStandardSelected 
                                ? 'Continue - \$24.99 total'
                                : 'Continue - \$99.99 total',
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
                    color: AppColors.textLight,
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
            case 1: // Already on subscription
              break;
            case 2: // Events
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
            isStandardSelected 
                ? 'You\'ve selected Mixer for \$24.99. Confirm your purchase?'
                : 'You\'ve selected Mixer VIP for \$99.99. Confirm your purchase?',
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
                Navigator.pop(context); // Go back to previous screen
                ScaffoldMessenger.of(context).showSnackBar(
                  SnackBar(
                    content: Text(
                      isStandardSelected 
                          ? 'Welcome to Mixer! Your subscription is active.'
                          : 'Welcome to Mixer VIP! Enjoy your premium features.',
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
                'Confirm',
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
