import 'package:flutter/material.dart';
import 'dart:async';
import '../constants/app_constants.dart';
import '../widgets/animated_background.dart';

class FriendsTab extends StatefulWidget {
  const FriendsTab({super.key});

  @override
  State<FriendsTab> createState() => _FriendsTabState();
}

class _FriendsTabState extends State<FriendsTab> {
  // Mock data for active friends
  final List<Map<String, dynamic>> _activeFriends = [
    {'name': 'Francia', 'isOnline': true, 'hasStory': true, 'isVerified': true},
    {'name': 'Keytee', 'isOnline': true, 'hasStory': false, 'isVerified': false},
    {'name': 'Paul', 'isOnline': true, 'hasStory': false, 'isVerified': false},
    {'name': 'Zack', 'isOnline': false, 'hasStory': false, 'isVerified': false},
  ];

  // Mock data for new friends
  final List<Map<String, dynamic>> _newFriends = [
    {'name': 'Francia', 'isAdd': false},
    {'name': 'Keytee', 'isAdd': false},
    {'name': 'Paul', 'isAdd': false},
  ];

  // Friend requests with countdown
  final List<_FriendRequest> _friendRequests = [
    _FriendRequest(
      name: 'Zack',
      hasNotification: true,
      remaining: _FriendsTabState._parseDuration('13:33:17'),
    ),
  ];

  Timer? _ticker;

