import 'package:flutter/material.dart';
import '../constants/app_constants.dart';
import '../widgets/animated_background.dart';

class FiltresSwipeScreen extends StatefulWidget {
  const FiltresSwipeScreen({super.key});

  @override
  State<FiltresSwipeScreen> createState() => _FiltresSwipeScreenState();
}

class _FiltresSwipeScreenState extends State<FiltresSwipeScreen> {
  int _selectedTab = 0; // 0 = Basic Filters, 1 = Plus Filters
  
  // Basic Filters State
  String _selectedGender = 'All genders';
  RangeValues _ageRange = const RangeValues(18, 80);
  double _distance = 50.0; // Max distance
  String _selectedVibe = 'All vibes';
  String _selectedLanguage = 'My learning language';
  
  // Plus Filters State
  String _selectedCountry = 'All countries';
  String _selectedVerifiedUsers = 'All users';
  String _selectedAstrologicalSign = 'All signs';

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,
      body: AnimatedBackground(
        type: AnimationType.geometric,
        primaryColor: AppColors.primary,
        secondaryColor: AppColors.secondary,
        particleCount: 0,
        animationSpeed: 0.6,
        child: Scaffold(
          appBar: AppBar(
        backgroundColor: AppColors.surface,
        elevation: 0,
        scrolledUnderElevation: 0,
        toolbarHeight: 56,
        shape: const Border(
          bottom: BorderSide(color: AppColors.textTertiary, width: 0.5),
        ),
        leading: IconButton(
          onPressed: () => Navigator.of(context).pop(),
          icon: const Icon(Icons.close, color: AppColors.textPrimary),
        ),
        title: Text(
          'Swipe Filters',
          style: AppTextStyles.heading3.copyWith(
            color: AppColors.textPrimary,
            fontWeight: FontWeight.bold,
          ),
        ),
        centerTitle: true,
        actions: [
          IconButton(
            onPressed: _resetFilters,
            icon: const Icon(Icons.refresh, color: AppColors.textPrimary),
          ),
        ],
        ),
        body: Column(
        children: [
          // Tab Selector
          _buildTabSelector(),
          
          // Content
          Expanded(
            child: _selectedTab == 0 ? _buildBasicFilters() : _buildPlusFilters(),
          ),
          
          // Bottom Button
          _buildBottomButton(),
        ],
        ),
        ),
      ),
    );
  }

  Widget _buildTabSelector() {
    return Container(
      margin: const EdgeInsets.all(16),
      padding: const EdgeInsets.all(6),
      decoration: BoxDecoration(
        color: AppColors.surface,
        borderRadius: BorderRadius.circular(28),
        border: Border.all(color: AppColors.textTertiary.withOpacity(0.6)),
        boxShadow: [
          BoxShadow(
            color: Colors.black.withOpacity(0.06),
            blurRadius: 12,
            offset: const Offset(0, 6),
          ),
        ],
      ),
      child: Row(
        children: [
          Expanded(
            child: GestureDetector(
              onTap: () => setState(() => _selectedTab = 0),
              child: AnimatedContainer(
                duration: const Duration(milliseconds: 200),
                curve: Curves.easeOut,
                padding: const EdgeInsets.symmetric(vertical: 12),
                decoration: BoxDecoration(
                  color: _selectedTab == 0 ? AppColors.primary : Colors.transparent,
                  borderRadius: BorderRadius.circular(22),
                  boxShadow: _selectedTab == 0
                      ? [
                          BoxShadow(
                            color: AppColors.primary.withOpacity(0.35),
                            blurRadius: 10,
                            offset: const Offset(0, 6),
                          ),
                        ]
                      : null,
                ),
                child: Text(
                  'Basic Filters',
                  textAlign: TextAlign.center,
                  style: AppTextStyles.bodyMedium.copyWith(
                    color: _selectedTab == 0 ? Colors.white : AppColors.textSecondary,
                    fontWeight: FontWeight.w700,
                  ),
                ),
              ),
            ),
          ),
          Expanded(
            child: GestureDetector(
              onTap: () => setState(() => _selectedTab = 1),
              child: AnimatedContainer(
                duration: const Duration(milliseconds: 200),
                curve: Curves.easeOut,
                padding: const EdgeInsets.symmetric(vertical: 12),
                decoration: BoxDecoration(
                  color: _selectedTab == 1 ? AppColors.primary : Colors.transparent,
                  borderRadius: BorderRadius.circular(22),
                  boxShadow: _selectedTab == 1
                      ? [
                          BoxShadow(
                            color: AppColors.primary.withOpacity(0.35),
                            blurRadius: 10,
                            offset: const Offset(0, 6),
                          ),
                        ]
                      : null,
                ),
                child: Text(
                  'Plus Filters',
                  textAlign: TextAlign.center,
                  style: AppTextStyles.bodyMedium.copyWith(
                    color: _selectedTab == 1 ? AppColors.textPrimary : AppColors.textSecondary,
                    fontWeight: FontWeight.w700,
                  ),
                ),
              ),
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildBasicFilters() {
    return SingleChildScrollView(
      padding: const EdgeInsets.all(16),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          // Gender Filter
          _buildFilterSection(
            title: 'Their gender',
            child: _buildDropdownButton(
              value: _selectedGender,
              onChanged: (value) => setState(() => _selectedGender = value!),
              items: [
                'All genders',
                'Female',
                'Male',
                'Non-binary',
              ],
            ),
          ),
          
          const SizedBox(height: 24),
          
          // Age Filter
          _buildFilterSection(
            title: 'Their age',
            child: Column(
              children: [
                Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    Text(
                      '${_ageRange.start.round()} - ${_ageRange.end.round()}',
                      style: AppTextStyles.bodyLarge.copyWith(
                        color: AppColors.textPrimary,
                        fontWeight: FontWeight.w600,
                      ),
                    ),
                  ],
                ),
                const SizedBox(height: 12),
                SliderTheme(
                  data: SliderTheme.of(context).copyWith(
                    trackHeight: 4,
                    activeTrackColor: AppColors.primary,
                    inactiveTrackColor: Colors.grey[700],
                    thumbColor: AppColors.primary,
                    rangeThumbShape: const RoundRangeSliderThumbShape(enabledThumbRadius: 10),
                    overlayShape: SliderComponentShape.noOverlay,
                  ),
                  child: RangeSlider(
                    values: _ageRange,
                    min: 18,
                    max: 80,
                    divisions: 62,
                    onChanged: (values) => setState(() => _ageRange = values),
                  ),
                ),
              ],
            ),
          ),
          
          const SizedBox(height: 24),
          
          // Distance Filter
          _buildFilterSection(
            title: 'Distance from them',
            child: Column(
              children: [
                Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    Text(
                      _distance == 50.0 ? 'unlimited' : '${_distance.round()} km',
                      style: AppTextStyles.bodyLarge.copyWith(
                        color: AppColors.textPrimary,
                        fontWeight: FontWeight.w600,
                      ),
                    ),
                  ],
                ),
                const SizedBox(height: 12),
                SliderTheme(
                  data: SliderTheme.of(context).copyWith(
                    trackHeight: 4,
                    activeTrackColor: AppColors.primary,
                    inactiveTrackColor: Colors.grey[700],
                    thumbColor: AppColors.primary,
                    overlayShape: SliderComponentShape.noOverlay,
                  ),
                  child: Slider(
                    value: _distance,
                    min: 1.0,
                    max: 50.0,
                    divisions: 49,
                    onChanged: (value) => setState(() => _distance = value),
                  ),
                ),
              ],
            ),
          ),
          
          const SizedBox(height: 24),
          
          // Vibe Filter
          _buildFilterSection(
            title: 'Their vibe',
            child: _buildDropdownButton(
              value: _selectedVibe,
              onChanged: (value) => setState(() => _selectedVibe = value!),
              items: [
                'All vibes',
                'Adventure',
                'Creative',
                'Sporty',
                'Intellectual',
                'Romantic',
              ],
            ),
          ),
          
          const SizedBox(height: 24),
          
          // Language Filter
          _buildFilterSection(
            title: 'Their languages',
            child: _buildDropdownButton(
              value: _selectedLanguage,
              onChanged: (value) => setState(() => _selectedLanguage = value!),
              items: [
                'My learning language',
                'French',
                'English',
                'Spanish',
                'Italian',
                'German',
                'Arabic',
                'Chinese',
              ],
              icon: const Text('🌍', style: TextStyle(fontSize: 16)),
            ),
          ),
          
          const SizedBox(height: 24),
          
          // What they're learning
          _buildFilterSection(
            title: 'What they are learning',
            child: _buildDropdownButton(
              value: 'All languages',
              onChanged: (value) {},
              items: [
                'All languages',
                'French',
                'English',
                'Spanish',
                'Italian',
                'German',
                'Arabic',
                'Chinese',
              ],
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildPlusFilters() {
    return SingleChildScrollView(
      padding: const EdgeInsets.all(16),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          // Gender Filter (Plus version)
          _buildFilterSection(
            title: 'Show me (gender)',
            child: _buildDropdownButton(
              value: 'All genders',
              onChanged: (value) {},
              items: [
                'All genders',
                'Female',
                'Male',
                'Non-binary',
              ],
            ),
          ),
          
          const SizedBox(height: 24),
          
          // Age Filter (Plus version)
          _buildFilterSection(
            title: 'Show me (age)',
            child: Column(
              children: [
                Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    const Text(
                      '18 - 80',
                      style: TextStyle(
                        color: Colors.white,
                        fontSize: 16,
                        fontWeight: FontWeight.w600,
                      ),
                    ),
                  ],
                ),
                const SizedBox(height: 12),
                RangeSlider(
                  values: const RangeValues(18, 80),
                  min: 18,
                  max: 80,
                  divisions: 62,
                  activeColor: AppColors.primary,
                  inactiveColor: Colors.grey[600],
                  onChanged: (values) {},
                ),
              ],
            ),
          ),
          
          const SizedBox(height: 24),
          
          // Vibe Filter (Plus version)
          _buildFilterSection(
            title: 'Show me (vibe)',
            child: _buildDropdownButton(
              value: 'All vibes',
              onChanged: (value) {},
              items: [
                'All vibes',
                'Adventure',
                'Creative',
                'Sporty',
                'Intellectual',
                'Romantic',
              ],
            ),
          ),
          
          const SizedBox(height: 24),
          
          // Country Filter
          _buildFilterSection(
            title: 'Don\'t show me (country)',
            child: _buildDropdownButton(
              value: _selectedCountry,
              onChanged: (value) => setState(() => _selectedCountry = value!),
              items: [
                'All countries',
                'France',
                'Spain',
                'Italy',
                'Germany',
                'United Kingdom',
                'United States',
                'Canada',
              ],
              icon: const Icon(Icons.public, color: Colors.white, size: 16),
            ),
          ),
          
          const SizedBox(height: 24),
          
          // Verified Users Filter
          _buildFilterSection(
            title: 'Show me (verified users)',
            child: _buildDropdownButton(
              value: _selectedVerifiedUsers,
              onChanged: (value) => setState(() => _selectedVerifiedUsers = value!),
              items: [
                'All users',
                'Verified users only',
                'Non-verified users',
              ],
              icon: const Icon(Icons.star, color: Colors.white, size: 16),
            ),
          ),
          
          const SizedBox(height: 24),
          
          // Astrological Sign Filter
          _buildFilterSection(
            title: 'Their astrological sign',
            child: _buildDropdownButton(
              value: _selectedAstrologicalSign,
              onChanged: (value) => setState(() => _selectedAstrologicalSign = value!),
              items: [
                'All signs',
                'Aries',
                'Taurus',
                'Gemini',
                'Cancer',
                'Leo',
                'Virgo',
                'Libra',
                'Scorpio',
                'Sagittarius',
                'Capricorn',
                'Aquarius',
                'Pisces',
              ],
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildFilterSection({
    required String title,
    required Widget child,
  }) {
    return Container(
      margin: const EdgeInsets.only(bottom: 16),
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: AppColors.surface,
        borderRadius: BorderRadius.circular(AppSizes.radiusM),
        border: Border.all(color: AppColors.textTertiary),
        boxShadow: [
          BoxShadow(
            color: Colors.black.withOpacity(0.05),
            blurRadius: 10,
            offset: const Offset(0, 6),
          ),
        ],
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            title,
            style: AppTextStyles.bodyLarge.copyWith(
              color: AppColors.textPrimary,
              fontWeight: FontWeight.w700,
            ),
          ),
          const SizedBox(height: 12),
          child,
        ],
      ),
    );
  }

  Widget _buildDropdownButton({
    required String value,
    required ValueChanged<String?> onChanged,
    required List<String> items,
    Widget? icon,
  }) {
    return Container(
      width: double.infinity,
      padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 12),
      decoration: BoxDecoration(
        color: AppColors.surface,
        borderRadius: BorderRadius.circular(AppSizes.radiusM),
        border: Border.all(color: AppColors.textTertiary),
        boxShadow: [
          BoxShadow(
            color: Colors.black.withOpacity(0.04),
            blurRadius: 8,
            offset: const Offset(0, 4),
          ),
        ],
      ),
      child: DropdownButtonHideUnderline(
        child: DropdownButton<String>(
          value: value,
          isExpanded: true,
          dropdownColor: AppColors.surface,
          style: AppTextStyles.bodyMedium.copyWith(color: AppColors.textPrimary),
          icon: const Icon(Icons.keyboard_arrow_down, color: AppColors.textSecondary),
          onChanged: onChanged,
          items: items.map((String item) {
            return DropdownMenuItem<String>(
              value: item,
              child: Row(
                children: [
                  if (icon != null) ...[
                    icon,
                    const SizedBox(width: 8),
                  ],
                  Expanded(child: Text(item)),
                ],
              ),
            );
          }).toList(),
        ),
      ),
    );
  }

  Widget _buildBottomButton() {
    return Container(
      decoration: const BoxDecoration(
        color: AppColors.surface,
        border: Border(top: BorderSide(color: AppColors.textTertiary, width: 0.5)),
      ),
      padding: const EdgeInsets.all(16),
      child: SafeArea(
        top: false,
        child: SizedBox(
          width: double.infinity,
          child: ElevatedButton(
            onPressed: _applyFilters,
            style: ElevatedButton.styleFrom(
              backgroundColor: AppColors.primary,
              foregroundColor: Colors.white,
              padding: const EdgeInsets.symmetric(vertical: 16),
              shape: RoundedRectangleBorder(
                borderRadius: BorderRadius.circular(14),
              ),
              elevation: 2,
              shadowColor: AppColors.primary.withOpacity(0.3),
            ),
            child: Text(
              _selectedTab == 1 ? 'Unlock Plus' : 'Apply filters',
              style: const TextStyle(
                fontSize: 16,
                fontWeight: FontWeight.w700,
              ),
            ),
          ),
        ),
      ),
    );
  }

  void _resetFilters() {
    setState(() {
      _selectedGender = 'All genders';
      _ageRange = const RangeValues(18, 80);
      _distance = 50.0;
      _selectedVibe = 'All vibes';
      _selectedLanguage = 'My learning language';
      _selectedCountry = 'All countries';
      _selectedVerifiedUsers = 'All users';
      _selectedAstrologicalSign = 'All signs';
    });
  }

  void _applyFilters() {
    if (_selectedTab == 1) {
      // Show premium unlock dialog
      _showPremiumDialog();
    } else {
      // Apply basic filters
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(
          content: Text('Filters applied successfully'),
          backgroundColor: AppColors.success,
        ),
      );
      Navigator.of(context).pop();
    }
  }

  void _showPremiumDialog() {
    showDialog(
      context: context,
      builder: (context) => AlertDialog(
        backgroundColor: AppColors.surface,
        title: Text(
          'Unlock Plus',
          style: AppTextStyles.heading3.copyWith(
            color: AppColors.textPrimary,
          ),
        ),
        content: Text(
          'Access all advanced filters with our premium plan!',
          style: AppTextStyles.bodyMedium.copyWith(
            color: AppColors.textSecondary,
          ),
        ),
        actions: [
          TextButton(
            onPressed: () => Navigator.of(context).pop(),
            child: Text('Cancel', style: AppTextStyles.bodyMedium.copyWith(color: AppColors.textTertiary)),
          ),
          ElevatedButton(
            onPressed: () {
              Navigator.of(context).pop();
              ScaffoldMessenger.of(context).showSnackBar(
                const SnackBar(
                  content: Text('Redirecting to purchase...'),
                  backgroundColor: AppColors.primary,
                ),
              );
            },
            style: ElevatedButton.styleFrom(
              backgroundColor: AppColors.primary,
              foregroundColor: Colors.white,
            ),
            child: const Text('Unlock'),
          ),
        ],
      ),
    );
  }
}
