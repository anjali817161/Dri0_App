import 'package:dri0_app/app/modules/auth/login/user_login_view.dart';
import 'package:dri0_app/app/theme/app_theme.dart';
import 'package:dri0_app/app/vendor/login/vendor_login_view.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:flutter_animate/flutter_animate.dart';

class LoginSelectionView extends StatelessWidget {
  const LoginSelectionView({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.black,
      body: Stack(
        children: [
          /// Animated Background
          Positioned.fill(
            child: Container(
              decoration: BoxDecoration(
                gradient: LinearGradient(
                  begin: Alignment.topCenter,
                  end: Alignment.bottomCenter,
                  colors: [
                    AppColors.black,
                    AppColors.black.withOpacity(0.9),
                    AppColors.black,
                  ],
                  stops: const [0, 0.5, 1],
                ),
              ),
            ),
          ),

          /// Floating Particles
          Positioned(
            top: 100,
            left: 50,
            child: Container(
              width: 100,
              height: 100,
              decoration: BoxDecoration(
                shape: BoxShape.circle,
                color: AppColors.gold.withOpacity(0.05),
              ),
            ),
          ).animate(
            onPlay: (controller) => controller.repeat(reverse: true),
          ).scale(
            duration: 4000.ms,
            begin: const Offset(1, 1),
            end: const Offset(1.3, 1.3),
          ),
          Positioned(
            bottom: 200,
            right: 80,
            child: Container(
              width: 80,
              height: 80,
              decoration: BoxDecoration(
                shape: BoxShape.circle,
                color: AppColors.gold.withOpacity(0.03),
              ),
            ),
          ).animate(
            onPlay: (controller) => controller.repeat(reverse: true),
          ).scale(
            duration: 3000.ms,
            begin: const Offset(1, 1),
            end: const Offset(1.4, 1.4),
          ),

          /// Main Content
          SafeArea(
            child: Padding(
              padding: const EdgeInsets.all(24),
              child: Column(
                children: [
                  /// Logo/Title Section
                  Expanded(
                    child: Column(
                      mainAxisAlignment: MainAxisAlignment.center,
                      children: [
                        Container(
                          width: 100,
                          height: 100,
                          decoration: BoxDecoration(
                            shape: BoxShape.circle,
                            gradient: LinearGradient(
                              begin: Alignment.topLeft,
                              end: Alignment.bottomRight,
                              colors: [
                                AppColors.gold.withOpacity(0.3),
                                AppColors.gold,
                              ],
                            ),
                            boxShadow: [
                              BoxShadow(
                                color: AppColors.gold.withOpacity(0.3),
                                blurRadius: 20,
                                spreadRadius: 5,
                              ),
                            ],
                          ),
                          child: const Icon(
                            Icons.cleaning_services,
                            size: 50,
                            color: AppColors.black,
                          ),
                        ).animate()
                          .scale(
                            duration: 800.ms,
                            curve: Curves.elasticOut,
                          )
                          .rotate(
                            duration: 2000.ms,
                            begin: -0.1,
                            end: 0.1,
                          ),

                        const SizedBox(height: 30),

                        Text(
                          "Dri0",
                          style: TextStyle(
                            fontSize: 48,
                            fontWeight: FontWeight.bold,
                            color: AppColors.gold,
                            letterSpacing: 2,
                            shadows: [
                              Shadow(
                                color: AppColors.gold.withOpacity(0.3),
                                blurRadius: 10,
                                offset: const Offset(0, 2),
                              ),
                            ],
                          ),
                        ).animate().fadeIn(delay: 300.ms).slideY(
                          begin: 0.1,
                          duration: 500.ms,
                        ),

                        const SizedBox(height: 8),

                        Text(
                          "Premium Cleaning Services",
                          style: TextStyle(
                            fontSize: 16,
                            color: AppColors.grey,
                            letterSpacing: 1.5,
                          ),
                        ).animate().fadeIn(delay: 500.ms),
                      ],
                    ),
                  ),

                  /// Selection Cards
                  Column(
                    children: [
                      Text(
                        "Continue as",
                        style: TextStyle(
                          fontSize: 18,
                          color: AppColors.grey,
                          fontWeight: FontWeight.w500,
                        ),
                      ).animate().fadeIn(delay: 600.ms),

                      const SizedBox(height: 30),

                      /// User Card
                      _ModernLoginCard(
                        icon: Icons.person_outline_rounded,
                        title: "User Login",
                        subtitle: "Order cleaning services",
                        accentColor: Colors.blue,
                        isFirst: true,
                        onTap: () {
                          Get.to(() => const UserLoginView(),
                            transition: Transition.cupertino,
                            duration: 400.ms,
                          );
                        },
                      ).animate()
                        .fadeIn(delay: 700.ms)
                        .slideX(
                          begin: -0.1,
                          duration: 500.ms,
                        ),

                      const SizedBox(height: 20),

                      /// Vendor Card
                      _ModernLoginCard(
                        icon: Icons.store_mall_directory_rounded,
                        title: "Vendor Login",
                        subtitle: "Manage your cleaning business",
                        accentColor: Colors.orange,
                        isFirst: false,
                        onTap: () {
                          Get.to(() => const VendorLoginView(),
                            transition: Transition.cupertino,
                            duration: 400.ms,
                          );
                        },
                      ).animate()
                        .fadeIn(delay: 800.ms)
                        .slideX(
                          begin: -0.1,
                          duration: 500.ms,
                        ),
                    ],
                  ),

                  /// Footer
                  Padding(
                    padding: const EdgeInsets.only(top: 40, bottom: 20),
                    child: Column(
                      children: [
                        Text(
                          "By continuing, you agree to our",
                          style: TextStyle(
                            fontSize: 12,
                            color: AppColors.grey.withOpacity(0.7),
                          ),
                        ),
                        Row(
                          mainAxisAlignment: MainAxisAlignment.center,
                          children: [
                            TextButton(
                              onPressed: () {},
                              child: Text(
                                "Terms",
                                style: TextStyle(
                                  color: AppColors.gold,
                                  fontSize: 12,
                                ),
                              ),
                            ),
                            Text(
                              " • ",
                              style: TextStyle(
                                color: AppColors.grey,
                                fontSize: 12,
                              ),
                            ),
                            TextButton(
                              onPressed: () {},
                              child: Text(
                                "Privacy",
                                style: TextStyle(
                                  color: AppColors.gold,
                                  fontSize: 12,
                                ),
                              ),
                            ),
                          ],
                        ),
                      ],
                    ).animate().fadeIn(delay: 900.ms),
                  ),
                ],
              ),
            ),
          ),
        ],
      ),
    );
  }
}