  // Helper method to get image path for friend
  String _getFriendImagePath(String name) {
    return 'assets/images/friends/$name.png';
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,
      body: AnimatedBackground(
        type: AnimationType.geometric,
        primaryColor: AppColors.primary,
        secondaryColor: AppColors.secondary,
        particleCount: 0,
        animationSpeed: 0.7,
        child: Scaffold(
          appBar: AppBar(
        backgroundColor: AppColors.surface,
        title: Text(
          'Friends',
          style: AppTextStyles.heading3.copyWith(
            color: AppColors.textPrimary,
            fontWeight: FontWeight.bold,
          ),
        ),
        centerTitle: true,
        actions: [
          IconButton(
            onPressed: _showAddFriendDialog,
            icon: const Icon(Icons.person_add, color: AppColors.textPrimary),
          ),
        ],
        ),
        body: SingleChildScrollView(
        padding: const EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            // Active Friends Section
            _buildActiveFriendsSection(),
            const SizedBox(height: 24),
            
            // New Friends Section
            _buildNewFriendsSection(),
            const SizedBox(height: 24),
            
            // Friend Requests Section
            _buildFriendRequestsSection(),
          ],
          ),
        ),
        ),
      ),
    );
  }

  Widget _buildActiveFriendsSection() {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        SizedBox(
          height: 100,
          child: ListView.builder(
            scrollDirection: Axis.horizontal,
            itemCount: _activeFriends.length,
            itemBuilder: (context, index) {
              final friend = _activeFriends[index];
              return Container(
                width: 80,
                margin: const EdgeInsets.only(right: 16),
                child: Column(
                  children: [
                    InkWell(
                      customBorder: const CircleBorder(),
                      onTap: () => _showProfile(friend['name']),
                      child: Stack(
                        children: [
                          Container(
                            width: 60,
                            height: 60,
                            decoration: BoxDecoration(
                              shape: BoxShape.circle,
                              border: Border.all(
                                color: friend['isOnline'] ? Colors.green : Colors.red,
                                width: 3,
                              ),
                            ),
                            child: ClipOval(
                              child: Image.asset(
                                _getFriendImagePath(friend['name']),
                                width: 60,
                                height: 60,
                                fit: BoxFit.cover,
                                errorBuilder: (context, error, stackTrace) {
                                  return CircleAvatar(
                                    backgroundColor: AppColors.surface,
                                    child: Text(
                                      friend['name'][0],
                                      style: const TextStyle(color: AppColors.textPrimary),
                                    ),
                                  );
                                },
                              ),
                            ),
                          ),
                          if (friend['hasStory'])
                            Positioned(
                              bottom: 0,
                              right: 0,
                              child: Container(
                                width: 20,
                                height: 20,
                                decoration: const BoxDecoration(
                                  color: Colors.green,
                                  shape: BoxShape.circle,
                                ),
                                child: const Icon(
                                  Icons.auto_awesome,
                                  color: Colors.white,
                                  size: 12,
                                ),
                              ),
                            ),
                        ],
                      ),
                    ),
                    const SizedBox(height: 8),
                    Text(
                      friend['name'],
                      style: AppTextStyles.caption.copyWith(
                        color: AppColors.textPrimary,
                        fontWeight: FontWeight.w500,
                      ),
                      textAlign: TextAlign.center,
                      maxLines: 1,
                      overflow: TextOverflow.ellipsis,
                    ),
                  ],
                ),
              );
            },
          ),
        ),
      ],
    );
  }

  Widget _buildNewFriendsSection() {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          'Nouveaux amis (348)',
          style: AppTextStyles.heading3.copyWith(
            color: AppColors.textPrimary,
            fontWeight: FontWeight.bold,
          ),
        ),
        const SizedBox(height: 12),
        SizedBox(
          height: 120,
          child: ListView.builder(
            scrollDirection: Axis.horizontal,
            itemCount: _newFriends.length + 1, // +1 for add friends card
            itemBuilder: (context, index) {
              if (index == 0) {
                return _buildAddFriendsCard();
              }
              final friend = _newFriends[index - 1];
              return _buildNewFriendCard(friend);
            },
          ),
        ),
      ],
    );
  }

  Widget _buildAddFriendsCard() {
    return InkWell(
      borderRadius: BorderRadius.circular(AppSizes.radiusM),
      onTap: _showAddFriendDialog,
      child: Container(
        width: 100,
        margin: const EdgeInsets.only(right: 12),
        decoration: BoxDecoration(
          color: AppColors.surface,
          borderRadius: BorderRadius.circular(AppSizes.radiusM),
        ),
        child: Center(
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              const Icon(
                Icons.person_add,
                color: Colors.blue,
                size: 30,
              ),
              const SizedBox(height: 8),
              Text(
                'Ajouter des amis',
                style: AppTextStyles.caption.copyWith(
                  color: AppColors.textPrimary,
                  fontWeight: FontWeight.w500,
                ),
                textAlign: TextAlign.center,
              ),
            ],
          ),
        ),
      ),
    );
  }

  Widget _buildNewFriendCard(Map<String, dynamic> friend) {
    return Container(
      width: 100,
      margin: const EdgeInsets.only(right: 12),
      decoration: BoxDecoration(
        color: AppColors.surface,
        borderRadius: BorderRadius.circular(AppSizes.radiusM),
        border: Border.all(color: AppColors.textTertiary.withOpacity(0.2)),
        boxShadow: [
          BoxShadow(
            color: Colors.black.withOpacity(0.06),
            blurRadius: 12,
            offset: const Offset(0, 6),
          ),
        ],
      ),
      child: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          InkWell(
            customBorder: const CircleBorder(),
            onTap: () => _showProfile(friend['name']),
            child: Container(
              width: 56,
              height: 56,
              decoration: BoxDecoration(
                shape: BoxShape.circle,
                border: Border.all(color: AppColors.primary.withOpacity(0.3), width: 2),
              ),
              child: ClipOval(
                child: Image.asset(
                  _getFriendImagePath(friend['name']),
                  width: 56,
                  height: 56,
                  fit: BoxFit.cover,
                  errorBuilder: (context, error, stackTrace) {
                    return CircleAvatar(
                      radius: 28,
                      backgroundColor: AppColors.surface,
                      child: Text(
                        friend['name'][0],
                        style: const TextStyle(color: AppColors.textPrimary),
                      ),
                    );
                  },
                ),
              ),
            ),
          ),
          const SizedBox(height: 8),
          Text(
            friend['name'],
            style: AppTextStyles.caption.copyWith(
              color: AppColors.textPrimary,
              fontWeight: FontWeight.w500,
            ),
            textAlign: TextAlign.center,
            maxLines: 1,
            overflow: TextOverflow.ellipsis,
          ),
          const SizedBox(height: 8),
          SizedBox(
            width: 84,
            height: 28,
            child: friend['isAdd'] == true
                ? OutlinedButton(
                    style: OutlinedButton.styleFrom(
                      side: BorderSide(color: AppColors.textSecondary.withOpacity(0.35), width: 1.5),
                      padding: EdgeInsets.zero,
                    ),
                    onPressed: () {
                      setState(() {
                        friend['isAdd'] = false;
                      });
                      ScaffoldMessenger.of(context).showSnackBar(
                        SnackBar(
                          content: Text("Invitation annulée pour ${friend['name']}"),
                          backgroundColor: AppColors.textSecondary,
                        ),
                      );
                    },
                    child: Text(
                      'Annuler',
                      style: AppTextStyles.caption.copyWith(color: AppColors.textSecondary, fontWeight: FontWeight.w600),
                    ),
                  )
                : ElevatedButton(
                    style: ElevatedButton.styleFrom(
                      backgroundColor: AppColors.primary,
                      foregroundColor: Colors.white,
                      padding: EdgeInsets.zero,
                    ),
                    onPressed: () {
                      setState(() {
                        friend['isAdd'] = true;
                      });
                      ScaffoldMessenger.of(context).showSnackBar(
                        SnackBar(
                          content: Text("Invitation envoyée à ${friend['name']}"),
                          backgroundColor: AppColors.success,
                        ),
                      );
                    },
                    child: const Text('Ajouter'),
                  ),
          ),
        ],
      ),
    );
  }

  Widget _buildFriendRequestsSection() {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          'Demandes (1)',
          style: AppTextStyles.heading3.copyWith(
            color: AppColors.textPrimary,
            fontWeight: FontWeight.bold,
          ),
        ),
        const SizedBox(height: 12),
        ..._friendRequests.map((request) => _buildFriendRequestCard(request)),
      ],
    );
  }

  Widget _buildFriendRequestCard(_FriendRequest request) {
    return Container(
      width: double.infinity,
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: AppColors.surface,
        borderRadius: BorderRadius.circular(AppSizes.radiusM),
        border: Border.all(color: AppColors.textTertiary.withOpacity(0.2)),
        boxShadow: [
          BoxShadow(
            color: Colors.black.withOpacity(0.06),
            blurRadius: 16,
            offset: const Offset(0, 8),
          ),
        ],
      ),
      child: Row(
        children: [
          InkWell(
            customBorder: const CircleBorder(),
            onTap: () => _showProfile(request.name),
            child: Stack(
              children: [
                ClipOval(
                  child: Image.asset(
                    _getFriendImagePath(request.name),
                    width: 50,
                    height: 50,
                    fit: BoxFit.cover,
                    errorBuilder: (context, error, stackTrace) {
                      return CircleAvatar(
                        radius: 25,
                        backgroundColor: AppColors.surface,
                        child: Text(
                          request.name[0],
                          style: const TextStyle(color: AppColors.textPrimary),
                        ),
                      );
                    },
                  ),
                ),
                if (request.hasNotification)
                  Positioned(
                    bottom: 0,
                    right: 0,
                    child: Container(
                      width: 18,
                      height: 18,
                      decoration: BoxDecoration(
                        color: AppColors.error,
                        shape: BoxShape.circle,
                        border: Border.all(color: Colors.white, width: 2),
                      ),
                      child: const Icon(Icons.star, color: Colors.white, size: 10),
                    ),
                  ),
              ],
            ),
          ),
          const SizedBox(width: 16),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Row(
                  children: [
                    Expanded(
                      child: Text(
                        request.name,
                        style: AppTextStyles.bodyLarge.copyWith(
                          color: AppColors.textPrimary,
                          fontWeight: FontWeight.w600,
                        ),
                      ),
                    ),
                    _buildTimerPill(_formatDuration(request.remaining)),
                  ],
                ),
                const SizedBox(height: 6),
                Row(
                  children: const [
                    Icon(Icons.info_outline, color: AppColors.textTertiary, size: 14),
                    SizedBox(width: 6),
                    Expanded(
                      child: Text(
                        'Nouvelle demande d\'ami',
                        style: AppTextStyles.caption,
                        overflow: TextOverflow.ellipsis,
                      ),
                    ),
                  ],
                ),
              ],
            ),
          ),
          Row(
            children: [
              _outlinedCircleIcon(
                icon: Icons.favorite,
                color: AppColors.success,
                onTap: () => _acceptFriendRequest(request),
              ),
              const SizedBox(width: 8),
              _outlinedCircleIcon(
                icon: Icons.close,
                color: AppColors.textSecondary,
                onTap: () => _declineFriendRequest(request),
              ),
            ],
          ),
        ],
      ),
    );
  }

  Widget _buildTimerPill(String text) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 4),
      decoration: BoxDecoration(
        color: AppColors.background,
        borderRadius: BorderRadius.circular(999),
        border: Border.all(color: AppColors.textTertiary.withOpacity(0.25)),
      ),
      child: Text(
        text,
        style: AppTextStyles.caption.copyWith(color: AppColors.textSecondary, fontWeight: FontWeight.w600),
      ),
    );
  }

  Widget _outlinedCircleIcon({
    required IconData icon,
    required Color color,
    required VoidCallback onTap,
  }) {
    return InkWell(
      onTap: onTap,
      customBorder: const CircleBorder(),
      child: Container(
        width: 36,
        height: 36,
        decoration: BoxDecoration(
          color: AppColors.surface,
          shape: BoxShape.circle,
          border: Border.all(color: color.withOpacity(0.35), width: 2),
          boxShadow: [
            BoxShadow(
              color: Colors.black.withOpacity(0.06),
              blurRadius: 8,
              offset: const Offset(0, 4),
            ),
          ],
        ),
        child: Icon(icon, color: color, size: 18),
      ),
    );
  }


  void _showAddFriendDialog() {
    showDialog(
      context: context,
      builder: (context) {
        final TextEditingController controller = TextEditingController();
        return AlertDialog(
          backgroundColor: AppColors.surface,
          title: Text('Ajouter un ami', style: AppTextStyles.heading3.copyWith(color: AppColors.textPrimary)),
          content: TextField(
            controller: controller,
            decoration: InputDecoration(
              hintText: 'Nom d\'utilisateur',
              hintStyle: AppTextStyles.bodyMedium.copyWith(color: AppColors.textTertiary),
              border: OutlineInputBorder(
                borderRadius: BorderRadius.circular(AppSizes.radiusM),
              ),
            ),
          ),
          actions: [
            TextButton(
              onPressed: () => Navigator.of(context).pop(),
              child: Text('Annuler', style: AppTextStyles.bodyMedium.copyWith(color: AppColors.textTertiary)),
            ),
            ElevatedButton(
              onPressed: () {
                Navigator.of(context).pop();
                ScaffoldMessenger.of(context).showSnackBar(
                  SnackBar(
                    content: Text('Invitation sent to ${controller.text.isEmpty ? 'the user' : controller.text}'),
                    backgroundColor: AppColors.success,
                  ),
                );
              },
              style: ElevatedButton.styleFrom(backgroundColor: AppColors.primary, foregroundColor: Colors.white),
              child: const Text('Envoyer'),
            ),
          ],
        );
      },
    );
  }

  void _acceptFriendRequest(_FriendRequest request) {
    setState(() {
      _friendRequests.remove(request);
    });
    ScaffoldMessenger.of(context).showSnackBar(
      const SnackBar(
        content: Text('Friend request accepted!'),
        backgroundColor: AppColors.success,
      ),
    );
  }

  void _declineFriendRequest(_FriendRequest request) {
    setState(() {
      _friendRequests.remove(request);
    });
    ScaffoldMessenger.of(context).showSnackBar(
      const SnackBar(
        content: Text('Friend request declined'),
        backgroundColor: AppColors.textSecondary,
      ),
    );
  }

  void _showProfile(String name) {
    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(
        content: Text('Profil de $name'),
        backgroundColor: AppColors.info,
      ),
    );
  }

  @override
  void initState() {
    super.initState();
    _startTicker();
  }

  @override
  void dispose() {
    _ticker?.cancel();
    super.dispose();
  }

  void _startTicker() {
    _ticker?.cancel();
    _ticker = Timer.periodic(const Duration(seconds: 1), (_) {
      bool changed = false;
      for (int i = _friendRequests.length - 1; i >= 0; i--) {
        final req = _friendRequests[i];
        if (req.remaining.inSeconds > 0) {
          req.remaining -= const Duration(seconds: 1);
          changed = true;
        }
        if (req.remaining.inSeconds <= 0) {
          _friendRequests.removeAt(i);
          changed = true;
        }
      }
      if (changed && mounted) setState(() {});
    });
  }

  static Duration _parseDuration(String hhmmss) {
    final parts = hhmmss.split(':');
    if (parts.length != 3) return const Duration(seconds: 0);
    final h = int.tryParse(parts[0]) ?? 0;
    final m = int.tryParse(parts[1]) ?? 0;
    final s = int.tryParse(parts[2]) ?? 0;
    return Duration(hours: h, minutes: m, seconds: s);
  }

  String _formatDuration(Duration d) {
    final h = d.inHours.remainder(100).toString().padLeft(2, '0');
    final m = d.inMinutes.remainder(60).toString().padLeft(2, '0');
    final s = d.inSeconds.remainder(60).toString().padLeft(2, '0');
    return '$h:$m:$s';
  }
}

class _FriendRequest {
  final String name;
  final bool hasNotification;
  Duration remaining;

  _FriendRequest({required this.name, required this.hasNotification, required this.remaining});
}
