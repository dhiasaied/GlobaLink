import 'package:flutter/material.dart';
import 'dart:ui' as ui;
import 'package:flutter_card_swiper/flutter_card_swiper.dart';
import '../constants/app_constants.dart';
import '../models/models.dart';
import '../widgets/animated_background.dart';
import 'settings_screen.dart';
import 'filtres_swipe_screen.dart';

class SwipeTab extends StatefulWidget {
  const SwipeTab({super.key});

  @override
  State<SwipeTab> createState() => _SwipeTabState();
}

class _SwipeTabState extends State<SwipeTab> with TickerProviderStateMixin {
  late CardSwiperController _swiperController;

  // Mock data
  final List<User> _users = [
     User(
      id: 'francia',
      email: 'francia@example.com',
      displayName: 'Francia',
      photoUrl: '',
      createdAt: DateTime.now(),
      isVerified: false,
      profile: Profile(
        bio: 'Designer and photographer 📸\n\nPassionate about visual art and creativity. I love capturing precious moments and creating unique designs!',
        age: 23,
        gender: Gender.female,
        languages: [
          Language(name: 'Spanish', level: LanguageLevel.native, isNative: true),
          Language(name: 'English', level: LanguageLevel.fluent, isNative: false),
          Language(name: 'French', level: LanguageLevel.beginner, isNative: false),
        ],
        photos: [
          'assets/images/friends/Francia.png',
        ],
        hobbies: ['Photography', 'Design', 'Travel', 'Dance'],
        musicGenres: ['Pop', 'Reggaeton', 'Electronic'],
        foodPreferences: ['Latino', 'Mediterranean', 'Vegetarian'],
        personalityType: PersonalityType.ambivert,
        socialLinks: SocialLinks(
          instagram: '@francia_design',
        ),
        vibe: Vibe.creative,
        completenessScore: 87,
      ),
    ),
    User(
      id: 'zack',
      email: 'zack@example.com',
      displayName: 'Zack',
      photoUrl: '',
      createdAt: DateTime.now(),
      isVerified: true,
      profile: Profile(
        bio: 'Italian chef 🇮🇹\n\nPassionate about cooking and languages. I would like to practice my French and meet people from around the world!',
        age: 31,
        gender: Gender.male,
        languages: [
          Language(name: 'Italian', level: LanguageLevel.native, isNative: true),
          Language(name: 'English', level: LanguageLevel.fluent, isNative: false),
          Language(name: 'French', level: LanguageLevel.intermediate, isNative: false),
        ],
        photos: [
          'assets/images/friends/Zack.png',
        ],
        hobbies: ['Cooking', 'Travel', 'Sports', 'Movies'],
        musicGenres: ['Jazz', 'Blues', 'Rock'],
        foodPreferences: ['Italian', 'Mediterranean', 'Fusion'],
        personalityType: PersonalityType.extrovert,
        socialLinks: SocialLinks(
          instagram: '@zack_chef',
        ),
        vibe: Vibe.adventurous,
        completenessScore: 92,
      ),
    ),
    User(
      id: 'paul',
      email: 'paul@example.com',
      displayName: 'Paul',
      photoUrl: '',
      createdAt: DateTime.now(),
      isVerified: true,
      profile: Profile(
        bio: 'Passionate full-stack developer 🚀\n\nI love creating innovative applications and sharing my knowledge. Always ready for new adventures!',
        age: 26,
        gender: Gender.male,
        languages: [
          Language(name: 'French', level: LanguageLevel.native, isNative: true),
          Language(name: 'English', level: LanguageLevel.fluent, isNative: false),
          Language(name: 'Spanish', level: LanguageLevel.intermediate, isNative: false),
        ],
        photos: [
          'assets/images/friends/Paul.png',
        ],
        hobbies: ['Programming', 'Gaming', 'Music', 'Sports'],
        musicGenres: ['Electronic', 'Rock', 'Hip-Hop'],
        foodPreferences: ['French', 'Asian', 'Fast Food'],
        personalityType: PersonalityType.extrovert,
        socialLinks: SocialLinks(
          instagram: '@paul_dev',
        ),
        vibe: Vibe.creative,
        completenessScore: 88,
      ),
    ),
     User(
      id: 'keytee',
      email: 'keytee@example.com',
      displayName: 'Keytee',
      photoUrl: '',
      createdAt: DateTime.now(),
      isVerified: false,
      profile: Profile(
        bio: 'Artist and traveler ✨\n\nPassionate about art and culture. I want to practice my English and discover new people!',
        age: 24,
        gender: Gender.female,
        languages: [
          Language(name: 'French', level: LanguageLevel.native, isNative: true),
          Language(name: 'English', level: LanguageLevel.intermediate, isNative: false),
          Language(name: 'Spanish', level: LanguageLevel.beginner, isNative: false),
        ],
        photos: [
          'assets/images/friends/Keytee.png',
        ],
        hobbies: ['Painting', 'Dance', 'Cooking', 'Reading'],
        musicGenres: ['Indie', 'Pop', 'Classical'],
        foodPreferences: ['French', 'Italian', 'Vegetarian'],
        personalityType: PersonalityType.ambivert,
        socialLinks: SocialLinks(
          instagram: '@keytee_art',
        ),
        vibe: Vibe.creative,
        completenessScore: 85,
      ),
    ),
  ];

