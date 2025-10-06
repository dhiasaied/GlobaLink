import 'package:flutter/material.dart';
import 'dart:ui' as ui;
import '../constants/app_constants.dart';
import '../models/models.dart';
import '../widgets/animated_background.dart';
import 'chat_detail_screen.dart';
import 'photo_viewer_screen.dart';

class ChatTab extends StatefulWidget {
  const ChatTab({super.key});

  @override
  State<ChatTab> createState() => _ChatTabState();
}

class _ChatTabState extends State<ChatTab> {
  String _selectedFilter = 'Tous';
  bool _isSearchVisible = false;
  String _searchQuery = '';
  bool _isAIBannerVisible = true;
  
  // Local avatar assets for specific friends
  final Map<String, String> _friendAvatars = const {
    'Keytee': 'assets/images/friends/Keytee.png',
    'Zack': 'assets/images/friends/Zack.png',
    'Paul': 'assets/images/friends/Paul.png',
    'Francia': 'assets/images/friends/Francia.png',
    'Louise': 'assets/images/friends/Louise.png',
    'Amanda': 'assets/images/friends/Amanda.png',
    'Celeste': 'assets/images/friends/Celeste.png',
    'Anny': 'assets/images/friends/Anny.png',
    'Mohamed': 'assets/images/friends/Mohamed.png',
    'Samira': 'assets/images/friends/Samira.png',
    'Omaira': 'assets/images/friends/Omaira.png',
    'Yeinny': 'assets/images/friends/Yeinny.png',
  };
  
  // Story images from assets/images/story/1.png ... 8.png
  final List<String> _storyImages = List.generate(
    8,
    (index) => 'assets/images/story/${index + 1}.png',
  );

