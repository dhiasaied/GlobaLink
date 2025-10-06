import 'package:flutter/material.dart';
import '../constants/app_constants.dart';
import '../models/models.dart';
import '../widgets/animated_background.dart';

class SpotlightTab extends StatefulWidget {
  const SpotlightTab({super.key});

  @override
  State<SpotlightTab> createState() => _SpotlightTabState();
}

class _SpotlightTabState extends State<SpotlightTab> with TickerProviderStateMixin {
  late TabController _tabController;
  int _currentSpotlightIndex = 0;

  // Mock data
  final List<User> _spotlightUsers = [
    User(
      id: 'emma_dubois',
      email: 'emma.dubois@example.com',
      displayName: 'Emma Dubois',
      photoUrl: '',
      createdAt: DateTime.now(),
      profile: Profile(
        bio: 'Passionate about travel and languages! 🌍',
        age: 25,
        gender: Gender.female,
        languages: [
          Language(name: 'French', level: LanguageLevel.native, isNative: true),
          Language(name: 'English', level: LanguageLevel.fluent, isNative: false),
          Language(name: 'Spanish', level: LanguageLevel.intermediate, isNative: false),
        ],
        photos: [
          'assets/images/friends/Emma.png',
          'assets/images/friends/Amanda.png',
          'assets/images/friends/Anny.png',
        ],
        hobbies: ['Travel', 'Photography', 'Cooking'],
        musicGenres: ['Pop', 'Jazz', 'World Music'],
        foodPreferences: ['Vegetarian', 'Fusion cuisine'],
        personalityType: PersonalityType.extrovert,
        socialLinks: SocialLinks(
          instagram: '@emma_travels',
          tiktok: '@emma_adventures',
        ),
        vibe: Vibe.adventurous,
        completenessScore: 95,
      ),
    ),
    User(
      id: 'alexandre_bernard',
      email: 'alexandre.bernard@example.com',
      displayName: 'Alexandre Bernard',
      photoUrl: '',
      createdAt: DateTime.now(),
      profile: Profile(
        bio: 'Developer passionate about new technologies 💻',
        age: 28,
        gender: Gender.male,
        languages: [
          Language(name: 'English', level: LanguageLevel.native, isNative: true),
          Language(name: 'French', level: LanguageLevel.intermediate, isNative: false),
          Language(name: 'Japanese', level: LanguageLevel.beginner, isNative: false),
        ],
        photos: [
          'assets/images/friends/Zack.png',
          'assets/images/friends/Paul.png',
          'assets/images/friends/Louise.png',
        ],
        hobbies: ['Programming', 'Gaming', 'Music'],
        musicGenres: ['Electronic', 'Rock', 'Classical'],
        foodPreferences: ['Asian', 'Italian'],
        personalityType: PersonalityType.introvert,
        socialLinks: SocialLinks(
          twitter: '@alex_dev',
          linkedin: 'alex-developer',
        ),
        vibe: Vibe.intellectual,
        completenessScore: 88,
      ),
    ),
  ];

  final List<SuperLike> _superLikes = [
    SuperLike(
      id: 'superlike1',
      senderId: 'dhia_saied',
      receiverId: 'current_user',
      createdAt: DateTime.now().subtract(const Duration(hours: 2)),
    ),
    SuperLike(
      id: 'superlike2',
      senderId: 'sophie_martin',
      receiverId: 'current_user',
      createdAt: DateTime.now().subtract(const Duration(days: 1)),
    ),
  ];

  @override
  void initState() {
    super.initState();
    _tabController = TabController(length: 2, vsync: this);
  }

