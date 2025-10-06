import 'package:flutter/material.dart';
import '../constants/app_constants.dart';
import '../widgets/animated_background.dart';

class SplashScreen extends StatefulWidget {
  const SplashScreen({super.key});

  @override
  State<SplashScreen> createState() => _SplashScreenState();
}

class _SplashScreenState extends State<SplashScreen>
    with TickerProviderStateMixin {
  late AnimationController _logoController;
  late AnimationController _sloganController;
  
  late Animation<double> _logoScaleAnimation;
  late Animation<double> _logoOpacityAnimation;
  late Animation<double> _sloganOpacityAnimation;

  @override
  void initState() {
    super.initState();
    _initializeAnimations();
    _startAnimations();
  }

  void _initializeAnimations() {
    _logoController = AnimationController(
      duration: const Duration(milliseconds: 1500),
      vsync: this,
    );
    
    _sloganController = AnimationController(
      duration: const Duration(milliseconds: 1000),
      vsync: this,
    );
    
    // No background animation needed for solid background

    _logoScaleAnimation = Tween<double>(
      begin: 0.0,
      end: 1.0,
    ).animate(CurvedAnimation(
      parent: _logoController,
      curve: Curves.elasticOut,
    ));

    _logoOpacityAnimation = Tween<double>(
      begin: 0.0,
      end: 1.0,
    ).animate(CurvedAnimation(
      parent: _logoController,
      curve: const Interval(0.0, 0.8),
    ));

    _sloganOpacityAnimation = Tween<double>(
      begin: 0.0,
      end: 1.0,
    ).animate(CurvedAnimation(
      parent: _sloganController,
      curve: Curves.easeInOut,
    ));

  }

  void _startAnimations() async {
    // Start logo animation after a short delay
    await Future.delayed(const Duration(milliseconds: 300));
    _logoController.forward();
    
    // Start slogan animation after logo starts
    await Future.delayed(const Duration(milliseconds: 800));
    _sloganController.forward();
    
    // Navigate to auth screen after animations complete
    await Future.delayed(const Duration(milliseconds: 2000));
    if (mounted) {
      Navigator.of(context).pushReplacementNamed('/auth');
    }
  }

  @override
  void dispose() {
    _logoController.dispose();
    _sloganController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,
      body: AnimatedBackground(
        type: AnimationType.particles,
        primaryColor: AppColors.primary,
        secondaryColor: AppColors.secondary,
        particleCount: 20,
        animationSpeed: 0.6,
        child: AnimatedBuilder(
          animation: Listenable.merge([
            _logoController,
            _sloganController,
          ]),
          builder: (context, child) {
            return Container(
              color: Colors.transparent,
            child: SafeArea(
              child: Column(
                children: [
                    Expanded(
                      child: Center(
                        child: Column(
                          mainAxisAlignment: MainAxisAlignment.center,
                          children: [
                            // Logo Animation
                            AnimatedBuilder(
                              animation: _logoController,
                              builder: (context, child) {
                                return Transform.scale(
                                  scale: _logoScaleAnimation.value,
                                  child: Opacity(
                                    opacity: _logoOpacityAnimation.value,
                                    child: Container(
                                      width: 120,
                                      height: 120,
                                      decoration: BoxDecoration(
                                        color: AppColors.primary,
                                        borderRadius: BorderRadius.circular(30),
                                        boxShadow: [
                                          BoxShadow(
                                            color: AppColors.primary.withOpacity(0.3),
                                            blurRadius: 20,
                                            offset: const Offset(0, 10),
                                          ),
                                        ],
                                      ),
                                      child: const Icon(
                                        Icons.language,
                                        size: 60,
                                        color: Colors.white,
                                      ),
                                    ),
                                  ),
                                );
                              },
                            ),
                            
                            const SizedBox(height: AppSizes.paddingXL),
                            
                            // App Name Animation
                            AnimatedBuilder(
                              animation: _logoController,
                              builder: (context, child) {
                                return Opacity(
                                  opacity: _logoOpacityAnimation.value,
                                    child: Text(
                                      AppStrings.appName,
                                      style: AppTextStyles.heading1.copyWith(
                                        color: AppColors.textPrimary,
                                        fontWeight: FontWeight.bold,
                                        letterSpacing: 0.5,
                                      ),
                                    ),
                                );
                              },
                            ),
                            
                            const SizedBox(height: AppSizes.paddingM),
                            
                            // Slogan Animation
                            AnimatedBuilder(
                              animation: _sloganController,
                              builder: (context, child) {
                                return Opacity(
                                  opacity: _sloganOpacityAnimation.value,
                                  child: Padding(
                                    padding: const EdgeInsets.symmetric(
                                      horizontal: AppSizes.paddingXL,
                                    ),
                                    child: Text(
                                      AppStrings.appSlogan,
                                      style: AppTextStyles.bodyLarge.copyWith(
                                        color: AppColors.textSecondary,
                                        fontWeight: FontWeight.w500,
                                      ),
                                      textAlign: TextAlign.center,
                                    ),
                                  ),
                                );
                              },
                            ),
                            
                            const SizedBox(height: AppSizes.paddingS),
                            
                            // Tagline Animation
                            AnimatedBuilder(
                              animation: _sloganController,
                              builder: (context, child) {
                                return Opacity(
                                  opacity: _sloganOpacityAnimation.value * 0.8,
                                  child: Padding(
                                    padding: const EdgeInsets.symmetric(
                                      horizontal: AppSizes.paddingXL,
                                    ),
                                    child: Text(
                                      AppStrings.appTagline,
                                      style: AppTextStyles.bodyMedium.copyWith(
                                        color: AppColors.textTertiary,
                                      ),
                                      textAlign: TextAlign.center,
                                    ),
                                  ),
                                );
                              },
                            ),
                          ],
                        ),
                      ),
                    ),
                    
                    // Loading indicator
                    Padding(
                      padding: const EdgeInsets.only(bottom: AppSizes.paddingXL),
                      child: AnimatedBuilder(
                        animation: _sloganController,
                        builder: (context, child) {
                          return Opacity(
                            opacity: _sloganOpacityAnimation.value,
                            child: const SizedBox(
                              width: 30,
                              height: 30,
                              child: CircularProgressIndicator(
                                valueColor: AlwaysStoppedAnimation<Color>(AppColors.primary),
                                strokeWidth: 3,
                              ),
                            ),
                          );
                        },
                      ),
                    ),
                ],
              ),
            ),
          );
          },
        ),
      ),
    );
  }
}
