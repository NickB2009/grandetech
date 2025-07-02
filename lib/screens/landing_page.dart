import 'package:flutter/material.dart';
import 'package:animated_text_kit/animated_text_kit.dart';
import 'package:flutter_staggered_animations/flutter_staggered_animations.dart';
import '../widgets/feature_card.dart';
import '../widgets/testimonial_card.dart';
import '../widgets/cta_button.dart';

class LandingPage extends StatefulWidget {
  const LandingPage({super.key});

  @override
  State<LandingPage> createState() => _LandingPageState();
}

class _LandingPageState extends State<LandingPage> {
  final ScrollController _scrollController = ScrollController();

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,
      body: SingleChildScrollView(
        controller: _scrollController,
        child: Column(
          children: [
            _buildNavigationBar(),
            _buildHeroSection(),
            _buildFeaturesSection(),
            _buildAboutSection(),
            _buildTestimonialsSection(),
            _buildContactSection(),
            _buildFooter(),
          ],
        ),
      ),
    );
  }

  Widget _buildNavigationBar() {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 24, vertical: 16),
      decoration: BoxDecoration(
        color: Colors.white,
        boxShadow: [
          BoxShadow(
            color: Colors.black.withOpacity(0.1),
            blurRadius: 10,
            offset: const Offset(0, 2),
          ),
        ],
      ),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          Row(
            children: [
              Container(
                width: 40,
                height: 40,
                decoration: BoxDecoration(
                  gradient: const LinearGradient(
                    colors: [Color(0xFF2563EB), Color(0xFF1D4ED8)],
                  ),
                  borderRadius: BorderRadius.circular(8),
                ),
                child: const Icon(
                  Icons.rocket_launch,
                  color: Colors.white,
                  size: 24,
                ),
              ),
              const SizedBox(width: 12),
              Text(
                'GrandeTech',
                style: TextStyle(
                  fontSize: 24,
                  fontWeight: FontWeight.bold,
                  color: Colors.grey[800],
                ),
              ),
            ],
          ),
          Row(
            children: [
              _buildNavItem('Home'),
              _buildNavItem('Features'),
              _buildNavItem('About'),
              _buildNavItem('Contact'),
              const SizedBox(width: 24),
              CTAButton(
                text: 'Get Started',
                onPressed: () {},
                isPrimary: true,
              ),
            ],
          ),
        ],
      ),
    );
  }

  Widget _buildNavItem(String text) {
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 16),
      child: TextButton(
        onPressed: () {},
        child: Text(
          text,
          style: TextStyle(
            color: Colors.grey[700],
            fontWeight: FontWeight.w500,
          ),
        ),
      ),
    );
  }

  Widget _buildHeroSection() {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 24, vertical: 80),
      child: Row(
        children: [
          Expanded(
            flex: 1,
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  'Transform Your Business',
                  style: TextStyle(
                    fontSize: 48,
                    fontWeight: FontWeight.bold,
                    color: Colors.grey[800],
                    height: 1.2,
                  ),
                ),
                const SizedBox(height: 16),
                SizedBox(
                  height: 60,
                  child: AnimatedTextKit(
                    animatedTexts: [
                      TypewriterAnimatedText(
                        'With cutting-edge technology solutions',
                        textStyle: TextStyle(
                          fontSize: 24,
                          color: Colors.grey[600],
                          fontWeight: FontWeight.w400,
                        ),
                        speed: const Duration(milliseconds: 100),
                      ),
                      TypewriterAnimatedText(
                        'That drive innovation and growth',
                        textStyle: TextStyle(
                          fontSize: 24,
                          color: Colors.grey[600],
                          fontWeight: FontWeight.w400,
                        ),
                        speed: const Duration(milliseconds: 100),
                      ),
                      TypewriterAnimatedText(
                        'Built for the future of business',
                        textStyle: TextStyle(
                          fontSize: 24,
                          color: Colors.grey[600],
                          fontWeight: FontWeight.w400,
                        ),
                        speed: const Duration(milliseconds: 100),
                      ),
                    ],
                    repeatForever: true,
                    pause: const Duration(milliseconds: 2000),
                  ),
                ),
                const SizedBox(height: 32),
                Row(
                  children: [
                    CTAButton(
                      text: 'Start Free Trial',
                      onPressed: () {},
                      isPrimary: true,
                    ),
                    const SizedBox(width: 16),
                    CTAButton(
                      text: 'Watch Demo',
                      onPressed: () {},
                      isPrimary: false,
                    ),
                  ],
                ),
                const SizedBox(height: 32),
                Row(
                  children: [
                    _buildStatItem('10K+', 'Happy Customers'),
                    const SizedBox(width: 48),
                    _buildStatItem('99.9%', 'Uptime'),
                    const SizedBox(width: 48),
                    _buildStatItem('24/7', 'Support'),
                  ],
                ),
              ],
            ),
          ),
          const SizedBox(width: 64),
          Expanded(
            flex: 1,
            child: Container(
              height: 500,
              decoration: BoxDecoration(
                gradient: const LinearGradient(
                  begin: Alignment.topLeft,
                  end: Alignment.bottomRight,
                  colors: [
                    Color(0xFF2563EB),
                    Color(0xFF1D4ED8),
                    Color(0xFF1E40AF),
                  ],
                ),
                borderRadius: BorderRadius.circular(20),
                boxShadow: [
                  BoxShadow(
                    color: const Color(0xFF2563EB).withOpacity(0.3),
                    blurRadius: 30,
                    offset: const Offset(0, 20),
                  ),
                ],
              ),
              child: Stack(
                children: [
                  Positioned(
                    top: 40,
                    left: 40,
                    child: Container(
                      width: 80,
                      height: 80,
                      decoration: BoxDecoration(
                        color: Colors.white.withOpacity(0.2),
                        borderRadius: BorderRadius.circular(16),
                      ),
                      child: const Icon(
                        Icons.analytics,
                        color: Colors.white,
                        size: 40,
                      ),
                    ),
                  ),
                  Positioned(
                    top: 160,
                    right: 40,
                    child: Container(
                      width: 60,
                      height: 60,
                      decoration: BoxDecoration(
                        color: Colors.white.withOpacity(0.2),
                        borderRadius: BorderRadius.circular(12),
                      ),
                      child: const Icon(
                        Icons.security,
                        color: Colors.white,
                        size: 30,
                      ),
                    ),
                  ),
                  Positioned(
                    bottom: 80,
                    left: 60,
                    child: Container(
                      width: 100,
                      height: 100,
                      decoration: BoxDecoration(
                        color: Colors.white.withOpacity(0.2),
                        borderRadius: BorderRadius.circular(20),
                      ),
                      child: const Icon(
                        Icons.cloud_done,
                        color: Colors.white,
                        size: 50,
                      ),
                    ),
                  ),
                  const Center(
                    child: Icon(
                      Icons.rocket_launch,
                      color: Colors.white,
                      size: 120,
                    ),
                  ),
                ],
              ),
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildStatItem(String number, String label) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          number,
          style: TextStyle(
            fontSize: 32,
            fontWeight: FontWeight.bold,
            color: const Color(0xFF2563EB),
          ),
        ),
        Text(
          label,
          style: TextStyle(
            fontSize: 14,
            color: Colors.grey[600],
            fontWeight: FontWeight.w500,
          ),
        ),
      ],
    );
  }

  Widget _buildFeaturesSection() {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 24, vertical: 80),
      color: Colors.grey[50],
      child: Column(
        children: [
          Column(
            children: [
              Text(
                'Why Choose GrandeTech?',
                style: TextStyle(
                  fontSize: 36,
                  fontWeight: FontWeight.bold,
                  color: Colors.grey[800],
                ),
              ),
              const SizedBox(height: 16),
              Text(
                'Discover the features that make us the leading choice for modern businesses',
                style: TextStyle(
                  fontSize: 18,
                  color: Colors.grey[600],
                ),
                textAlign: TextAlign.center,
              ),
            ],
          ),
          const SizedBox(height: 64),
          Row(
            children: [
              Expanded(
                child: FeatureCard(
                  icon: Icons.rocket_launch,
                  title: 'Lightning Fast',
                  description: 'Built with cutting-edge technology for optimal performance and speed.',
                  color: const Color(0xFF2563EB),
                ),
              ),
              const SizedBox(width: 24),
              Expanded(
                child: FeatureCard(
                  icon: Icons.security,
                  title: 'Enterprise Security',
                  description: 'Bank-level security protocols to keep your data safe and protected.',
                  color: const Color(0xFF059669),
                ),
              ),
              const SizedBox(width: 24),
              Expanded(
                child: FeatureCard(
                  icon: Icons.analytics,
                  title: 'Advanced Analytics',
                  description: 'Powerful insights and analytics to drive data-driven decisions.',
                  color: const Color(0xFFDC2626),
                ),
              ),
            ],
          ),
          const SizedBox(height: 32),
          Row(
            children: [
              Expanded(
                child: FeatureCard(
                  icon: Icons.support_agent,
                  title: '24/7 Support',
                  description: 'Round-the-clock customer support to help you succeed.',
                  color: const Color(0xFF7C3AED),
                ),
              ),
              const SizedBox(width: 24),
              Expanded(
                child: FeatureCard(
                  icon: Icons.cloud_done,
                  title: 'Cloud Native',
                  description: 'Built for the cloud with seamless scalability and reliability.',
                  color: const Color(0xFFEA580C),
                ),
              ),
              const SizedBox(width: 24),
              Expanded(
                child: FeatureCard(
                  icon: Icons.devices,
                  title: 'Cross Platform',
                  description: 'Works seamlessly across all devices and platforms.',
                  color: const Color(0xFFDB2777),
                ),
              ),
            ],
          ),
        ],
      ),
    );
  }

  Widget _buildAboutSection() {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 24, vertical: 80),
      child: Row(
        children: [
          Expanded(
            flex: 1,
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  'About GrandeTech',
                  style: TextStyle(
                    fontSize: 36,
                    fontWeight: FontWeight.bold,
                    color: Colors.grey[800],
                  ),
                ),
                const SizedBox(height: 24),
                Text(
                  'We are a team of passionate innovators dedicated to transforming businesses through technology. Our mission is to provide cutting-edge solutions that drive growth, efficiency, and success.',
                  style: TextStyle(
                    fontSize: 18,
                    color: Colors.grey[600],
                    height: 1.6,
                  ),
                ),
                const SizedBox(height: 32),
                Row(
                  children: [
                    _buildAboutStat('5+', 'Years Experience'),
                    const SizedBox(width: 48),
                    _buildAboutStat('50+', 'Team Members'),
                  ],
                ),
                const SizedBox(height: 32),
                CTAButton(
                  text: 'Learn More',
                  onPressed: () {},
                  isPrimary: false,
                ),
              ],
            ),
          ),
          const SizedBox(width: 64),
          Expanded(
            flex: 1,
            child: Container(
              height: 400,
              decoration: BoxDecoration(
                borderRadius: BorderRadius.circular(20),
                image: const DecorationImage(
                  image: NetworkImage(
                    'https://images.unsplash.com/photo-1522071820081-009f0129c71c?ixlib=rb-4.0.3&ixid=M3wxMjA3fDB8MHxwaG90by1wYWdlfHx8fGVufDB8fHx8fA%3D%3D&auto=format&fit=crop&w=2070&q=80',
                  ),
                  fit: BoxFit.cover,
                ),
              ),
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildAboutStat(String number, String label) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          number,
          style: TextStyle(
            fontSize: 28,
            fontWeight: FontWeight.bold,
            color: const Color(0xFF2563EB),
          ),
        ),
        Text(
          label,
          style: TextStyle(
            fontSize: 14,
            color: Colors.grey[600],
            fontWeight: FontWeight.w500,
          ),
        ),
      ],
    );
  }

  Widget _buildTestimonialsSection() {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 24, vertical: 80),
      color: Colors.grey[50],
      child: Column(
        children: [
          Column(
            children: [
              Text(
                'What Our Customers Say',
                style: TextStyle(
                  fontSize: 36,
                  fontWeight: FontWeight.bold,
                  color: Colors.grey[800],
                ),
              ),
              const SizedBox(height: 16),
              Text(
                'Don\'t just take our word for it - hear from our satisfied customers',
                style: TextStyle(
                  fontSize: 18,
                  color: Colors.grey[600],
                ),
                textAlign: TextAlign.center,
              ),
            ],
          ),
          const SizedBox(height: 64),
          Row(
            children: [
              Expanded(
                child: TestimonialCard(
                  name: 'Sarah Johnson',
                  role: 'CEO, TechCorp',
                  content: 'GrandeTech has transformed our business operations. The platform is intuitive, powerful, and the support team is exceptional.',
                  rating: 5,
                ),
              ),
              const SizedBox(width: 24),
              Expanded(
                child: TestimonialCard(
                  name: 'Michael Chen',
                  role: 'CTO, InnovateLab',
                  content: 'The analytics capabilities are game-changing. We\'ve seen a 40% improvement in our decision-making process.',
                  rating: 5,
                ),
              ),
              const SizedBox(width: 24),
              Expanded(
                child: TestimonialCard(
                  name: 'Emily Rodriguez',
                  role: 'Product Manager, StartupXYZ',
                  content: 'Reliable, fast, and secure. GrandeTech has exceeded all our expectations and helped us scale rapidly.',
                  rating: 5,
                ),
              ),
            ],
          ),
        ],
      ),
    );
  }

  Widget _buildContactSection() {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 24, vertical: 80),
      child: Column(
        children: [
          Column(
            children: [
              Text(
                'Ready to Get Started?',
                style: TextStyle(
                  fontSize: 36,
                  fontWeight: FontWeight.bold,
                  color: Colors.grey[800],
                ),
              ),
              const SizedBox(height: 16),
              Text(
                'Join thousands of businesses already using GrandeTech to transform their operations',
                style: TextStyle(
                  fontSize: 18,
                  color: Colors.grey[600],
                ),
                textAlign: TextAlign.center,
              ),
            ],
          ),
          const SizedBox(height: 48),
          CTAButton(
            text: 'Start Your Free Trial',
            onPressed: () {},
            isPrimary: true,
          ),
          const SizedBox(height: 24),
          Text(
            'No credit card required • 14-day free trial • Cancel anytime',
            style: TextStyle(
              fontSize: 14,
              color: Colors.grey[500],
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildFooter() {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 24, vertical: 40),
      color: Colors.grey[900],
      child: Column(
        children: [
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Row(
                children: [
                  Container(
                    width: 40,
                    height: 40,
                    decoration: BoxDecoration(
                      gradient: const LinearGradient(
                        colors: [Color(0xFF2563EB), Color(0xFF1D4ED8)],
                      ),
                      borderRadius: BorderRadius.circular(8),
                    ),
                    child: const Icon(
                      Icons.rocket_launch,
                      color: Colors.white,
                      size: 24,
                    ),
                  ),
                  const SizedBox(width: 12),
                  const Text(
                    'GrandeTech',
                    style: TextStyle(
                      fontSize: 24,
                      fontWeight: FontWeight.bold,
                      color: Colors.white,
                    ),
                  ),
                ],
              ),
              Row(
                children: [
                  _buildFooterLink('Privacy Policy'),
                  _buildFooterLink('Terms of Service'),
                  _buildFooterLink('Contact'),
                ],
              ),
            ],
          ),
          const SizedBox(height: 32),
          const Divider(color: Colors.grey),
          const SizedBox(height: 16),
          Text(
            '© 2024 GrandeTech. All rights reserved.',
            style: TextStyle(
              fontSize: 14,
              color: Colors.grey[400],
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildFooterLink(String text) {
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 16),
      child: TextButton(
        onPressed: () {},
        child: Text(
          text,
          style: const TextStyle(
            color: Colors.grey,
            fontWeight: FontWeight.w500,
          ),
        ),
      ),
    );
  }
} 