  @override
  void dispose() {
    _tabController.dispose();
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
        particleCount: 18,
        animationSpeed: 0.6,
        child: Scaffold(
          appBar: AppBar(
        backgroundColor: AppColors.surface,
        elevation: 0,
        title: Text(
          AppStrings.spotlightTab,
          style: AppTextStyles.heading3.copyWith(
            color: AppColors.textPrimary,
            fontWeight: FontWeight.bold,
          ),
        ),
        actions: [
          IconButton(
            onPressed: _showSpotlightInfo,
            icon: const Icon(Icons.info_outline),
            color: AppColors.textSecondary,
          ),
        ],
        bottom: TabBar(
          controller: _tabController,
          labelColor: AppColors.primary,
          unselectedLabelColor: AppColors.textTertiary,
          indicatorColor: AppColors.primary,
          tabs: const [
            Tab(text: 'Spotlight'),
            Tab(text: 'Super Likes'),
          ],
        ),
        ),
        body: TabBarView(
        controller: _tabController,
        children: [
          _buildSpotlightTab(),
          _buildSuperLikesTab(),
        ],
        ),
        ),
      ),
    );
  }

  Widget _buildSpotlightTab() {
    if (_spotlightUsers.isEmpty) {
      return Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Icon(
              Icons.star_outline,
              size: 64,
              color: AppColors.textTertiary,
            ),
            const SizedBox(height: AppSizes.paddingM),
            Text(
              'No Spotlight profiles',
              style: AppTextStyles.bodyLarge.copyWith(
                color: AppColors.textSecondary,
              ),
            ),
            const SizedBox(height: AppSizes.paddingS),
            Text(
              'Spotlight profiles are highlighted for more visibility',
              style: AppTextStyles.bodyMedium.copyWith(
                color: AppColors.textTertiary,
              ),
              textAlign: TextAlign.center,
            ),
            const SizedBox(height: AppSizes.paddingL),
            ElevatedButton.icon(
              onPressed: _upgradeToSpotlight,
              icon: const Icon(Icons.star),
              label: const Text('Put in Spotlight'),
              style: ElevatedButton.styleFrom(
                backgroundColor: AppColors.warning,
                foregroundColor: Colors.white,
              ),
            ),
          ],
        ),
      );
    }

    return PageView.builder(
      onPageChanged: (index) {
        setState(() {
          _currentSpotlightIndex = index;
        });
      },
      itemCount: _spotlightUsers.length,
      itemBuilder: (context, index) {
        return _buildSpotlightCard(_spotlightUsers[index]);
      },
    );
  }

  Widget _buildSpotlightCard(User user) {
    return Container(
      margin: const EdgeInsets.all(AppSizes.paddingM),
      decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(AppSizes.radiusL),
        boxShadow: [
          BoxShadow(
            color: Colors.black.withOpacity(0.1),
            blurRadius: 20,
            offset: const Offset(0, 10),
          ),
        ],
      ),
      child: ClipRRect(
        borderRadius: BorderRadius.circular(AppSizes.radiusL),
        child: Stack(
          children: [
            // Background image if available
            Positioned.fill(
              child: user.profile.photos.isNotEmpty
                  ? Image.asset(
                      user.profile.photos.first,
                      fit: BoxFit.cover,
                    )
                  : Container(color: AppColors.primary.withOpacity(0.15)),
            ),
            // Subtle overlay for readability
            Positioned.fill(
              child: Container(color: Colors.black.withOpacity(0.35)),
            ),
            // Content
            Column(
              children: [
                // Header
                Padding(
                  padding: const EdgeInsets.all(AppSizes.paddingL),
                  child: Row(
                    children: [
                      Container(
                        padding: const EdgeInsets.symmetric(
                          horizontal: AppSizes.paddingM,
                          vertical: AppSizes.paddingS,
                        ),
                        decoration: BoxDecoration(
                          color: Colors.white.withOpacity(0.15),
                          borderRadius: BorderRadius.circular(AppSizes.radiusM),
                        ),
                        child: Row(
                          mainAxisSize: MainAxisSize.min,
                          children: [
                            const Icon(Icons.star, color: Colors.white, size: 16),
                            const SizedBox(width: AppSizes.paddingS),
                            Text(
                              'SPOTLIGHT',
                              style: AppTextStyles.caption.copyWith(
                                color: Colors.white,
                                fontWeight: FontWeight.bold,
                              ),
                            ),
                          ],
                        ),
                      ),
                      const Spacer(),
                      IconButton(
                        onPressed: () => _showUserProfile(user),
                        icon: const Icon(Icons.info_outline, color: Colors.white),
                      ),
                    ],
                  ),
                ),
                // Body
                Expanded(
                  child: Padding(
                    padding: const EdgeInsets.all(AppSizes.paddingL),
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(
                          user.displayName,
                          style: AppTextStyles.heading1.copyWith(
                            color: Colors.white,
                            fontWeight: FontWeight.bold,
                          ),
                        ),
                        Text(
                          '${user.profile.age} years old',
                          style: AppTextStyles.bodyLarge.copyWith(
                            color: Colors.white.withOpacity(0.9),
                          ),
                        ),
                        const SizedBox(height: AppSizes.paddingM),
                        Text(
                          user.profile.bio,
                          style: AppTextStyles.bodyMedium.copyWith(
                            color: Colors.white.withOpacity(0.9),
                          ),
                        ),
                        const SizedBox(height: AppSizes.paddingL),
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
                                color: Colors.white.withOpacity(0.15),
                                borderRadius: BorderRadius.circular(AppSizes.radiusM),
                              ),
                              child: Row(
                                mainAxisSize: MainAxisSize.min,
                                children: [
                                  if (lang.isNative)
                                    const Icon(Icons.star, color: Colors.white, size: 14),
                                  if (lang.isNative) const SizedBox(width: 4),
                                  Text(
                                    lang.name,
                                    style: AppTextStyles.caption.copyWith(
                                      color: Colors.white,
                                      fontWeight: FontWeight.w500,
                                    ),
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
                // Actions
                Container(
                  padding: const EdgeInsets.all(AppSizes.paddingL),
                  color: AppColors.surface,
                  child: Row(
                    children: [
                      Expanded(
                        child: OutlinedButton.icon(
                          onPressed: () => _passUser(user),
                          icon: const Icon(Icons.close),
                          label: const Text('Pass'),
                          style: OutlinedButton.styleFrom(
                            foregroundColor: AppColors.textSecondary,
                            side: const BorderSide(color: AppColors.textTertiary),
                          ),
                        ),
                      ),
                      const SizedBox(width: AppSizes.paddingM),
                      Expanded(
                        child: ElevatedButton.icon(
                          onPressed: () => _likeUser(user),
                          icon: const Icon(Icons.favorite, color: Colors.white),
                          label: const Text('Like'),
                          style: ElevatedButton.styleFrom(
                            backgroundColor: AppColors.primary,
                            foregroundColor: Colors.white,
                          ),
                        ),
                      ),
                    ],
                  ),
                ),
              ],
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildSuperLikesTab() {
    if (_superLikes.isEmpty) {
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
              'No Super Likes received',
              style: AppTextStyles.bodyLarge.copyWith(
                color: AppColors.textSecondary,
              ),
            ),
            const SizedBox(height: AppSizes.paddingS),
            Text(
              'When someone sends you a Super Like, it will appear here',
              style: AppTextStyles.bodyMedium.copyWith(
                color: AppColors.textTertiary,
              ),
              textAlign: TextAlign.center,
            ),
          ],
        ),
      );
    }

    return ListView.builder(
      padding: const EdgeInsets.all(AppSizes.paddingM),
      itemCount: _superLikes.length,
      itemBuilder: (context, index) {
        final superLike = _superLikes[index];
        return _buildSuperLikeCard(superLike);
      },
    );
  }

  Widget _buildSuperLikeCard(SuperLike superLike) {
    return Container(
      margin: const EdgeInsets.only(bottom: AppSizes.paddingM),
      decoration: BoxDecoration(
        color: AppColors.surface,
        borderRadius: BorderRadius.circular(AppSizes.radiusM),
        boxShadow: [
          BoxShadow(
            color: Colors.black.withOpacity(0.05),
            blurRadius: 10,
            offset: const Offset(0, 2),
          ),
        ],
      ),
      child: ListTile(
        contentPadding: const EdgeInsets.all(AppSizes.paddingM),
        leading: Container(
          width: 50,
          height: 50,
        decoration: BoxDecoration(
          color: AppColors.primary,
          borderRadius: BorderRadius.circular(25),
        ),
          child: const Icon(
            Icons.favorite,
            color: Colors.white,
          ),
        ),
        title: Text(
          'Super Like received!',
          style: AppTextStyles.bodyLarge.copyWith(
            fontWeight: FontWeight.w600,
            color: AppColors.textPrimary,
          ),
        ),
        subtitle: Text(
          'Someone sent you a Super Like',
          style: AppTextStyles.bodyMedium.copyWith(
            color: AppColors.textSecondary,
          ),
        ),
        trailing: Text(
          _formatTime(superLike.createdAt),
          style: AppTextStyles.caption.copyWith(
            color: AppColors.textTertiary,
          ),
        ),
        onTap: () => _viewSuperLikeDetails(superLike),
      ),
    );
  }

  String _formatTime(DateTime time) {
    final now = DateTime.now();
    final difference = now.difference(time);
    
    if (difference.inDays > 0) {
      return '${difference.inDays}j';
    } else if (difference.inHours > 0) {
      return '${difference.inHours}h';
    } else if (difference.inMinutes > 0) {
      return '${difference.inMinutes}m';
    } else {
      return 'Now';
    }
  }

  void _showSpotlightInfo() {
    showDialog(
      context: context,
      builder: (context) => AlertDialog(
        title: const Text('Spotlight'),
        content: const Text(
          'Spotlight profiles are highlighted and appear first in suggestions. It\'s a great way to increase your visibility!',
        ),
        actions: [
          TextButton(
            onPressed: () => Navigator.of(context).pop(),
            child: const Text('Close'),
          ),
          ElevatedButton(
            onPressed: () {
              Navigator.of(context).pop();
              _upgradeToSpotlight();
            },
            child: const Text('Try'),
          ),
        ],
      ),
    );
  }

  void _upgradeToSpotlight() {
    // TODO: Navigate to upgrade screen
    ScaffoldMessenger.of(context).showSnackBar(
      const SnackBar(
        content: Text('Redirecting to store...'),
        backgroundColor: AppColors.primary,
      ),
    );
  }

  void _showUserProfile(User user) {
    showModalBottomSheet(
      context: context,
      backgroundColor: AppColors.surface,
      shape: const RoundedRectangleBorder(
        borderRadius: BorderRadius.vertical(top: Radius.circular(AppSizes.radiusL)),
      ),
      isScrollControlled: true,
      builder: (context) {
        return DraggableScrollableSheet(
          expand: false,
          initialChildSize: 0.6,
          minChildSize: 0.4,
          maxChildSize: 0.9,
          builder: (_, controller) {
            return SingleChildScrollView(
              controller: controller,
              padding: const EdgeInsets.all(AppSizes.paddingL),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Row(
                    children: [
                      CircleAvatar(
                        radius: 28,
                        backgroundColor: AppColors.primary.withOpacity(0.1),
                        child: Text(
                          user.displayName[0],
                          style: AppTextStyles.heading2.copyWith(color: AppColors.primary),
                        ),
                      ),
                      const SizedBox(width: AppSizes.paddingM),
                      Expanded(
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Text(
                              user.displayName,
                              style: AppTextStyles.heading3.copyWith(
                                color: AppColors.textPrimary,
                                fontWeight: FontWeight.bold,
                              ),
                            ),
                            Text(
                              '${user.profile.age} years old • ${user.profile.vibe.name}',
                              style: AppTextStyles.bodyMedium.copyWith(color: AppColors.textSecondary),
                            ),
                          ],
                        ),
                      ),
                    ],
                  ),
                  const SizedBox(height: AppSizes.paddingL),
                  Text('About', style: AppTextStyles.heading3.copyWith(color: AppColors.textPrimary)),
                  const SizedBox(height: AppSizes.paddingS),
                  Text(user.profile.bio, style: AppTextStyles.bodyMedium.copyWith(color: AppColors.textSecondary, height: 1.4)),
                  const SizedBox(height: AppSizes.paddingL),
                  Text('Languages', style: AppTextStyles.heading3.copyWith(color: AppColors.textPrimary)),
                  const SizedBox(height: AppSizes.paddingS),
                  Wrap(
                    spacing: AppSizes.paddingS,
                    runSpacing: AppSizes.paddingS,
                    children: user.profile.languages.map((lang) {
                      return Container(
                        padding: const EdgeInsets.symmetric(horizontal: AppSizes.paddingM, vertical: AppSizes.paddingS),
                        decoration: BoxDecoration(
                          color: AppColors.primary.withOpacity(0.1),
                          borderRadius: BorderRadius.circular(AppSizes.radiusM),
                        ),
                        child: Row(
                          mainAxisSize: MainAxisSize.min,
                          children: [
                            if (lang.isNative) const Icon(Icons.star, color: AppColors.primary, size: 14),
                            if (lang.isNative) const SizedBox(width: 4),
                            Text(lang.name, style: AppTextStyles.caption.copyWith(color: AppColors.primary, fontWeight: FontWeight.w500)),
                          ],
                        ),
                      );
                    }).toList(),
                  ),
                ],
              ),
            );
          },
        );
      },
    );
  }

  void _passUser(User user) {
    setState(() {
      _spotlightUsers.remove(user);
      if (_currentSpotlightIndex >= _spotlightUsers.length) {
        _currentSpotlightIndex = 0;
      }
    });
  }

  void _likeUser(User user) {
    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(
        content: Text('You liked ${user.displayName}'),
        backgroundColor: AppColors.success,
      ),
    );
  }

  void _viewSuperLikeDetails(SuperLike superLike) {
    // TODO: Show super like details
    ScaffoldMessenger.of(context).showSnackBar(
      const SnackBar(
        content: Text('Super Like details'),
        backgroundColor: AppColors.primary,
      ),
    );
  }
}