class _ModernLoginCard extends StatefulWidget {
  final IconData icon;
  final String title;
  final String subtitle;
  final Color accentColor;
  final bool isFirst;
  final VoidCallback onTap;

  const _ModernLoginCard({
    required this.icon,
    required this.title,
    required this.subtitle,
    required this.accentColor,
    required this.isFirst,
    required this.onTap,
  });

  @override
  State<_ModernLoginCard> createState() => _ModernLoginCardState();
}

class _ModernLoginCardState extends State<_ModernLoginCard> {
  bool _isPressed = false;

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTapDown: (_) => setState(() => _isPressed = true),
      onTapUp: (_) => setState(() => _isPressed = false),
      onTapCancel: () => setState(() => _isPressed = false),
      onTap: widget.onTap,
      child: AnimatedContainer(
        duration: 200.ms,
        transform: Matrix4.identity()..scale(_isPressed ? 0.98 : 1.0),
        height: 100,
        decoration: BoxDecoration(
          borderRadius: BorderRadius.circular(20),
          gradient: LinearGradient(
            begin: Alignment.topLeft,
            end: Alignment.bottomRight,
            colors: [
              widget.accentColor.withOpacity(0.15),
              AppColors.black.withOpacity(0.8),
            ],
          ),
          border: Border.all(
            color: widget.accentColor.withOpacity(0.3),
            width: 1,
          ),
          boxShadow: [
            BoxShadow(
              color: widget.accentColor.withOpacity(0.1),
              blurRadius: 10,
              offset: const Offset(0, 4),
            ),
            BoxShadow(
              color: AppColors.black.withOpacity(0.5),
              blurRadius: 20,
              offset: const Offset(0, 10),
            ),
          ],
        ),
        child: Stack(
          children: [
            /// Background Pattern
            Positioned(
              right: 20,
              top: 20,
              child: Opacity(
                opacity: 0.05,
                child: Icon(
                  widget.icon,
                  size: 60,
                  color: widget.accentColor,
                ),
              ),
            ),

            /// Content
            Padding(
              padding: const EdgeInsets.symmetric(horizontal: 24),
              child: Row(
                children: [
                  /// Icon Container
                  Container(
                    width: 56,
                    height: 56,
                    decoration: BoxDecoration(
                      shape: BoxShape.circle,
                      gradient: LinearGradient(
                        begin: Alignment.topLeft,
                        end: Alignment.bottomRight,
                        colors: [
                          widget.accentColor.withOpacity(0.3),
                          widget.accentColor.withOpacity(0.1),
                        ],
                      ),
                      border: Border.all(
                        color: widget.accentColor.withOpacity(0.5),
                        width: 1.5,
                      ),
                    ),
                    child: Icon(
                      widget.icon,
                      color: widget.accentColor,
                      size: 28,
                    ),
                  ),
                  const SizedBox(width: 20),

                  /// Text Content
                  Expanded(
                    child: Column(
                      mainAxisAlignment: MainAxisAlignment.center,
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(
                          widget.title,
                          style: TextStyle(
                            fontSize: 18,
                            fontWeight: FontWeight.bold,
                            color: AppColors.white,
                          ),
                        ),
                        const SizedBox(height: 4),
                        Text(
                          widget.subtitle,
                          style: TextStyle(
                            fontSize: 14,
                            color: AppColors.grey,
                          ),
                        ),
                      ],
                    ),
                  ),

                  /// Arrow
                  Container(
                    width: 36,
                    height: 36,
                    decoration: BoxDecoration(
                      shape: BoxShape.circle,
                      color: widget.accentColor.withOpacity(0.2),
                    ),
                    child: Icon(
                      Icons.arrow_forward_rounded,
                      size: 18,
                      color: widget.accentColor,
                    ),
                  ),
                ],
              ),
            ),

            /// Hover Overlay
            if (_isPressed)
              Positioned.fill(
                child: Container(
                  decoration: BoxDecoration(
                    borderRadius: BorderRadius.circular(20),
                    color: widget.accentColor.withOpacity(0.05),
                  ),
                ),
              ),
          ],
        ),
      ),
    );
  }
}