  @override
  void initState() {
    super.initState();
    _swiperController = CardSwiperController();
  }

  @override
  void dispose() {
    _swiperController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,
      body: AnimatedBackground(
        type: AnimationType.waves,
        primaryColor: AppColors.primary,
        secondaryColor: AppColors.secondary,
        particleCount: 0,
        animationSpeed: 0.8,
        child: SafeArea(
        child: Column(
          children: [
              // Header
              Padding(
                padding: const EdgeInsets.all(AppSizes.paddingM),
                child: Row(
                  children: [
                    _HeaderPillButton(icon: Icons.tune, onTap: _showFilters),
                    const Spacer(),
                    Text(
                      AppStrings.swipeTab,
                      style: AppTextStyles.heading3.copyWith(
                        color: AppColors.textPrimary,
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                    const Spacer(),
                    _HeaderPillButton(icon: Icons.settings, onTap: _showSettings),
                  ],
                ),
              ),
              
              // Swipe Cards
              Expanded(
                child: _users.isEmpty
                    ? _buildEmptyState()
                    : CardSwiper(
                        controller: _swiperController,
                        cardsCount: _users.length,
                        onSwipe: (previousIndex, currentIndex, direction) {
                          if (previousIndex != null && currentIndex != null) {
                            _onSwipe(previousIndex, currentIndex, direction);
                          }
                        },
                        cardBuilder: (context, index) {
                          return _buildUserCard(_users[index]);
                        },
                      ),
              ),
              
              // Action Buttons
              if (_users.isNotEmpty)
                Container(
                  padding: const EdgeInsets.all(AppSizes.paddingL),
                  child: Row(
                    mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                    children: [
                      _buildOutlinedAction(
                        icon: Icons.close,
                        color: AppColors.error,
                        onPressed: () => _swiperController.swipeLeft(),
                      ),
                      _buildOutlinedAction(
                        icon: Icons.star,
                        color: AppColors.warning,
                        onPressed: () => _swiperController.swipeTop(),
                      ),
                      _buildOutlinedAction(
                        icon: Icons.favorite,
                        color: AppColors.success,
                        onPressed: () => _swiperController.swipeRight(),
                      ),
                    ],
                  ),
                ),
          ],
        ),
        ),
      ),
    );
  }

  Widget _buildUserCard(User user) {
    return Container(
      margin: const EdgeInsets.all(AppSizes.paddingM),
      decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(AppSizes.radiusXL),
        boxShadow: [
          BoxShadow(
            color: Colors.black.withOpacity(0.06),
            blurRadius: 24,
            offset: const Offset(0, 12),
          ),
        ],
      ),
      child: ClipRRect(
        borderRadius: BorderRadius.circular(AppSizes.radiusXL),
        child: Stack(
          children: [
            // Background photo
            Positioned.fill(
              child: Image.asset(
                user.profile.photos.isNotEmpty
                    ? user.profile.photos.first
                    : 'assets/images/profil/1.png',
                fit: BoxFit.cover,
              ),
            ),
            // Darken for readability
            Positioned.fill(
              child: Container(color: Colors.black.withOpacity(0.25)),
            ),
            // Top row: verification + info
            Positioned(
              top: AppSizes.paddingL,
              left: AppSizes.paddingL,
              right: AppSizes.paddingL,
              child: Row(
                children: [
                  if (user.isVerified)
                    Container(
                      padding: const EdgeInsets.symmetric(
                        horizontal: AppSizes.paddingM,
                        vertical: AppSizes.paddingS,
                      ),
                      decoration: BoxDecoration(
                        color: AppColors.success.withOpacity(0.18),
                        borderRadius: BorderRadius.circular(999),
                      ),
                      child: Row(
                        mainAxisSize: MainAxisSize.min,
                        children: const [
                          Icon(Icons.verified, color: AppColors.success, size: 16),
                          SizedBox(width: 6),
                          Text('Verified', style: AppTextStyles.caption),
                        ],
                      ),
                    ),
                  const Spacer(),
                  _GlassIconButton(icon: Icons.info_outline, onTap: () => _showUserDetails(user)),
                ],
              ),
            ),
            // Bottom glass info panel
            Positioned(
              left: AppSizes.paddingL,
              right: AppSizes.paddingL,
              bottom: AppSizes.paddingL,
              child: ClipRRect(
                borderRadius: BorderRadius.circular(AppSizes.radiusL),
                child: BackdropFilter(
                  filter: ui.ImageFilter.blur(sigmaX: 12, sigmaY: 12),
                  child: Container(
                    padding: const EdgeInsets.all(AppSizes.paddingL),
                    decoration: BoxDecoration(
                      color: Colors.white.withOpacity(0.1),
                      borderRadius: BorderRadius.circular(AppSizes.radiusL),
                    ),
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      mainAxisSize: MainAxisSize.min,
                      children: [
                        Row(
                          crossAxisAlignment: CrossAxisAlignment.end,
                          children: [
                            Expanded(
                              child: Column(
                                crossAxisAlignment: CrossAxisAlignment.start,
                                children: [
                                  Text(
                                    user.displayName,
                                    style: AppTextStyles.heading2.copyWith(
                                      color: Colors.white,
                                    ),
                                  ),
                                  const SizedBox(height: 2),
                                  Text(
                                    '${user.profile.age} years old',
                                    style: AppTextStyles.bodyMedium.copyWith(
                                      color: Colors.white,
                                    ),
                                  ),
                                ],
                              ),
                            ),
                          ],
                        ),
                        const SizedBox(height: AppSizes.paddingM),
                        Text(
                          user.profile.bio,
                          style: AppTextStyles.bodyMedium.copyWith(
                            height: 1.35,
                            color: Colors.white,
                          ),
                          maxLines: 3,
                          overflow: TextOverflow.ellipsis,
                        ),
                        const SizedBox(height: AppSizes.paddingM),
                        // Languages chips
                        Wrap(
                          spacing: AppSizes.paddingS,
                          runSpacing: AppSizes.paddingS,
                          children: user.profile.languages.map((lang) {
                            return Container(
                              padding: const EdgeInsets.symmetric(
                                horizontal: AppSizes.paddingM,
                                vertical: AppSizes.paddingS,
                              ),
                              decoration: BoxDecoration(
                                color: Colors.white.withOpacity(lang.isNative ? 0.2 : 0.1),
                                borderRadius: BorderRadius.circular(999),
                              ),
                              child: Row(
                                mainAxisSize: MainAxisSize.min,
                                children: [
                                  if (lang.isNative)
                                    const Icon(Icons.star, size: 12, color: Colors.white),
                                  if (lang.isNative) const SizedBox(width: 4),
                                  Text(
                                    lang.name,
                                    style: AppTextStyles.caption.copyWith(color: Colors.white),
                                  ),
                                ],
                              ),
                            );
                          }).toList(),
                        ),
                      ],
                    ),
                  ),
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildOutlinedAction({
    required IconData icon,
    required Color color,
    required VoidCallback onPressed,
  }) {
    return GestureDetector(
      onTap: onPressed,
      child: Container(
        width: 64,
        height: 64,
        decoration: BoxDecoration(
          color: AppColors.surface,
          shape: BoxShape.circle,
          boxShadow: [
            BoxShadow(
              color: Colors.black.withOpacity(0.06),
              blurRadius: 16,
              offset: const Offset(0, 8),
            ),
          ],
          border: Border.all(color: color.withOpacity(0.28), width: 2),
        ),
        child: Icon(icon, color: color, size: 28),
      ),
    );
  }

  // Small glass icon for the card actions
  // ignore: unused_element
  Widget _glassCircle({required Widget child}) {
    return ClipOval(
      child: BackdropFilter(
        filter: ui.ImageFilter.blur(sigmaX: 10, sigmaY: 10),
        child: Container(
          width: 36,
          height: 36,
          alignment: Alignment.center,
          color: Colors.white.withOpacity(0.4),
          child: child,
        ),
      ),
    );
  }

  Widget _buildEmptyState() {
    return Center(
      child: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          Icon(
            Icons.favorite_outline,
            size: 64,
            color: AppColors.textTertiary,
          ),
          const SizedBox(height: AppSizes.paddingM),
          Text(
            'No more nearby profiles',
            style: AppTextStyles.bodyLarge.copyWith(
              color: AppColors.textSecondary,
            ),
          ),
          const SizedBox(height: AppSizes.paddingS),
          Text(
            'Expand your search criteria or come back later',
            style: AppTextStyles.bodyMedium.copyWith(
              color: AppColors.textTertiary,
            ),
            textAlign: TextAlign.center,
          ),
          const SizedBox(height: AppSizes.paddingL),
          ElevatedButton.icon(
            onPressed: _showFilters,
            icon: const Icon(Icons.tune),
            label: const Text('Adjust filters'),
            style: ElevatedButton.styleFrom(
              backgroundColor: AppColors.primary,
              foregroundColor: Colors.white,
            ),
          ),
        ],
      ),
    );
  }

  void _onSwipe(int previousIndex, int currentIndex, CardSwiperDirection direction) {
    
    final user = _users[previousIndex];
    
    switch (direction) {
      case CardSwiperDirection.left:
        _handlePass(user);
        break;
      case CardSwiperDirection.right:
        _handleLike(user);
        break;
      case CardSwiperDirection.top:
        _handleSuperLike(user);
        break;
      default:
        break;
    }
  }

  void _handlePass(User user) {
    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(
        content: Container(
          padding: const EdgeInsets.symmetric(vertical: 8),
          child: Row(
            children: [
              Container(
                width: 40,
                height: 40,
                decoration: BoxDecoration(
                  color: Colors.white.withOpacity(0.2),
                  borderRadius: BorderRadius.circular(20),
                  border: Border.all(color: Colors.white.withOpacity(0.3), width: 1),
                ),
                child: const Icon(
                  Icons.close_rounded,
                  color: Colors.white,
                  size: 20,
                ),
              ),
              const SizedBox(width: 12),
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  mainAxisSize: MainAxisSize.min,
                  children: [
                    Text(
                      'Passed',
                      style: AppTextStyles.bodyMedium.copyWith(
                        color: Colors.white,
                        fontWeight: FontWeight.w600,
                      ),
                    ),
                    Text(
                      'You passed ${user.displayName}',
                      style: AppTextStyles.caption.copyWith(
                        color: Colors.white.withOpacity(0.8),
                      ),
                    ),
                  ],
                ),
              ),
            ],
          ),
        ),
        backgroundColor: Colors.black.withOpacity(0.85),
        behavior: SnackBarBehavior.floating,
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(16),
        ),
        margin: const EdgeInsets.all(16),
        duration: const Duration(seconds: 2),
        elevation: 8,
      ),
    );
  }

  void _handleLike(User user) {
    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(
        content: Container(
          padding: const EdgeInsets.symmetric(vertical: 8),
          child: Row(
            children: [
              Container(
                width: 40,
                height: 40,
                decoration: BoxDecoration(
                  color: Colors.white.withOpacity(0.2),
                  borderRadius: BorderRadius.circular(20),
                  border: Border.all(color: Colors.white.withOpacity(0.3), width: 1),
                ),
                child: const Icon(
                  Icons.favorite_rounded,
                  color: Colors.white,
                  size: 20,
                ),
              ),
              const SizedBox(width: 12),
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  mainAxisSize: MainAxisSize.min,
                  children: [
                    Text(
                      'Like sent',
                      style: AppTextStyles.bodyMedium.copyWith(
                        color: Colors.white,
                        fontWeight: FontWeight.w600,
                      ),
                    ),
                    Text(
                      'You liked ${user.displayName}',
                      style: AppTextStyles.caption.copyWith(
                        color: Colors.white.withOpacity(0.8),
                      ),
                    ),
                  ],
                ),
              ),
            ],
          ),
        ),
        backgroundColor: Colors.black.withOpacity(0.85),
        behavior: SnackBarBehavior.floating,
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(16),
        ),
        margin: const EdgeInsets.all(16),
        duration: const Duration(seconds: 2),
        elevation: 8,
      ),
    );
  }

  void _handleSuperLike(User user) {
    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(
        content: Container(
          padding: const EdgeInsets.symmetric(vertical: 8),
          child: Row(
            children: [
              Container(
                width: 40,
                height: 40,
                decoration: BoxDecoration(
                  color: Colors.white.withOpacity(0.2),
                  borderRadius: BorderRadius.circular(20),
                  border: Border.all(color: Colors.white.withOpacity(0.3), width: 1),
                ),
                child: const Icon(
                  Icons.star_rounded,
                  color: Colors.white,
                  size: 20,
                ),
              ),
              const SizedBox(width: 12),
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  mainAxisSize: MainAxisSize.min,
                  children: [
                    Text(
                      'Super Like !',
                      style: AppTextStyles.bodyMedium.copyWith(
                        color: Colors.white,
                        fontWeight: FontWeight.w600,
                      ),
                    ),
                    Text(
                      'Super Like sent to ${user.displayName}!',
                      style: AppTextStyles.caption.copyWith(
                        color: Colors.white.withOpacity(0.8),
                      ),
                    ),
                  ],
                ),
              ),
            ],
          ),
        ),
        backgroundColor: Colors.black.withOpacity(0.85),
        behavior: SnackBarBehavior.floating,
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(16),
        ),
        margin: const EdgeInsets.all(16),
        duration: const Duration(seconds: 3),
        elevation: 8,
      ),
    );
  }

  void _showUserDetails(User user) {
    showModalBottomSheet(
      context: context,
      isScrollControlled: true,
      backgroundColor: Colors.transparent,
      builder: (context) => _buildUserDetailsSheet(user),
    );
  }

  Widget _buildUserDetailsSheet(User user) {
    return Container(
      height: MediaQuery.of(context).size.height * 0.8,
      decoration: const BoxDecoration(
        color: AppColors.surface,
        borderRadius: BorderRadius.vertical(
          top: Radius.circular(AppSizes.radiusL),
        ),
      ),
      child: Column(
        children: [
          // Handle
          Container(
            margin: const EdgeInsets.only(top: AppSizes.paddingM),
            width: 40,
            height: 4,
            decoration: BoxDecoration(
              color: AppColors.textTertiary,
              borderRadius: BorderRadius.circular(2),
            ),
          ),
          
          // Content
          Expanded(
            child: SingleChildScrollView(
              padding: const EdgeInsets.all(AppSizes.paddingL),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  // Header
                  Row(
                    children: [
                      CircleAvatar(
                        radius: 30,
                        backgroundColor: AppColors.primary.withOpacity(0.1),
                        child: Text(
                          user.displayName[0],
                          style: AppTextStyles.heading2.copyWith(
                            color: AppColors.primary,
                          ),
                        ),
                      ),
                      const SizedBox(width: AppSizes.paddingM),
                      Expanded(
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Row(
                              children: [
                                Text(
                                  user.displayName,
                                  style: AppTextStyles.heading3.copyWith(
                                    color: AppColors.textPrimaryDark,
                                    fontWeight: FontWeight.bold,
                                  ),
                                ),
                                if (user.isVerified) ...[
                                  const SizedBox(width: AppSizes.paddingS),
                                  const Icon(
                                    Icons.verified,
                                    color: AppColors.success,
                                    size: 20,
                                  ),
                                ],
                              ],
                            ),
                            Text(
                              '${user.profile.age} years old • ${user.profile.vibe.name}',
                              style: AppTextStyles.bodyMedium.copyWith(
                                color: AppColors.textSecondaryDark,
                              ),
                            ),
                          ],
                        ),
                      ),
                    ],
                  ),
                  
                  const SizedBox(height: AppSizes.paddingL),
                  
                  // Bio
                  Text(
                    'About',
                    style: AppTextStyles.heading3.copyWith(
                      color: AppColors.textPrimaryDark,
                    ),
                  ),
                  const SizedBox(height: AppSizes.paddingS),
                  Text(
                    user.profile.bio,
                    style: AppTextStyles.bodyMedium.copyWith(
                      color: AppColors.textSecondaryDark,
                      height: 1.4,
                    ),
                  ),
                  
                  const SizedBox(height: AppSizes.paddingL),
                  
                  // Languages
                  Text(
                    'Languages',
                    style: AppTextStyles.heading3.copyWith(
                      color: AppColors.textPrimaryDark,
                    ),
                  ),
                  const SizedBox(height: AppSizes.paddingS),
                  Wrap(
                    spacing: AppSizes.paddingS,
                    runSpacing: AppSizes.paddingS,
                    children: user.profile.languages.map((lang) {
                      return Container(
                        padding: const EdgeInsets.symmetric(
                          horizontal: AppSizes.paddingM,
                          vertical: AppSizes.paddingS,
                        ),
                        decoration: BoxDecoration(
                          color: AppColors.primary.withOpacity(0.1),
                          borderRadius: BorderRadius.circular(AppSizes.radiusM),
                        ),
                        child: Row(
                          mainAxisSize: MainAxisSize.min,
                          children: [
                            if (lang.isNative)
                              const Icon(
                                Icons.star,
                                color: AppColors.primary,
                                size: 14,
                              ),
                            if (lang.isNative) const SizedBox(width: 4),
                            Text(
                              lang.name,
                              style: AppTextStyles.bodyMedium.copyWith(
                                color: AppColors.primary,
                                fontWeight: FontWeight.w500,
                              ),
                            ),
                          ],
                        ),
                      );
                    }).toList(),
                  ),
                  
                  const SizedBox(height: AppSizes.paddingL),
                  
                  // Hobbies
                  Text(
                    'Interests',
                    style: AppTextStyles.heading3.copyWith(
                      color: AppColors.textPrimaryDark,
                    ),
                  ),
                  const SizedBox(height: AppSizes.paddingS),
                  Wrap(
                    spacing: AppSizes.paddingS,
                    runSpacing: AppSizes.paddingS,
                    children: user.profile.hobbies.map((hobby) {
                      return Container(
                        padding: const EdgeInsets.symmetric(
                          horizontal: AppSizes.paddingM,
                          vertical: AppSizes.paddingS,
                        ),
                        decoration: BoxDecoration(
                          color: AppColors.secondary.withOpacity(0.1),
                          borderRadius: BorderRadius.circular(AppSizes.radiusM),
                        ),
                        child: Text(
                          hobby,
                          style: AppTextStyles.bodyMedium.copyWith(
                            color: AppColors.secondary,
                            fontWeight: FontWeight.w500,
                          ),
                        ),
                      );
                    }).toList(),
                  ),
                ],
              ),
            ),
          ),
        ],
      ),
    );
  }

  void _showFilters() {
    Navigator.of(context).push(
      MaterialPageRoute(
        builder: (context) => const FiltresSwipeScreen(),
      ),
    );
  }

  void _showSettings() {
    Navigator.of(context).push(
      MaterialPageRoute(
        builder: (context) => const SettingsScreen(),
      ),
    );
  }

}

