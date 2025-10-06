import 'package:flutter/material.dart';
import '../constants/app_constants.dart';
import '../screens/photo_viewer_screen.dart';

class PhotoGridWidget extends StatelessWidget {
  final List<String> photos;
  final int maxPhotos;
  final double height;
  final bool showAddButton;
  final VoidCallback? onAddPhoto;

  const PhotoGridWidget({
    super.key,
    required this.photos,
    this.maxPhotos = 6,
    this.height = 120,
    this.showAddButton = false,
    this.onAddPhoto,
  });

  @override
  Widget build(BuildContext context) {
    final displayPhotos = photos.take(maxPhotos).toList();
    final remainingCount = photos.length - maxPhotos;

    return SizedBox(
      height: height,
      child: ListView.builder(
        scrollDirection: Axis.horizontal,
        itemCount: displayPhotos.length + (showAddButton ? 1 : 0),
        itemBuilder: (context, index) {
          // Add button
          if (showAddButton && index == displayPhotos.length) {
            return _buildAddButton(context);
          }

          final photo = displayPhotos[index];
          final isLastPhoto = index == displayPhotos.length - 1;
          final hasMorePhotos = remainingCount > 0 && isLastPhoto;

          return GestureDetector(
            onTap: () => _viewPhotos(context),
            child: Container(
              width: height * 0.8,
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
                      photo,
                      width: height * 0.8,
                      height: height,
                      fit: BoxFit.cover,
                      errorBuilder: (context, error, stackTrace) {
                        return Container(
                          width: height * 0.8,
                          height: height,
                          color: AppColors.cardDark,
                          child: const Center(
                            child: Icon(
                              Icons.person,
                              color: AppColors.textPrimaryDark,
                              size: 40,
                            ),
                          ),
                        );
                      },
                    ),
                    // More photos indicator
                    if (hasMorePhotos)
                      Positioned.fill(
                        child: Container(
                          decoration: BoxDecoration(
                            color: Colors.black.withOpacity(0.6),
                            borderRadius: BorderRadius.circular(AppSizes.radiusM),
                          ),
                          child: Center(
                            child: Text(
                              '+$remainingCount',
                              style: const TextStyle(
                                color: Colors.white,
                                fontSize: 18,
                                fontWeight: FontWeight.bold,
                              ),
                            ),
                          ),
                        ),
                      ),
                    // Photo number indicator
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
                  ],
                ),
              ),
            ),
          );
        },
      ),
    );
  }

  Widget _buildAddButton(BuildContext context) {
    return GestureDetector(
      onTap: onAddPhoto,
      child: Container(
        width: height * 0.8,
        margin: const EdgeInsets.only(right: 12),
        decoration: BoxDecoration(
          color: AppColors.cardDark,
          borderRadius: BorderRadius.circular(AppSizes.radiusM),
          border: Border.all(
            color: AppColors.primary.withOpacity(0.3),
            width: 2,
            style: BorderStyle.solid,
          ),
        ),
        child: Center(
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              Icon(
                Icons.add,
                color: AppColors.primary,
                size: 32,
              ),
              const SizedBox(height: 8),
              Text(
                'Ajouter',
                style: AppTextStyles.bodyMedium.copyWith(
                  color: AppColors.primary,
                  fontWeight: FontWeight.w600,
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }

  void _viewPhotos(BuildContext context) {
    Navigator.of(context).push(
      MaterialPageRoute(
        builder: (context) => PhotoViewerScreen(
          photos: photos,
          initialIndex: 0,
        ),
      ),
    );
  }
}

class CompactPhotoGridWidget extends StatelessWidget {
  final List<String> photos;
  final int maxPhotos;
  final double size;

  const CompactPhotoGridWidget({
    super.key,
    required this.photos,
    this.maxPhotos = 4,
    this.size = 60,
  });

  @override
  Widget build(BuildContext context) {
    final displayPhotos = photos.take(maxPhotos).toList();
    final remainingCount = photos.length - maxPhotos;

    return Row(
      children: [
        ...displayPhotos.asMap().entries.map((entry) {
          final index = entry.key;
          final photo = entry.value;
          final isLastPhoto = index == displayPhotos.length - 1;
          final hasMorePhotos = remainingCount > 0 && isLastPhoto;

          return Container(
            margin: const EdgeInsets.only(right: 8),
            child: GestureDetector(
              onTap: () => _viewPhotos(context),
              child: Container(
                width: size,
                height: size,
                decoration: BoxDecoration(
                  borderRadius: BorderRadius.circular(8),
                  border: Border.all(
                    color: AppColors.primary.withOpacity(0.3),
                    width: 1,
                  ),
                ),
                child: ClipRRect(
                  borderRadius: BorderRadius.circular(7),
                  child: Stack(
                    children: [
                      Image.asset(
                        photo,
                        width: size,
                        height: size,
                        fit: BoxFit.cover,
                        errorBuilder: (context, error, stackTrace) {
                          return Container(
                            width: size,
                            height: size,
                            color: AppColors.cardDark,
                            child: const Icon(
                              Icons.person,
                              color: AppColors.textPrimaryDark,
                              size: 20,
                            ),
                          );
                        },
                      ),
                      if (hasMorePhotos)
                        Positioned.fill(
                          child: Container(
                            decoration: BoxDecoration(
                              color: Colors.black.withOpacity(0.6),
                              borderRadius: BorderRadius.circular(7),
                            ),
                            child: Center(
                              child: Text(
                                '+$remainingCount',
                                style: const TextStyle(
                                  color: Colors.white,
                                  fontSize: 12,
                                  fontWeight: FontWeight.bold,
                                ),
                              ),
                            ),
                          ),
                        ),
                    ],
                  ),
                ),
              ),
            ),
          );
        }).toList(),
      ],
    );
  }

  void _viewPhotos(BuildContext context) {
    Navigator.of(context).push(
      MaterialPageRoute(
        builder: (context) => PhotoViewerScreen(
          photos: photos,
          initialIndex: 0,
        ),
      ),
    );
  }
}
