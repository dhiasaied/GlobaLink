import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import '../constants/app_constants.dart';
import '../widgets/animated_background.dart';
import 'settings_screen.dart';
import 'photo_viewer_screen.dart';

class ProfileTab extends StatefulWidget {
  const ProfileTab({super.key});

  @override
  State<ProfileTab> createState() => _ProfileTabState();
}

class _ProfileTabState extends State<ProfileTab> {

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,
      body: AnimatedBackground(
        type: AnimationType.combined,
        primaryColor: AppColors.primary,
        secondaryColor: AppColors.secondary,
        particleCount: 12,
        animationSpeed: 0.5,
        child: Scaffold(
          appBar: AppBar(
        backgroundColor: AppColors.surface,
        elevation: 0,
        leading: IconButton(
          onPressed: () => Navigator.of(context).pop(),
          icon: const Icon(Icons.arrow_back, color: AppColors.textPrimary),
        ),
        title: Text(
          'My Profile',
          style: AppTextStyles.heading3.copyWith(
            color: AppColors.textPrimary,
            fontWeight: FontWeight.bold,
          ),
        ),
        centerTitle: true,
        actions: [
          IconButton(
            onPressed: _showSettings,
            icon: const Icon(Icons.settings, color: AppColors.textPrimary),
          ),
        ],
        ),
        body: SingleChildScrollView(
        padding: const EdgeInsets.all(16),
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
            // Profile Header
            _buildHeaderSection(),
            const SizedBox(height: 24),
            // Photos Section
            _buildPhotosSection(),
            const SizedBox(height: 24),
            
            // Verification Section
            _buildVerificationSection(),
            const SizedBox(height: 24),
            
            // Biography Section
            _buildBiographySection(),
            const SizedBox(height: 24),
            
            // Languages Section
            _buildLanguagesSection(),
            const SizedBox(height: 24),
            
            // Vibe Section
            _buildVibeSection(),
            const SizedBox(height: 24),
            
            // Interests Grid
            _buildInterestsGrid(),
            const SizedBox(height: 24),
            
            // Personality Type
            _buildPersonalitySection(),
            const SizedBox(height: 24),
            
            // Social Networks
            _buildSocialNetworksSection(),
          ],
        ),
      ),
      floatingActionButton: FloatingActionButton.extended(
        onPressed: _showSettings,
        backgroundColor: AppColors.primary,
        foregroundColor: Colors.white,
        icon: const Icon(Icons.edit),
        label: const Text('Edit profile'),
      ),
        ),
      ),
    );
  }

  Widget _buildHeaderSection() {
    return Container(
      width: double.infinity,
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: AppColors.surface,
        borderRadius: BorderRadius.circular(16),
        border: Border.all(color: AppColors.primary.withOpacity(0.08)),
        boxShadow: [
          BoxShadow(
            color: Colors.black.withOpacity(0.06),
            blurRadius: 16,
            offset: const Offset(0, 8),
          ),
        ],
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            children: [
              Container(
                width: 64,
                height: 64,
                decoration: BoxDecoration(
                  shape: BoxShape.circle,
                  boxShadow: [
                    BoxShadow(
                      color: Colors.black.withOpacity(0.10),
                      blurRadius: 12,
                      offset: const Offset(0, 6),
                    ),
                  ],
                ),
                child: CircleAvatar(
                  radius: 32,
                  backgroundColor: AppColors.background,
                  backgroundImage: const AssetImage('assets/images/profil/1.png'),
                ),
              ),
              const SizedBox(width: 12),
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      'My Profile',
                      style: AppTextStyles.heading3.copyWith(
                        color: AppColors.textPrimary,
                        fontWeight: FontWeight.w700,
                      ),
                    ),
                    const SizedBox(height: 4),
                    Row(
                      children: [
                        Icon(Icons.location_on, color: AppColors.textTertiary, size: 16),
                        const SizedBox(width: 4),
                        Text(
                          'Around you',
                          style: AppTextStyles.bodySmall.copyWith(
                            color: AppColors.textTertiary,
                          ),
                        ),
                      ],
                    ),
                  ],
                ),
              ),
              InkWell(
                onTap: _showSettings,
                borderRadius: BorderRadius.circular(12),
                child: Container(
                  padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 8),
                  decoration: BoxDecoration(
                    color: AppColors.background,
                    borderRadius: BorderRadius.circular(12),
                    border: Border.all(color: AppColors.primary.withOpacity(0.12)),
                  ),
                  child: Row(
                    children: [
                      Icon(Icons.visibility, color: AppColors.primary, size: 16),
                      const SizedBox(width: 6),
                      Text(
                        'Preview',
                        style: AppTextStyles.bodySmall.copyWith(
                          color: AppColors.primary,
                          fontWeight: FontWeight.w600,
                        ),
                      ),
                    ],
                  ),
                ),
              ),
            ],
          ),
          const SizedBox(height: 16),
          Row(
            children: [
              _buildHeaderStat(Icons.bolt, 'Score', '92'),
              _buildHeaderDivider(),
              _buildHeaderStat(Icons.people_alt, 'Friends', '38'),
              _buildHeaderDivider(),
              _buildHeaderStat(Icons.camera_alt, 'Photos', '6'),
            ],
          ),
        ],
      ),
    );
  }

  Widget _buildHeaderStat(IconData icon, String label, String value) {
    return Expanded(
      child: Row(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          Container(
            width: 28,
            height: 28,
            decoration: BoxDecoration(
              color: AppColors.background,
              borderRadius: BorderRadius.circular(8),
              border: Border.all(color: AppColors.primary.withOpacity(0.12)),
            ),
            child: Icon(icon, color: AppColors.primary, size: 16),
          ),
          const SizedBox(width: 8),
          Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(
                value,
                style: AppTextStyles.bodyLarge.copyWith(
                  color: AppColors.textPrimary,
                  fontWeight: FontWeight.w700,
                ),
              ),
              Text(
                label,
                style: AppTextStyles.bodySmall.copyWith(
                  color: AppColors.textTertiary,
                ),
              ),
            ],
          ),
        ],
      ),
    );
  }

  Widget _buildHeaderDivider() {
    return Container(
      width: 1,
      height: 28,
      margin: const EdgeInsets.symmetric(horizontal: 6),
      color: AppColors.primary.withOpacity(0.10),
    );
  }

  Widget _buildPhotosSection() {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Row(
          children: [
            Row(
              children: [
                Container(
                  width: 8,
                  height: 8,
                  decoration: const BoxDecoration(
                    color: AppColors.primary,
                    shape: BoxShape.circle,
                  ),
                ),
                const SizedBox(width: 8),
                Text(
                  'My photos (6)',
                  style: AppTextStyles.heading3.copyWith(
                    color: AppColors.textPrimary,
                    fontWeight: FontWeight.bold,
                  ),
                ),
              ],
            ),
            const Spacer(),
            TextButton.icon(
              onPressed: _addPhoto,
              icon: const Icon(Icons.add, color: AppColors.primary, size: 18),
              label: Text(
                'Add',
                style: AppTextStyles.bodyMedium.copyWith(
                  color: AppColors.primary,
                  fontWeight: FontWeight.w600,
                ),
              ),
              style: TextButton.styleFrom(
                padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 8),
                shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(12),
                  side: BorderSide(color: AppColors.primary.withOpacity(0.18)),
                ),
                backgroundColor: AppColors.background,
              ),
            ),
          ],
        ),
        const SizedBox(height: 12),
        SizedBox(
          height: 140,
          child: ListView.builder(
            scrollDirection: Axis.horizontal,
            itemCount: 6,
            itemBuilder: (context, index) {
              return GestureDetector(
                onTap: () => _viewPhoto(index),
                child: Container(
                  width: 110,
                  margin: const EdgeInsets.only(right: 12),
                  decoration: BoxDecoration(
                    borderRadius: BorderRadius.circular(AppSizes.radiusM),
                    boxShadow: [
                      BoxShadow(
                        color: Colors.black.withOpacity(0.2),
                        blurRadius: 8,
                        offset: const Offset(0, 4),
                      ),
                    ],
                  ),
                  child: ClipRRect(
                    borderRadius: BorderRadius.circular(AppSizes.radiusM),
                    child: Stack(
                      children: [
                        Image.asset(
                          'assets/images/profil/${index + 1}.png',
                          width: 110,
                          height: 140,
                          fit: BoxFit.cover,
                          errorBuilder: (context, error, stackTrace) {
                            return Container(
                              width: 110,
                              height: 140,
                              color: AppColors.surface,
                              child: const Center(
                                child: Icon(
                                  Icons.person,
                                  color: AppColors.textPrimary,
                                  size: 40,
                                ),
                              ),
                            );
                          },
                        ),
                        // Overlay with photo number
                        Positioned(
                          top: 8,
                          left: 8,
                          child: Container(
                            padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 4),
                            decoration: BoxDecoration(
                              color: Colors.black.withOpacity(0.6),
                              borderRadius: BorderRadius.circular(12),
                            ),
                            child: Text(
                              '${index + 1}',
                              style: const TextStyle(
                                color: Colors.white,
                                fontSize: 12,
                                fontWeight: FontWeight.bold,
                              ),
                            ),
                          ),
                        ),
                        // Main photo indicator
                        if (index == 0)
                          Positioned(
                            top: 8,
                            right: 8,
                            child: Container(
                              padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 4),
                              decoration: BoxDecoration(
                                color: AppColors.primary,
                                borderRadius: BorderRadius.circular(12),
                              ),
                              child: const Text(
                                'Main',
                                style: TextStyle(
                                  color: Colors.white,
                                  fontSize: 10,
                                  fontWeight: FontWeight.bold,
                                ),
                              ),
                            ),
                          ),
                        // Quick action camera icon (tap to add photo)
                        Positioned(
                          bottom: 8,
                          right: 8,
                          child: InkWell(
                            onTap: _addPhoto,
                            customBorder: const CircleBorder(),
                            child: Container(
                              width: 28,
                              height: 28,
                              decoration: BoxDecoration(
                                color: Colors.black.withOpacity(0.45),
                                shape: BoxShape.circle,
                                border: Border.all(color: Colors.white.withOpacity(0.6), width: 1),
                              ),
                              child: const Icon(Icons.camera_alt, color: Colors.white, size: 16),
                            ),
                          ),
                        ),
                      ],
                    ),
                  ),
                ),
              );
            },
          ),
        ),
      ],
    );
  }

  Widget _buildVerificationSection() {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Row(
          children: [
            const Icon(Icons.verified_user, color: AppColors.primary, size: 18),
            const SizedBox(width: 8),
            Text(
              'Verification',
              style: AppTextStyles.heading3.copyWith(
                color: AppColors.textPrimary,
                fontWeight: FontWeight.bold,
              ),
            ),
          ],
        ),
        const SizedBox(height: 12),
        InkWell(
          onTap: _toggleVerification,
          child: Container(
            width: double.infinity,
            padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 12),
            decoration: BoxDecoration(
              color: AppColors.surface,
              borderRadius: BorderRadius.circular(12),
              border: Border.all(color: AppColors.primary.withOpacity(0.2)),
            ),
            child: Row(
              children: [
              const Icon(Icons.star, color: AppColors.primary, size: 20),
              const SizedBox(width: 12),
              Text(
                'Verified account',
                style: AppTextStyles.bodyLarge.copyWith(
                  color: AppColors.textPrimary,
                ),
              ),
              const Spacer(),
              const Icon(Icons.check_circle, color: AppColors.primary, size: 20),
              ],
            ),
          ),
        ),
                      ],
    );
  }

  Widget _buildBiographySection() {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Row(
          children: [
            const Icon(Icons.menu_book, color: AppColors.primary, size: 18),
            const SizedBox(width: 8),
            Text(
              'Biography',
              style: AppTextStyles.heading3.copyWith(
                color: AppColors.textPrimary,
                fontWeight: FontWeight.bold,
              ),
            ),
          ],
        ),
        const SizedBox(height: 12),
        InkWell(
          onTap: () => _openTextEditor(title: 'Biography', initial: 'Siga-me em / Follow me / Sigueme en TikTok: @Devdhia'),
          child: Container(
            width: double.infinity,
            padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 12),
            decoration: BoxDecoration(
              color: AppColors.surface,
              borderRadius: BorderRadius.circular(12),
              border: Border.all(color: AppColors.primary.withOpacity(0.2)),
            ),
            child: Row(
            children: [
              Expanded(
                child: Text(
                  'Siga-me em / Follow me / Sigueme en TikTok: @Devdhia',
                  style: AppTextStyles.bodyMedium.copyWith(
                    color: AppColors.textPrimary,
                  ),
                ),
              ),
              const Icon(Icons.arrow_forward_ios, color: AppColors.textPrimary, size: 16),
            ],
            ),
          ),
        ),
      ],
    );
  }

  Widget _buildLanguagesSection() {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
                children: [
        Row(
          children: [
            const Icon(Icons.translate, color: AppColors.primary, size: 18),
            const SizedBox(width: 8),
            Text(
              'Languages',
              style: AppTextStyles.heading3.copyWith(
                color: AppColors.textPrimary,
                fontWeight: FontWeight.bold,
              ),
            ),
          ],
        ),
        const SizedBox(height: 12),
        InkWell(
          onTap: () => _openLanguagesEditor(),
          child: Container(
            width: double.infinity,
            padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 12),
            decoration: BoxDecoration(
              color: AppColors.surface,
              borderRadius: BorderRadius.circular(12),
              border: Border.all(color: AppColors.primary.withOpacity(0.2)),
            ),
            child: Column(
              children: [
              _buildLanguageRow('Native', [
                _buildLanguageItem('🇪🇸', 4),
                _buildLanguageItem('🇧🇷', 4),
              ]),
              const SizedBox(height: 8),
              _buildLanguageRow('Learning', [
                _buildLanguageItem('🇪🇸', 2),
                _buildLanguageItem('🇧🇷', 2),
                _buildLanguageItem('🇷🇺', 2),
              ]),
            ],
          ),
        ),
      ),
                            ],
    );
  }

  Widget _buildLanguageRow(String title, List<Widget> languages) {
    return Row(
      children: [
        Text(
          title,
          style: AppTextStyles.bodyMedium.copyWith(
            color: AppColors.textPrimary,
          ),
        ),
        const SizedBox(width: 12),
        ...languages,
        const Spacer(),
        const Icon(Icons.arrow_forward_ios, color: AppColors.textPrimary, size: 16),
      ],
    );
  }

  Widget _buildLanguageItem(String flag, int level) {
    return Row(
      children: [
        Text(flag, style: const TextStyle(fontSize: 16)),
        const SizedBox(width: 4),
        ...List.generate(4, (index) => Container(
          width: 3,
          height: 12,
          margin: const EdgeInsets.only(right: 2),
                          decoration: BoxDecoration(
            color: index < level ? AppColors.primary : AppColors.textTertiary,
            borderRadius: BorderRadius.circular(1),
          ),
        )),
        const SizedBox(width: 8),
      ],
    );
  }

  Widget _buildVibeSection() {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
        Row(
          children: [
            const Icon(Icons.mood, color: AppColors.primary, size: 18),
            const SizedBox(width: 8),
            Text(
              'Your vibe',
              style: AppTextStyles.heading3.copyWith(
                color: AppColors.textPrimary,
                fontWeight: FontWeight.bold,
              ),
            ),
          ],
        ),
        const SizedBox(height: 12),
        InkWell(
          onTap: () => _pickVibe(),
          child: Container(
            width: double.infinity,
            padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 12),
            decoration: BoxDecoration(
              color: AppColors.surface,
              borderRadius: BorderRadius.circular(12),
              border: Border.all(color: AppColors.primary.withOpacity(0.2)),
            ),
            child: Row(
            children: [
              const Text('👥', style: TextStyle(fontSize: 20)),
              const SizedBox(width: 12),
              Text(
                'Friends',
                style: AppTextStyles.bodyLarge.copyWith(
                  color: AppColors.textPrimary,
                ),
              ),
              const Spacer(),
              const Icon(Icons.arrow_forward_ios, color: AppColors.textPrimary, size: 16),
            ],
            ),
          ),
        ),
      ],
    );
  }

  Widget _buildInterestsGrid() {
    final interests = [
      {'icon': Icons.movie, 'text': 'Comedy'},
      {'icon': Icons.favorite, 'text': 'Romance'},
      {'icon': Icons.music_note, 'text': 'Pop'},
      {'icon': Icons.music_note, 'text': 'Rock'},
      {'icon': Icons.music_note, 'text': 'Hip Hop'},
      {'icon': Icons.music_note, 'text': 'K-pop'},
      {'icon': Icons.music_note, 'text': 'Latine'},
      {'icon': Icons.music_note, 'text': 'Metal'},
      {'icon': Icons.music_note, 'text': 'Techno'},
      {'icon': Icons.music_note, 'text': 'Afro'},
      {'icon': Icons.pool, 'text': 'Natation'},
      {'icon': Icons.camera_alt, 'text': 'Photographie'},
      {'icon': Icons.games, 'text': 'Video games'},
      {'icon': Icons.language, 'text': 'Langues'},
      {'icon': Icons.casino, 'text': 'Board games'},
      {'icon': Icons.local_pizza, 'text': 'Pizza'},
      {'icon': Icons.set_meal, 'text': 'Fruits de mer'},
      {'icon': Icons.local_drink, 'text': 'Beer'},
      {'icon': Icons.wine_bar, 'text': 'Vin'},
      {'icon': Icons.local_cafe, 'text': 'Coffee'},
    ];

    return Wrap(
      spacing: 8,
      runSpacing: 8,
      children: interests.map((interest) {
    return Container(
          padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 8),
      decoration: BoxDecoration(
            color: AppColors.surface,
            borderRadius: BorderRadius.circular(20),
            border: Border.all(color: AppColors.primary.withOpacity(0.2)),
          ),
          child: Row(
            mainAxisSize: MainAxisSize.min,
            children: [
              Icon(
                interest['icon'] as IconData,
                color: AppColors.primary,
                size: 16,
              ),
              const SizedBox(width: 6),
              Text(
                interest['text'] as String,
                style: AppTextStyles.bodyMedium.copyWith(
                  color: AppColors.textPrimary,
                ),
              ),
            ],
          ),
        );
      }).toList(),
    );
  }

  Widget _buildPersonalitySection() {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Row(
          children: [
            const Icon(Icons.psychology, color: AppColors.primary, size: 18),
            const SizedBox(width: 8),
            Text(
              'Personality Type',
              style: AppTextStyles.heading3.copyWith(
                color: AppColors.textPrimary,
                fontWeight: FontWeight.bold,
              ),
            ),
            const Spacer(),
            const Icon(Icons.arrow_forward_ios, color: AppColors.textPrimary, size: 16),
          ],
        ),
        const SizedBox(height: 12),
        InkWell(
          onTap: () => _openTextEditor(title: 'Personality Type', initial: 'Add your personality type!'),
          child: Container(
            width: double.infinity,
            padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 12),
            decoration: BoxDecoration(
              color: AppColors.surface,
              borderRadius: BorderRadius.circular(12),
              border: Border.all(color: AppColors.primary.withOpacity(0.2)),
            ),
            child:             Text(
              'Add your personality type!',
              style: AppTextStyles.bodyMedium.copyWith(
                color: AppColors.textTertiary,
              ),
            ),
          ),
        ),
      ],
    );
  }

  Widget _buildSocialNetworksSection() {
    return Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
        Row(
          children: [
            const Icon(Icons.share, color: AppColors.primary, size: 18),
            const SizedBox(width: 8),
            Text(
              'Social networks',
              style: AppTextStyles.heading3.copyWith(
                color: AppColors.textPrimary,
                fontWeight: FontWeight.bold,
              ),
            ),
            const Spacer(),
            const Icon(Icons.arrow_forward_ios, color: AppColors.textPrimary, size: 16),
          ],
        ),
        const SizedBox(height: 12),
        Column(
          children: [
            _buildSocialNetworkItem(Icons.camera_alt, 'Instagram', 'DhiaEddineSaied'),
            _buildSocialNetworkItem(Icons.camera_alt, 'Snapchat', 'aucun'),
            _buildSocialNetworkItem(Icons.music_note, 'TikTok', '@Devdhia'),
          ],
        ),
      ],
    );
  }

  Widget _buildSocialNetworkItem(IconData icon, String platform, String username) {
    return InkWell(
      onTap: () async {
        await Clipboard.setData(ClipboardData(text: username));
        if (!mounted) return;
        ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(
            content: Text('$platform copied: $username'),
            backgroundColor: AppColors.success,
            duration: const Duration(seconds: 1),
          ),
        );
      },
      child: Container(
        width: double.infinity,
        margin: const EdgeInsets.only(bottom: 8),
        padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 12),
        decoration: BoxDecoration(
          color: AppColors.surface,
          borderRadius: BorderRadius.circular(AppSizes.radiusM),
          border: Border.all(color: AppColors.primary.withOpacity(0.2)),
        ),
        child: Row(
          children: [
            Icon(icon, color: AppColors.textPrimary, size: 20),
            const SizedBox(width: 12),
            Text(
              platform,
              style: AppTextStyles.bodyMedium.copyWith(
                color: AppColors.textPrimary,
              ),
            ),
            const SizedBox(width: 8),
            Text(
              username,
              style: AppTextStyles.bodyMedium.copyWith(
                color: AppColors.textTertiary,
              ),
            ),
          ],
        ),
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

  void _toggleVerification() {
    ScaffoldMessenger.of(context).showSnackBar(
      const SnackBar(
        content: Text('Verification section opened'),
        backgroundColor: AppColors.info,
      ),
    );
  }

  void _openTextEditor({required String title, required String initial}) {
    final controller = TextEditingController(text: initial);
    showDialog(
      context: context,
      builder: (context) => AlertDialog(
        backgroundColor: AppColors.surface,
        title: Text(title, style: AppTextStyles.heading3.copyWith(color: AppColors.textPrimary)),
        content: TextField(
          controller: controller,
          maxLines: 4,
          decoration: InputDecoration(
            border: OutlineInputBorder(borderRadius: BorderRadius.circular(AppSizes.radiusM)),
          ),
        ),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(context),
            child: Text('Cancel', style: AppTextStyles.bodyMedium.copyWith(color: AppColors.textTertiary)),
          ),
          ElevatedButton(
            onPressed: () {
              Navigator.pop(context);
              ScaffoldMessenger.of(context).showSnackBar(
                const SnackBar(content: Text('Saved'), backgroundColor: AppColors.success),
              );
            },
            style: ElevatedButton.styleFrom(backgroundColor: AppColors.primary, foregroundColor: Colors.white),
            child: const Text('Save'),
          ),
        ],
      ),
    );
  }

  void _openLanguagesEditor() {
    _openTextEditor(title: 'Languages', initial: 'Edit your languages and levels.');
  }

  void _pickVibe() {
    showModalBottomSheet(
      context: context,
      backgroundColor: AppColors.surface,
      shape: const RoundedRectangleBorder(
        borderRadius: BorderRadius.vertical(top: Radius.circular(20)),
      ),
      builder: (context) => SafeArea(
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            ListTile(
              leading: const Text('🎉', style: TextStyle(fontSize: 20)),
              title: const Text('Party'),
              onTap: () { Navigator.pop(context); },
            ),
            ListTile(
              leading: const Text('👥', style: TextStyle(fontSize: 20)),
              title: const Text('Friends'),
              onTap: () { Navigator.pop(context); },
            ),
            ListTile(
              leading: const Text('💼', style: TextStyle(fontSize: 20)),
              title: const Text('Pro'),
              onTap: () { Navigator.pop(context); },
            ),
          ],
        ),
      ),
    );
  }

  void _addPhoto() {
    showModalBottomSheet(
      context: context,
      backgroundColor: AppColors.surface,
      shape: const RoundedRectangleBorder(
        borderRadius: BorderRadius.vertical(top: Radius.circular(20)),
      ),
      builder: (context) => Container(
        padding: const EdgeInsets.all(20),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            Container(
              width: 40,
              height: 4,
              decoration: BoxDecoration(
                color: AppColors.textTertiary,
                borderRadius: BorderRadius.circular(2),
              ),
            ),
            const SizedBox(height: 20),
            Text(
              'Add a photo',
              style: AppTextStyles.heading3.copyWith(
                color: AppColors.textPrimary,
                fontWeight: FontWeight.bold,
              ),
            ),
            const SizedBox(height: 20),
            Row(
              children: [
                Expanded(
                  child: _buildPhotoOption(
                    icon: Icons.camera_alt,
                    title: 'Take a photo',
                    onTap: () {
                      Navigator.pop(context);
                      _takePhoto();
                    },
                  ),
                ),
                const SizedBox(width: 16),
                Expanded(
                  child: _buildPhotoOption(
                    icon: Icons.photo_library,
                    title: 'Gallery',
                    onTap: () {
                      Navigator.pop(context);
                      _pickFromGallery();
                    },
                  ),
                ),
              ],
            ),
            const SizedBox(height: 20),
          ],
        ),
      ),
    );
  }

  Widget _buildPhotoOption({
    required IconData icon,
    required String title,
    required VoidCallback onTap,
  }) {
    return InkWell(
      onTap: onTap,
      child: Container(
        padding: const EdgeInsets.all(16),
        decoration: BoxDecoration(
          color: AppColors.background,
          borderRadius: BorderRadius.circular(AppSizes.radiusM),
          border: Border.all(
            color: AppColors.textTertiary.withOpacity(0.3),
          ),
        ),
        child: Column(
          children: [
            Icon(
              icon,
              color: AppColors.primary,
              size: 32,
            ),
            const SizedBox(height: 8),
            Text(
              title,
              style: AppTextStyles.bodyMedium.copyWith(
                color: AppColors.textPrimary,
                fontWeight: FontWeight.w500,
              ),
              textAlign: TextAlign.center,
            ),
          ],
        ),
      ),
    );
  }

  void _takePhoto() {
    ScaffoldMessenger.of(context).showSnackBar(
      const SnackBar(
        content: Text('Photo capture feature to be implemented'),
        backgroundColor: AppColors.info,
      ),
    );
  }

  void _pickFromGallery() {
    ScaffoldMessenger.of(context).showSnackBar(
      const SnackBar(
        content: Text('Gallery selection feature to be implemented'),
        backgroundColor: AppColors.info,
      ),
    );
  }

  void _viewPhoto(int index) {
    Navigator.of(context).push(
      MaterialPageRoute(
        builder: (context) => PhotoViewerScreen(
          photos: List.generate(6, (i) => 'assets/images/profil/${i + 1}.png'),
          initialIndex: index,
        ),
      ),
    );
  }
}