class _HeaderPillButton extends StatelessWidget {
  final IconData icon;
  final VoidCallback onTap;

  const _HeaderPillButton({required this.icon, required this.onTap});

  @override
  Widget build(BuildContext context) {
    return InkWell(
      onTap: onTap,
      borderRadius: BorderRadius.circular(999),
      child: Container(
        padding: const EdgeInsets.symmetric(
          horizontal: AppSizes.paddingM,
          vertical: AppSizes.paddingS,
        ),
        decoration: BoxDecoration(
          color: AppColors.surface,
          borderRadius: BorderRadius.circular(999),
          boxShadow: [
            BoxShadow(
              color: Colors.black.withOpacity(0.06),
              blurRadius: 12,
              offset: const Offset(0, 6),
            ),
          ],
          border: Border.all(color: AppColors.textTertiary.withOpacity(0.2)),
        ),
        child: Icon(icon, color: AppColors.textSecondary),
      ),
    );
  }
}

class _GlassIconButton extends StatelessWidget {
  final IconData icon;
  final VoidCallback onTap;

  const _GlassIconButton({required this.icon, required this.onTap});

  @override
  Widget build(BuildContext context) {
    return ClipOval(
      child: BackdropFilter(
        filter: ui.ImageFilter.blur(sigmaX: 10, sigmaY: 10),
        child: Material(
          color: Colors.white.withOpacity(0.35),
          child: InkWell(
            onTap: onTap,
            child: const SizedBox(
              width: 36,
              height: 36,
              child: Icon(Icons.info_outline, color: AppColors.textPrimary),
            ),
          ),
        ),
      ),
    );
  }
}
