import 'package:flutter/material.dart';
import '../constants/app_constants.dart';
import '../widgets/widgets.dart';

class BackgroundDemoScreen extends StatefulWidget {
  const BackgroundDemoScreen({super.key});

  @override
  State<BackgroundDemoScreen> createState() => _BackgroundDemoScreenState();
}

class _BackgroundDemoScreenState extends State<BackgroundDemoScreen> {
  AnimationType _selectedType = AnimationType.particles;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Animated Backgrounds Demo'),
        backgroundColor: Colors.white.withOpacity(0.9),
      ),
      body: Column(
        children: [
          // Background Type Selector
          Container(
            padding: const EdgeInsets.all(AppSizes.paddingM),
            child: Row(
              children: [
                Expanded(
                  child: _buildTypeButton(AnimationType.particles, 'Particles'),
                ),
                const SizedBox(width: AppSizes.paddingS),
                Expanded(
                  child: _buildTypeButton(AnimationType.geometric, 'Geometric'),
                ),
                const SizedBox(width: AppSizes.paddingS),
                Expanded(
                  child: _buildTypeButton(AnimationType.waves, 'Waves'),
                ),
                const SizedBox(width: AppSizes.paddingS),
                Expanded(
                  child: _buildTypeButton(AnimationType.combined, 'Combined'),
                ),
              ],
            ),
          ),
          
          // Animated Background Demo
          Expanded(
            child: AnimatedBackground(
              type: _selectedType,
              primaryColor: AppColors.primary,
              secondaryColor: AppColors.secondary,
              particleCount: 40,
              animationSpeed: 1.0,
              child: Container(
                padding: const EdgeInsets.all(AppSizes.paddingL),
                child: Column(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    Container(
                      padding: const EdgeInsets.all(AppSizes.paddingXL),
                      decoration: BoxDecoration(
                        color: Colors.white.withOpacity(0.95),
                        borderRadius: BorderRadius.circular(AppSizes.radiusL),
                        boxShadow: [
                          BoxShadow(
                            color: Colors.black.withOpacity(0.1),
                            blurRadius: 20,
                            offset: const Offset(0, 10),
                          ),
                        ],
                      ),
                      child: Column(
                        children: [
                          Icon(
                            Icons.auto_awesome,
                            size: 64,
                            color: AppColors.primary,
                          ),
                          const SizedBox(height: AppSizes.paddingM),
                          Text(
                            'Amazing Animated Background',
                            style: AppTextStyles.heading2.copyWith(
                              color: AppColors.textPrimary,
                              fontWeight: FontWeight.bold,
                            ),
                            textAlign: TextAlign.center,
                          ),
                          const SizedBox(height: AppSizes.paddingS),
                          Text(
                            'This background uses ${_selectedType.name} animation without gradients!',
                            style: AppTextStyles.bodyMedium.copyWith(
                              color: AppColors.textSecondary,
                            ),
                            textAlign: TextAlign.center,
                          ),
                          const SizedBox(height: AppSizes.paddingL),
                          ElevatedButton.icon(
                            onPressed: () {
                              Navigator.of(context).pop();
                            },
                            icon: const Icon(Icons.arrow_back),
                            label: const Text('Back to App'),
                            style: ElevatedButton.styleFrom(
                              backgroundColor: AppColors.primary,
                              foregroundColor: Colors.white,
                            ),
                          ),
                        ],
                      ),
                    ),
                  ],
                ),
              ),
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildTypeButton(AnimationType type, String label) {
    final isSelected = _selectedType == type;
    
    return GestureDetector(
      onTap: () {
        setState(() {
          _selectedType = type;
        });
      },
      child: AnimatedContainer(
        duration: const Duration(milliseconds: 200),
        padding: const EdgeInsets.symmetric(
          horizontal: AppSizes.paddingM,
          vertical: AppSizes.paddingS,
        ),
        decoration: BoxDecoration(
          color: isSelected 
              ? AppColors.primary 
              : Colors.white.withOpacity(0.8),
          borderRadius: BorderRadius.circular(AppSizes.radiusM),
          border: Border.all(
            color: isSelected 
                ? AppColors.primary 
                : AppColors.textTertiary.withOpacity(0.3),
          ),
        ),
        child: Text(
          label,
          style: AppTextStyles.bodySmall.copyWith(
            color: isSelected 
                ? Colors.white 
                : AppColors.textSecondary,
            fontWeight: isSelected ? FontWeight.w600 : FontWeight.normal,
          ),
          textAlign: TextAlign.center,
        ),
      ),
    );
  }
}
