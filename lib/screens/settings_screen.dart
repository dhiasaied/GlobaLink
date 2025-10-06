import 'package:flutter/material.dart';
import '../constants/app_constants.dart';
import '../widgets/animated_background.dart';
import 'background_demo_screen.dart';

class SettingsScreen extends StatefulWidget {
  const SettingsScreen({super.key});

  @override
  State<SettingsScreen> createState() => _SettingsScreenState();
}

class _SettingsScreenState extends State<SettingsScreen> {
  bool _isVisibleInSwipes = true;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,
      body: AnimatedBackground(
        type: AnimationType.particles,
        primaryColor: AppColors.primary,
        secondaryColor: AppColors.secondary,
        particleCount: 20,
        animationSpeed: 0.5,
        child: Scaffold(
          appBar: AppBar(
        leading: IconButton(
          onPressed: () => Navigator.of(context).pop(),
          icon: const Icon(Icons.arrow_back),
        ),
        title: const Text('Settings'),
        centerTitle: true,
        ),
        body: SingleChildScrollView(
        padding: const EdgeInsets.all(AppSizes.paddingM),
        child: Column(
          children: [
            

            // Quick Actions
            _buildQuickActions(),
            const SizedBox(height: 24),

            // Visibility Section
            _buildSectionLabel('Privacy'),
            // Visibility Setting
            _buildVisibilityCard(),
            const SizedBox(height: 16),
            
            // Account and Preferences Section
            _buildSectionLabel('Account and preferences'),
            _buildAccountSection(),
            const SizedBox(height: 16),
            
            // Legal and Safety Section
            _buildSectionLabel('Legal and security'),
            _buildLegalSection(),
            const SizedBox(height: 16),
            
            // Demo Section
            _buildSectionLabel('Experiences'),
            _buildDemoSection(),
            const SizedBox(height: 16),
            
            // Account Actions Section
            _buildSectionLabel('Account'),
            _buildAccountActionsSection(),
            const SizedBox(height: 32),
            
            // Footer
            _buildFooter(),
          ],
          ),
        ),
        ),
      ),
    );
  }

  Widget _buildSectionLabel(String text) {
    return Align(
      alignment: Alignment.centerLeft,
      child: Padding(
        padding: const EdgeInsets.only(bottom: 8),
        child: Text(
          text,
          style: AppTextStyles.bodySmall.copyWith(
            color: AppColors.textSecondary,
            fontWeight: FontWeight.w600,
            letterSpacing: 0.2,
          ),
        ),
      ),
    );
  }

  

  Widget _buildQuickActions() {
    return Row(
      children: [
        _buildActionChip(
          icon: Icons.edit,
          label: 'Edit',
          onTap: _navigateToAccount,
        ),
        const SizedBox(width: 12),
        _buildActionChip(
          icon: Icons.security,
          label: 'Security',
          onTap: _navigateToSafety,
        ),
        const SizedBox(width: 12),
        _buildActionChip(
          icon: Icons.help_outline,
          label: 'Help',
          onTap: _navigateToContact,
        ),
      ],
    );
  }

  Widget _buildActionChip({
    required IconData icon,
    required String label,
    required VoidCallback onTap,
  }) {
    return Expanded(
      child: InkWell(
        onTap: onTap,
        borderRadius: BorderRadius.circular(14),
        child: Container(
          height: 44,
          decoration: AppDecorations.surfaceOutline.copyWith(
            borderRadius: BorderRadius.circular(14),
          ),
          padding: const EdgeInsets.symmetric(horizontal: 12),
          child: Row(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              Icon(icon, size: 18, color: AppColors.textPrimary),
              const SizedBox(width: 8),
              Flexible(
                child: Text(
                  label,
                  overflow: TextOverflow.ellipsis,
                  style: AppTextStyles.bodyMedium.copyWith(fontWeight: FontWeight.w600),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }

  Widget _buildVisibilityCard() {
    return Container(
      width: double.infinity,
      padding: const EdgeInsets.all(AppSizes.paddingM),
      decoration: AppDecorations.surfaceOutline,
      child: Row(
        children: [
          Container(
            height: 40,
            width: 40,
            decoration: BoxDecoration(
              color: AppColors.primary.withOpacity(0.12),
              borderRadius: BorderRadius.circular(12),
            ),
            child: const Icon(Icons.visibility, color: AppColors.primary, size: 22),
          ),
          const SizedBox(width: 12),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text('Show me in swipes', style: AppTextStyles.bodyLarge.copyWith(fontWeight: FontWeight.w600)),
                const SizedBox(height: 2),
                Text(_isVisibleInSwipes ? 'Your profile is visible during swipes' : 'Your profile is hidden from swipes', style: AppTextStyles.bodySmall),
              ],
            ),
          ),
          Switch(
            value: _isVisibleInSwipes,
            onChanged: (value) {
              setState(() {
                _isVisibleInSwipes = value;
              });
            },
            activeColor: AppColors.primary,
          ),
        ],
      ),
    );
  }

  Widget _buildAccountSection() {
    return Container(
      width: double.infinity,
      padding: const EdgeInsets.all(AppSizes.paddingM),
      decoration: AppDecorations.surfaceOutline,
      child: Column(
        children: [
          _buildSettingsItem(
            icon: Icons.person,
            iconColor: AppColors.primary,
            title: 'Account',
            onTap: () => _navigateToAccount(),
          ),
          const Divider(height: 1),
          _buildSettingsItem(
            icon: Icons.notifications,
            iconColor: AppColors.primary,
            title: 'Notifications',
            onTap: () => _navigateToNotifications(),
          ),
          const Divider(height: 1),
          _buildSettingsItem(
            icon: Icons.language,
            iconColor: AppColors.primary,
            title: 'Translation',
            onTap: () => _navigateToTranslation(),
          ),
        ],
      ),
    );
  }

  Widget _buildLegalSection() {
    return Container(
      width: double.infinity,
      padding: const EdgeInsets.all(AppSizes.paddingM),
      decoration: AppDecorations.surfaceOutline,
      child: Column(
        children: [
          _buildSettingsItem(
            icon: Icons.chat_bubble_outline,
            iconColor: AppColors.primary,
            title: 'Contact us',
            onTap: () => _navigateToContact(),
          ),
          const Divider(height: 1),
          _buildSettingsItem(
            icon: Icons.description,
            iconColor: AppColors.primary,
            title: 'Terms of use',
            onTap: () => _navigateToTerms(),
          ),
          const Divider(height: 1),
          _buildSettingsItem(
            icon: Icons.lock,
            iconColor: AppColors.primary,
            title: 'Privacy policy',
            onTap: () => _navigateToPrivacy(),
          ),
          const Divider(height: 1),
          _buildSettingsItem(
            icon: Icons.security,
            iconColor: AppColors.primary,
            title: 'Safety tips',
            onTap: () => _navigateToSafety(),
          ),
        ],
      ),
    );
  }

  Widget _buildDemoSection() {
    return Container(
      width: double.infinity,
      padding: const EdgeInsets.all(AppSizes.paddingM),
      decoration: AppDecorations.surfaceOutline,
      child: Column(
        children: [
          _buildSettingsItem(
            icon: Icons.auto_awesome,
            iconColor: AppColors.primary,
            title: 'Animated Backgrounds Demo',
            onTap: () => Navigator.of(context).push(
              MaterialPageRoute(
                builder: (context) => const BackgroundDemoScreen(),
              ),
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildAccountActionsSection() {
    return Container(
      width: double.infinity,
      padding: const EdgeInsets.all(AppSizes.paddingM),
      decoration: AppDecorations.surfaceOutline,
      child: Column(
        children: [
          _buildSettingsItem(
            icon: Icons.bedtime,
            iconColor: AppColors.primary,
            title: 'Suspend my account',
            onTap: () => _suspendAccount(),
          ),
          const Divider(height: 1),
          _buildSettingsItem(
            icon: Icons.logout,
            iconColor: AppColors.primary,
            title: 'Log out',
            onTap: () => _logout(),
          ),
        ],
      ),
    );
  }

  Widget _buildSettingsItem({
    required IconData icon,
    required Color iconColor,
    required String title,
    required VoidCallback onTap,
  }) {
    return InkWell(
      onTap: onTap,
      borderRadius: BorderRadius.circular(12),
      child: Padding(
        padding: const EdgeInsets.symmetric(vertical: 12),
        child: Row(
          children: [
            Container(
              height: 40,
              width: 40,
              decoration: BoxDecoration(
                color: iconColor.withOpacity(0.12),
                borderRadius: BorderRadius.circular(12),
              ),
              child: Icon(
                icon,
                color: iconColor,
                size: 22,
              ),
            ),
            const SizedBox(width: 16),
            Expanded(
              child: Text(
                title,
                style: AppTextStyles.bodyLarge.copyWith(fontWeight: FontWeight.w600),
              ),
            ),
            const Icon(Icons.arrow_forward_ios, size: 16),
          ],
        ),
      ),
    );
  }

  Widget _buildFooter() {
    return const Center(
      child: Row(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          Text(
            'Made with Love',
            style: const TextStyle(
              fontSize: 14,
              fontWeight: FontWeight.normal,
              color: AppColors.textPrimary,
            ),
          ),
          SizedBox(width: 4),
          Text(
            '💜',
            style: TextStyle(fontSize: 16),
          ),
        ],
      ),
    );
  }

  // Navigation methods
  void _navigateToAccount() {
    showDialog(
      context: context,
      builder: (context) => AlertDialog(
        backgroundColor: AppColors.surface,
        title: Text('Account', style: AppTextStyles.heading3.copyWith(color: AppColors.textPrimary)),
        content: Text('Here you can manage your account information.', style: AppTextStyles.bodyMedium.copyWith(color: AppColors.textSecondary)),
        actions: [
          TextButton(onPressed: () => Navigator.of(context).pop(), child: const Text('Close')),
        ],
      ),
    );
  }

  void _navigateToNotifications() {
    showDialog(
      context: context,
      builder: (context) => AlertDialog(
        backgroundColor: AppColors.surface,
        title: Text('Notifications', style: AppTextStyles.heading3.copyWith(color: AppColors.textPrimary)),
        content: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            SwitchListTile(
              value: true,
              onChanged: (_) {},
              title: const Text('Messages'),
              activeColor: AppColors.primary,
            ),
            SwitchListTile(
              value: true,
              onChanged: (_) {},
              title: const Text('New friends'),
              activeColor: AppColors.primary,
            ),
          ],
        ),
        actions: [
          TextButton(onPressed: () => Navigator.of(context).pop(), child: const Text('Close')),
        ],
      ),
    );
  }

  void _navigateToTranslation() {
    showDialog(
      context: context,
      builder: (context) => AlertDialog(
        backgroundColor: AppColors.surface,
        title: Text('Translation', style: AppTextStyles.heading3.copyWith(color: AppColors.textPrimary)),
        content: Column(
          mainAxisSize: MainAxisSize.min,
          children: const [
            ListTile(title: Text('Auto-translate messages')), 
            ListTile(title: Text('Default language: English')),
          ],
        ),
        actions: [
          TextButton(onPressed: () => Navigator.of(context).pop(), child: const Text('Close')),
        ],
      ),
    );
  }

  void _navigateToContact() {
    showDialog(
      context: context,
      builder: (context) => AlertDialog(
        backgroundColor: AppColors.surface,
        title: Text('Contact us', style: AppTextStyles.heading3.copyWith(color: AppColors.textPrimary)),
        content: Text('Email: support@globalink.app', style: AppTextStyles.bodyMedium.copyWith(color: AppColors.textSecondary)),
        actions: [
          TextButton(onPressed: () => Navigator.of(context).pop(), child: const Text('Close')),
        ],
      ),
    );
  }

  void _navigateToTerms() {
    showDialog(
      context: context,
      builder: (context) => AlertDialog(
        backgroundColor: AppColors.surface,
        title: Text('Terms of use', style: AppTextStyles.heading3.copyWith(color: AppColors.textPrimary)),
        content: Text('Terms preview...', style: AppTextStyles.bodyMedium.copyWith(color: AppColors.textSecondary)),
        actions: [
          TextButton(onPressed: () => Navigator.of(context).pop(), child: const Text('Close')),
        ],
      ),
    );
  }

  void _navigateToPrivacy() {
    showDialog(
      context: context,
      builder: (context) => AlertDialog(
        backgroundColor: AppColors.surface,
        title: Text('Privacy policy', style: AppTextStyles.heading3.copyWith(color: AppColors.textPrimary)),
        content: Text('Privacy preview...', style: AppTextStyles.bodyMedium.copyWith(color: AppColors.textSecondary)),
        actions: [
          TextButton(onPressed: () => Navigator.of(context).pop(), child: const Text('Close')),
        ],
      ),
    );
  }

  void _navigateToSafety() {
    showDialog(
      context: context,
      builder: (context) => AlertDialog(
        backgroundColor: AppColors.surface,
        title: Text('Safety tips', style: AppTextStyles.heading3.copyWith(color: AppColors.textPrimary)),
        content: Text('Stay safe and respectful.', style: AppTextStyles.bodyMedium.copyWith(color: AppColors.textSecondary)),
        actions: [
          TextButton(onPressed: () => Navigator.of(context).pop(), child: const Text('Close')),
        ],
      ),
    );
  }

  void _suspendAccount() {
    showDialog(
      context: context,
      builder: (context) => AlertDialog(
        backgroundColor: AppColors.surface,
        title: Text(
          'Suspend my account',
          style: AppTextStyles.heading3.copyWith(
            color: AppColors.textPrimary,
          ),
        ),
        content: Text(
          'Are you sure you want to suspend your account? This action can be canceled later.',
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
                  content: Text('Account suspended'),
                  backgroundColor: AppColors.warning,
                ),
              );
            },
            style: ElevatedButton.styleFrom(
              backgroundColor: AppColors.warning,
              foregroundColor: Colors.white,
            ),
            child: const Text('Suspend'),
          ),
        ],
      ),
    );
  }

  void _logout() {
    showDialog(
      context: context,
      builder: (context) => AlertDialog(
        backgroundColor: AppColors.surface,
        title: Text(
          'Log out',
          style: AppTextStyles.heading3.copyWith(
            color: AppColors.textPrimary,
          ),
        ),
        content: Text(
          'Are you sure you want to log out?',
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
                  content: Text('Logging out...'),
                  backgroundColor: AppColors.error,
                ),
              );
            },
            style: ElevatedButton.styleFrom(
              backgroundColor: AppColors.error,
              foregroundColor: Colors.white,
            ),
            child: const Text('Log out'),
          ),
        ],
      ),
    );
  }
}
