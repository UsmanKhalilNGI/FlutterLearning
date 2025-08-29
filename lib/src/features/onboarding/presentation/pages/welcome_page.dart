import 'package:flutter/material.dart';
import '../../../../core/router/app_router.dart';
import '../../../common/widgets/app_button.dart';

class WelcomePage extends StatelessWidget {
  const WelcomePage({super.key});

  @override
  Widget build(BuildContext context) {
    final pages = [
      _OnboardCard(
        image: 'assets/images/onboarding1.png',
        title: 'Your mind is powerful',
        subtitle: 'Your mind is a powerful space.\nLet\'s make it a healthier one.',
      ),
      _OnboardCard(
        image: 'assets/images/onboarding2.png',
        title: 'No pressure, No judgement',
        subtitle: 'MindMe is designed to help you,\none conversation at a time.',
      ),
      _StartCard(),
    ];

    return Scaffold(
      body: PageView(children: pages),
    );
  }
}

class _OnboardCard extends StatelessWidget {
  const _OnboardCard({required this.image, required this.title, required this.subtitle});
  final String image;
  final String title;
  final String subtitle;

  @override
  Widget build(BuildContext context) {
    final screenWidth = MediaQuery.of(context).size.width;
    final screenHeight = MediaQuery.of(context).size.height;
    
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 10),
      child: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          // Responsive image container
          Container(
            height: screenHeight * 0.8, // 40% of screen height
            width: double.infinity,
            child: ClipRRect(
              borderRadius: BorderRadius.circular(20),
              child: Image.asset(
                image, 
                fit: BoxFit.contain, // Changed to contain to preserve aspect ratio
              ),
            ),
          ),
          const SizedBox(height: 10),
          Text(
            title, 
            style: Theme.of(context).textTheme.headlineSmall?.copyWith(
              fontWeight: FontWeight.w700,
              fontSize: 24,
            ),
            textAlign: TextAlign.center,
          ),
          const SizedBox(height: 16),
          Text(
            subtitle, 
            style: Theme.of(context).textTheme.bodyLarge?.copyWith(
              fontSize: 16,
              height: 1.5,
            ),
            textAlign: TextAlign.center,
          ),
        ],
      ),
    );
  }
}

class _StartCard extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    final screenHeight = MediaQuery.of(context).size.height;
    
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 24),
      child: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          // Responsive image container
          Container(
            height: screenHeight * 0.6, // 40% of screen height
            width: double.infinity,
            child: ClipRRect(
              borderRadius: BorderRadius.circular(20),
              child: Image.asset(
                'assets/images/onboarding3.png', 
                fit: BoxFit.contain, // Changed to contain to preserve aspect ratio
              ),
            ),
          ),
          const SizedBox(height: 32),
          Text(
            'Start your journey here', 
            style: Theme.of(context).textTheme.headlineSmall?.copyWith(
              fontWeight: FontWeight.w700,
              fontSize: 24,
            ),
            textAlign: TextAlign.center,
          ),
          const SizedBox(height: 24),
          SizedBox(
            width: double.infinity,
            child: AppButton(
              label: 'Sign in', 
              onPressed: () => Navigator.pushNamed(context, AppRouter.signIn)
            ),
          ),
          const SizedBox(height: 12),
          SizedBox(
            width: double.infinity,
            child: AppButton(
              label: 'Sign up', 
              onPressed: () => Navigator.pushNamed(context, AppRouter.legal)
            ),
          ),
        ],
      ),
    );
  }
}