  // Mock data for chats
  final List<Map<String, dynamic>> _chats = [
    {
      'name': 'Louise',
      'lastMessage': 'Hamdouallah',
      'time': 'Sep 14',
      'hasUnread': false,
      'country': '🇧🇷',
      'isOnline': false,
      'isFavorite': false,
      'isAI': false,
      'messages': [
        {'text': 'Hi! How are you?', 'isMe': true, 'time': '14:30'},
        {'text': 'Hamdouallah', 'isMe': false, 'time': '14:32'},
      ],
    },
    {
      'name': 'Amanda',
      'lastMessage': '@dhiaeddinesaied...',
      'time': 'Sep 8',
      'hasUnread': true,
      'country': '🇧🇷',
      'isOnline': false,
      'isFavorite': true,
      'isAI': false,
      'messages': [
        {'text': 'Bonjour !', 'isMe': false, 'time': '10:15'},
        {'text': '@dhiaeddinesaied...', 'isMe': false, 'time': '10:16'},
      ],
    },
    {
      'name': 'Celeste',
      'lastMessage': 'Gracias',
      'time': 'Sep 7',
      'hasUnread': false,
      'country': '🇦🇷',
      'isOnline': false,
      'isFavorite': false,
      'isAI': false,
      'messages': [
        {'text': 'Hola!', 'isMe': true, 'time': '16:45'},
        {'text': 'Gracias', 'isMe': false, 'time': '16:47'},
      ],
    },
    {
      'name': 'Anny',
      'lastMessage': '@dhiaeddinesaied....',
      'time': 'Aug 13',
      'hasUnread': true,
      'country': '',
      'isOnline': true,
      'isFavorite': false,
      'isAI': false,
      'messages': [
        {'text': 'Hello!', 'isMe': true, 'time': '09:20'},
        {'text': '@dhiaeddinesaied....', 'isMe': false, 'time': '09:22'},
      ],
    },
    {
      'name': 'Keytee',
      'lastMessage': 'Salut 👋',
      'time': 'Sep 12',
      'hasUnread': false,
      'country': '',
      'isOnline': true,
      'isFavorite': false,
      'isAI': false,
      'messages': [
        {'text': 'Salut 👋', 'isMe': false, 'time': '12:03'},
      ],
    },
    {
      'name': 'Zack',
      'lastMessage': 'Yo!',
      'time': 'Sep 11',
      'hasUnread': true,
      'country': '',
      'isOnline': false,
      'isFavorite': false,
      'isAI': false,
      'messages': [
        {'text': 'Yo!', 'isMe': false, 'time': '18:40'},
      ],
    },
    {
      'name': 'Paul',
      'lastMessage': 'On se parle plus tard',
      'time': 'Sep 10',
      'hasUnread': false,
      'country': '',
      'isOnline': false,
      'isFavorite': false,
      'isAI': false,
      'messages': [
        {'text': 'On se parle plus tard', 'isMe': false, 'time': '15:22'},
      ],
    },
    {
      'name': 'Francia',
      'lastMessage': 'Hola!',
      'time': 'Sep 9',
      'hasUnread': false,
      'country': '🇫🇷',
      'isOnline': true,
      'isFavorite': false,
      'isAI': false,
      'messages': [
        {'text': 'Hola!', 'isMe': false, 'time': '11:10'},
      ],
    },
    {
      'name': 'Mohamed',
      'lastMessage': 'Salam',
      'time': 'Sep 9',
      'hasUnread': false,
      'country': '',
      'isOnline': false,
      'isFavorite': false,
      'isAI': false,
      'messages': [
        {'text': 'Salam', 'isMe': false, 'time': '08:45'},
      ],
    },
    {
      'name': 'Samira',
      'lastMessage': 'Coucou',
      'time': 'Sep 8',
      'hasUnread': false,
      'country': '',
      'isOnline': true,
      'isFavorite': true,
      'isAI': false,
      'messages': [
        {'text': 'Coucou', 'isMe': false, 'time': '19:05'},
      ],
    },
    {
      'name': 'Omaira',
      'lastMessage': 'Gracias',
      'time': 'Sep 7',
      'hasUnread': false,
      'country': '🇻🇪',
      'isOnline': false,
      'isFavorite': false,
      'isAI': false,
      'messages': [
        {'text': 'Gracias', 'isMe': false, 'time': '14:12'},
      ],
    },
    {
      'name': 'Yeinny',
      'lastMessage': 'Bonjour',
      'time': 'Sep 6',
      'hasUnread': false,
      'country': '',
      'isOnline': true,
      'isFavorite': false,
      'isAI': false,
      'messages': [
        {'text': 'Bonjour', 'isMe': false, 'time': '09:57'},
      ],
    },
    {
      'name': 'Asum',
      'lastMessage': 'Hey!',
      'time': 'Sep 5',
      'hasUnread': false,
      'country': '',
      'isOnline': false,
      'isFavorite': false,
      'isAI': false,
      'messages': [
        {'text': 'Hey!', 'isMe': false, 'time': '21:00'},
      ],
    },
    {
      'name': 'Assistant IA',
      'lastMessage': 'Comment puis-je vous aider aujourd\'hui ?',
      'time': 'Maintenant',
      'hasUnread': false,
      'country': '',
      'isOnline': true,
      'isFavorite': false,
      'isAI': true,
      'messages': [
        {'text': 'Bonjour ! Je suis votre assistant IA.', 'isMe': false, 'time': 'Maintenant'},
      ],
    },
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,
      body: AnimatedBackground(
        type: AnimationType.particles,
        primaryColor: AppColors.primary,
        secondaryColor: AppColors.secondary,
        particleCount: 15,
        animationSpeed: 0.5,
        child: Scaffold(
          appBar: AppBar(
          backgroundColor: AppColors.surface.withOpacity(0.9),
          leading: IconButton(
            onPressed: _toggleSearch,
            icon: Icon(
              _isSearchVisible ? Icons.close : Icons.search, 
              color: AppColors.textPrimary
            ),
          ),
          title: _isSearchVisible 
              ? TextField(
                  autofocus: true,
                  decoration: const InputDecoration(
                    hintText: 'Rechercher des conversations...',
                    border: InputBorder.none,
                    hintStyle: TextStyle(color: AppColors.textTertiary),
                  ),
                  style: const TextStyle(color: AppColors.textPrimary),
                  onChanged: (value) {
                    setState(() {
                      _searchQuery = value;
                    });
                  },
                )
              : Text(
                  'Discuter',
                  style: AppTextStyles.heading3.copyWith(
                    color: AppColors.textPrimary,
                    fontWeight: FontWeight.bold,
                  ),
                ),
          centerTitle: true,
        ),
        body: SingleChildScrollView(
        child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              // Stories Section
              _buildStoriesSection(),
              const SizedBox(height: 20),
              
              // Filter Buttons
              _buildFilterButtons(),
              const SizedBox(height: 20),
              
              // AI Chat Banner
              if (_isAIBannerVisible) ...[
                _buildAIBanner(),
                const SizedBox(height: 20),
              ],
              
              // Chat List
              _buildChatList(),
            ],
          ),
        ),
        ),
      ),
    );
  }

  List<Map<String, dynamic>> get _filteredChats {
    List<Map<String, dynamic>> filtered = _chats;

    // Apply search filter
    if (_searchQuery.isNotEmpty) {
      filtered = filtered.where((chat) {
        return chat['name'].toLowerCase().contains(_searchQuery.toLowerCase()) ||
               chat['lastMessage'].toLowerCase().contains(_searchQuery.toLowerCase());
      }).toList();
    }

    // Apply category filter
    switch (_selectedFilter) {
      case 'Non lus':
        filtered = filtered.where((chat) => chat['hasUnread']).toList();
        break;
      case 'Favoris':
        filtered = filtered.where((chat) => chat['isFavorite']).toList();
        break;
      case 'IA':
        filtered = filtered.where((chat) => chat['isAI']).toList();
        break;
      case 'Tous':
      default:
        // Show all chats
        break;
    }

    return filtered;
  }

  Widget _buildStoriesSection() {
    return Container(
      height: 100,
      padding: const EdgeInsets.symmetric(horizontal: 16),
      child: ListView.builder(
        scrollDirection: Axis.horizontal,
        itemCount: _storyImages.length,
        itemBuilder: (context, index) {
          final imagePath = _storyImages[index];
          return Material(
            color: Colors.transparent,
            child: InkWell(
              customBorder: const CircleBorder(),
              onTap: () => _viewStory(index),
              splashColor: Colors.purple.withOpacity(0.1),
              highlightColor: Colors.transparent,
              child: Container(
              width: 80,
              margin: const EdgeInsets.only(right: 16),
              child: Column(
                children: [
                  Stack(
                    children: [
                      Container(
                        width: 60,
                        height: 60,
                        decoration: BoxDecoration(
                          shape: BoxShape.circle,
                          border: Border.all(
                            color: Colors.purple,
                            width: 3,
                          ),
                          boxShadow: [
                            BoxShadow(
                              color: Colors.black.withOpacity(0.06),
                              blurRadius: 8,
                              offset: const Offset(0, 4),
                            ),
                          ],
                        ),
                        child: Container(
                          margin: const EdgeInsets.all(2),
                          decoration: const BoxDecoration(
                            color: Colors.white,
                            shape: BoxShape.circle,
                          ),
                          child: ClipOval(
                            child: Image.asset(
                              imagePath,
                              fit: BoxFit.cover,
                              errorBuilder: (context, error, stackTrace) {
                                return Container(
                                  color: AppColors.surface,
                                  child: const Icon(
                                    Icons.image,
                                    color: AppColors.textSecondary,
                                  ),
                                );
                              },
                            ),
                          ),
                        ),
                      ),
                    ],
                  ),
                  const SizedBox(height: 8),
                  const SizedBox.shrink(),
                ],
              ),
              ),
            ),
          );
        },
      ),
    );
  }

  Widget _buildFilterButtons() {
    final filters = ['Tous', 'Non lus', 'Favoris', 'IA'];
    final colors = [
      Colors.blue,
      Colors.grey,
      Colors.grey,
      Colors.purple,
    ];

    return Container(
      height: 40,
      padding: const EdgeInsets.symmetric(horizontal: 16),
      child: ListView.builder(
        scrollDirection: Axis.horizontal,
        itemCount: filters.length,
        itemBuilder: (context, index) {
          final filter = filters[index];
          final isSelected = _selectedFilter == filter;
          final color = isSelected ? colors[index] : Colors.grey;

          return Container(
            margin: const EdgeInsets.only(right: 12),
            child: ElevatedButton(
              onPressed: () {
                setState(() {
                  _selectedFilter = filter;
                });
              },
              style: ElevatedButton.styleFrom(
                elevation: isSelected ? 2 : 0,
                shadowColor: Colors.black.withOpacity(0.1),
                backgroundColor: isSelected ? color : Colors.transparent,
                foregroundColor: isSelected ? Colors.white : AppColors.textPrimary,
                side: BorderSide(
                  color: isSelected ? Colors.transparent : AppColors.textSecondary.withOpacity(0.3),
                ),
                shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(20),
                ),
                padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
              ),
              child: Text(
                filter,
                style: const TextStyle(
                  fontSize: 14,
                  fontWeight: FontWeight.w500,
                ),
              ),
            ),
          );
        },
      ),
    );
  }

  Widget _buildAIBanner() {
    return ClipRRect(
      borderRadius: BorderRadius.circular(AppSizes.radiusM),
      child: Stack(
        children: [
          BackdropFilter(
            filter: ui.ImageFilter.blur(sigmaX: 10, sigmaY: 10),
            child: Container(),
          ),
          Material(
            color: AppColors.surface.withOpacity(0.85),
            child: InkWell(
              onTap: _openAIChat,
              child: Container(
                margin: const EdgeInsets.symmetric(horizontal: 16),
                padding: const EdgeInsets.all(16),
                decoration: BoxDecoration(
                  border: Border.all(color: Colors.white.withOpacity(0.15)),
                  borderRadius: BorderRadius.circular(AppSizes.radiusM),
                  boxShadow: [
                    BoxShadow(
                      color: Colors.black.withOpacity(0.08),
                      blurRadius: 12,
                      offset: const Offset(0, 6),
                    ),
                  ],
                ),
                child: Row(
          children: [
            // AI Character Avatar
            Container(
              width: 50,
              height: 50,
              decoration: BoxDecoration(
                borderRadius: BorderRadius.circular(25),
                color: AppColors.primary,
              ),
              child: const Icon(
                Icons.smart_toy,
                color: Colors.white,
                size: 30,
              ),
            ),
            const SizedBox(width: 12),
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Row(
                    children: [
                      Text(
                        'Chat de personnage IA',
                        style: AppTextStyles.bodyLarge.copyWith(
                          color: AppColors.textPrimary,
                          fontWeight: FontWeight.bold,
                        ),
                      ),
                      const SizedBox(width: 8),
                      Container(
                        padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 2),
                        decoration: BoxDecoration(
                          color: Colors.purple,
                          borderRadius: BorderRadius.circular(10),
                        ),
                        child: const Text(
                          'IA',
                          style: TextStyle(
                            color: Colors.white,
                            fontSize: 10,
                            fontWeight: FontWeight.bold,
                          ),
                        ),
                      ),
                    ],
                  ),
                  const SizedBox(height: 4),
                  Text(
                    'Parler avec un personnage virtuel.',
                    style: AppTextStyles.bodyMedium.copyWith(
                      color: AppColors.textSecondary,
                    ),
                  ),
                ],
              ),
            ),
            IconButton(
              onPressed: _dismissAIBanner,
              icon: const Icon(
                Icons.close,
                color: AppColors.textPrimary,
                size: 20,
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

  Widget _buildChatList() {
    final filteredChats = _filteredChats;
    
    if (filteredChats.isEmpty) {
      return Container(
        padding: const EdgeInsets.all(32),
        child: Column(
          children: [
            Icon(
              _selectedFilter == 'Non lus' ? Icons.mark_email_read : 
              _selectedFilter == 'Favoris' ? Icons.favorite_border :
              _selectedFilter == 'IA' ? Icons.smart_toy : Icons.search_off,
              size: 64,
              color: AppColors.textTertiary,
            ),
            const SizedBox(height: 16),
            Text(
              _searchQuery.isNotEmpty ? 'No results found' :
              _selectedFilter == 'Non lus' ? 'Aucun message non lu' :
              _selectedFilter == 'Favoris' ? 'Aucun favori' :
              _selectedFilter == 'IA' ? 'Aucun chat IA' : 'Aucune conversation',
              style: AppTextStyles.bodyLarge.copyWith(
                color: AppColors.textSecondary,
              ),
            ),
            const SizedBox(height: 8),
            Text(
              _searchQuery.isNotEmpty ? 'Try with other keywords' :
              'Your conversations will appear here',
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
      shrinkWrap: true,
      physics: const NeverScrollableScrollPhysics(),
      itemCount: filteredChats.length,
      itemBuilder: (context, index) {
        final chat = filteredChats[index];
        return _buildChatItem(chat);
      },
    );
  }

  Widget _buildChatItem(Map<String, dynamic> chat) {
    return Material(
      color: Colors.transparent,
      child: InkWell(
        onTap: () => _openChat(chat),
        borderRadius: BorderRadius.circular(AppSizes.radiusM),
        splashColor: Colors.blue.withOpacity(0.08),
        highlightColor: Colors.transparent,
        child: Container(
          margin: const EdgeInsets.symmetric(horizontal: 12, vertical: 6),
          padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 12),
          decoration: BoxDecoration(
            color: AppColors.surface.withOpacity(0.95),
            borderRadius: BorderRadius.circular(AppSizes.radiusM),
            border: Border.all(color: Colors.black.withOpacity(0.03)),
            boxShadow: [
              BoxShadow(
                color: Colors.black.withOpacity(0.05),
                blurRadius: 10,
                offset: const Offset(0, 4),
              ),
            ],
          ),
          child: Row(
          children: [
            Stack(
              children: [
                CircleAvatar(
                  radius: 25,
                  backgroundColor: chat['isAI'] ? AppColors.primary : AppColors.surface,
                  backgroundImage: !chat['isAI'] && _friendAvatars.containsKey(chat['name'])
                      ? AssetImage(_friendAvatars[chat['name']]!)
                      : null,
                  child: chat['isAI']
                      ? const Icon(Icons.smart_toy, color: Colors.white, size: 24)
                      : (!_friendAvatars.containsKey(chat['name'])
                          ? Text(
                              chat['name'][0],
                              style: const TextStyle(color: AppColors.textPrimary),
                            )
                          : null),
                ),
                if (chat['country'].isNotEmpty && !chat['isAI'])
                  Positioned(
                    bottom: 0,
                    right: 0,
                    child: Container(
                      width: 20,
                      height: 20,
                      decoration: const BoxDecoration(
                        color: Colors.white,
                        shape: BoxShape.circle,
                      ),
                      child: Center(
                        child: Text(
                          chat['country'],
                          style: const TextStyle(fontSize: 12),
                        ),
                      ),
                    ),
                  ),
                if (chat['isOnline'] && !chat['isAI'])
                  Positioned(
                    bottom: 0,
                    right: 0,
                    child: Container(
                      width: 16,
                      height: 16,
                      decoration: const BoxDecoration(
                        color: Colors.green,
                        shape: BoxShape.circle,
                      ),
                    ),
                  ),
              ],
            ),
            const SizedBox(width: 12),
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Row(
                    children: [
                      Expanded(
                        child: Text(
                          chat['name'],
                          style: AppTextStyles.bodyLarge.copyWith(
                            color: AppColors.textPrimary,
                            fontWeight: FontWeight.w600,
                          ),
                        ),
                      ),
                      if (chat['isFavorite'])
                        const Icon(
                          Icons.favorite,
                          color: AppColors.warning,
                          size: 16,
                        ),
                    ],
                  ),
                  const SizedBox(height: 4),
                  Text(
                    chat['lastMessage'],
                    style: AppTextStyles.bodyMedium.copyWith(
                      color: AppColors.textSecondary,
                      fontWeight: chat['hasUnread'] ? FontWeight.w600 : FontWeight.normal,
                    ),
                    maxLines: 1,
                    overflow: TextOverflow.ellipsis,
                  ),
                ],
              ),
            ),
            Column(
              crossAxisAlignment: CrossAxisAlignment.end,
              children: [
                Text(
                  chat['time'],
                  style: AppTextStyles.caption.copyWith(
                    color: AppColors.textTertiary,
                  ),
                ),
                if (chat['hasUnread'])
                  const SizedBox(height: 4),
                if (chat['hasUnread'])
                  Container(
                    width: 8,
                    height: 8,
                    decoration: const BoxDecoration(
                      color: Colors.blue,
                      shape: BoxShape.circle,
                    ),
                  ),
              ],
            ),
          ],
          ),
        ),
      ),
    );
  }


  // Navigation and interaction methods
  void _toggleSearch() {
    setState(() {
      _isSearchVisible = !_isSearchVisible;
      if (!_isSearchVisible) {
        _searchQuery = '';
      }
    });
  }

  void _viewStory(int initialIndex) {
    Navigator.of(context).push(
      MaterialPageRoute(
        builder: (context) => PhotoViewerScreen(
          photos: _storyImages,
          initialIndex: initialIndex,
        ),
      ),
    );
  }

  void _openChat(Map<String, dynamic> chat) {
    // Convert mock data to proper Chat model
    final messages = (chat['messages'] as List).map((msg) => Message(
      id: DateTime.now().millisecondsSinceEpoch.toString(),
      senderId: msg['isMe'] ? 'current_user' : chat['name'].toLowerCase(),
      content: msg['text'],
      timestamp: DateTime.now(),
    )).toList();

    final chatModel = Chat(
      id: chat['name'].toLowerCase(),
      participants: ['current_user', chat['name'].toLowerCase()],
      lastMessage: chat['lastMessage'],
      lastMessageTime: DateTime.now(),
      isFavorite: chat['isFavorite'],
      messages: messages,
    );

    Navigator.of(context).push(
      MaterialPageRoute(
        builder: (context) => ChatDetailScreen(chat: chatModel),
      ),
    );
  }

  void _openAIChat() {
    final aiChat = _chats.firstWhere((chat) => chat['isAI']);
    _openChat(aiChat);
  }

  void _dismissAIBanner() {
    setState(() {
      _isAIBannerVisible = false;
    });
    ScaffoldMessenger.of(context).showSnackBar(
      const SnackBar(
        content: Text('AI banner closed'),
        backgroundColor: AppColors.textSecondary,
        duration: Duration(seconds: 2),
      ),
    );
  }
}