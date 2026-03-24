import 'package:cached_network_image/cached_network_image.dart';
import 'package:car_fix_app/core/texts/urls.dart';
import 'package:flutter/material.dart';
import 'package:shimmer/shimmer.dart';

import '../../../../core/utils/auth_helper.dart';
import '../../../auth/domain/entity/user_info.dart';

class UserListItem extends StatelessWidget {
  final User user;
  final VoidCallback? onReactivate;
  final VoidCallback? onDeactivate;
  final bool isLoading;
  final double screenWidth;

  const UserListItem({
    super.key,
    required this.user,
    this.onReactivate,
    this.onDeactivate,
    required this.isLoading,
    required this.screenWidth,
  });

  @override
  Widget build(BuildContext context) {
    // Logic for inactive state
    final bool isInactive = user.isActive == false;

    return Container(
      margin: const EdgeInsets.symmetric(horizontal: 16, vertical: 6),
      padding: const EdgeInsets.all(12),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(12),
        boxShadow: [
          BoxShadow(
            color: Colors.black.withValues(alpha: 0.05),
            blurRadius: 10,
            offset: const Offset(0, 4),
          ),
        ],
      ),
      child: Row(
        children: [
          // 1. Avatar Section
          _buildAvatar(isInactive),
          const SizedBox(width: 12),

          // 2. Info Section
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Row(
                  children: [
                    Text(
                      '${user.firstName ?? ''} ${user.lastName ?? ''}',
                      overflow: TextOverflow.ellipsis,
                      maxLines: 1,
                      style: TextStyle(
                        fontSize: screenWidth * 0.032,
                        fontWeight: FontWeight.bold,
                        // Strikethrough if inactive
                        decoration: isInactive
                            ? TextDecoration.lineThrough
                            : null,
                        color: isInactive ? Colors.grey : Colors.black87,
                      ),
                    ),
                    const SizedBox(width: 8),
                    _buildRoleBadge(),
                  ],
                ),
                Text(
                  user.email,
                  style: TextStyle(
                    color: Colors.grey,
                    fontSize: 13,
                    decoration: isInactive ? TextDecoration.lineThrough : null,
                  ),
                ),
              ],
            ),
          ),

          // 3. Action Section (Reactivate Button)
          isInactive
              ? IconButton(
                  onPressed: isLoading ? null : onReactivate,
                  icon: isLoading
                      ? const SizedBox(
                          width: 18,
                          height: 18,
                          child: CircularProgressIndicator(strokeWidth: 2),
                        )
                      : const Icon(Icons.refresh, color: Colors.redAccent),
                  style: IconButton.styleFrom(
                    backgroundColor: Colors.red.withValues(alpha: 0.1),
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(8),
                    ),
                  ),
                )
              : IconButton(
                  onPressed: isLoading ? null : onDeactivate,
                  icon: isLoading
                      ? const SizedBox(
                          width: 18,
                          height: 18,
                          child: CircularProgressIndicator(strokeWidth: 2),
                        )
                      : const Icon(Icons.no_accounts, color: Colors.redAccent),
                  style: IconButton.styleFrom(
                    backgroundColor: Colors.red.withValues(alpha: 0.1),
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(8),
                    ),
                  ),
                ),

          // More options button (as seen in image)
        ],
      ),
    );
  }

  Widget _buildAvatar(bool isInactive) {
    return CircleAvatar(
      radius: 28,
      backgroundColor: Colors.blue.shade50,
      child: ClipRRect(
        borderRadius: BorderRadius.circular(28),
        child: Stack(
          alignment: Alignment.center,
          children: [
            // الصورة الأساسية
            (user.image != null &&
                    user.image!.isNotEmpty &&
                    user.image! != 'default')
                ? FutureBuilder<Map<String, String>>(
                    future: AuthHelper.getAuthHeaders(),
                    builder: (context, snapshot) {
                      if (!snapshot.hasData) {
                        return _buildShimmerLoading();
                      }

                      final imageUrl =
                          "$BASE_URL/files/image/users/${user.image}";

                      return CachedNetworkImage(
                        imageUrl: imageUrl,
                        width: 56,
                        height: 56,
                        httpHeaders: snapshot.data!,
                        fit: BoxFit.cover,
                        placeholder: (context, url) => _buildShimmerLoading(),
                        errorWidget: (context, url, error) =>
                            _buildImagePlaceholder(),
                      );
                    },
                  )
                : _buildImagePlaceholder(),

            // 🚫 طبقة التعطيل
            if (isInactive)
              Container(
                width: 56,
                height: 56,
                decoration: BoxDecoration(
                  color: Colors.black.withValues(alpha: 0.4),
                  shape: BoxShape.circle,
                ),
              ),

            // 🚫 أيقونة المنع
            if (isInactive)
              const Icon(Icons.block, color: Colors.red, size: 28),
          ],
        ),
      ),
    );
  }

  Widget _buildShimmerLoading() {
    return Shimmer.fromColors(
      baseColor: Colors.grey[300]!,
      highlightColor: Colors.grey[100]!,
      child: Container(width: 80, height: 80, color: Colors.white),
    );
  }

  Widget _buildImagePlaceholder() {
    return Container(
      width: 80,
      height: 80,
      color: Colors.grey[200],
      child: const Icon(Icons.broken_image, color: Colors.grey),
    );
  }

  Widget _buildRoleBadge() {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 2),
      decoration: BoxDecoration(
        color: const Color(0xFFE8F0FE),
        borderRadius: BorderRadius.circular(4),
      ),
      child: Text(
        user.role?.name == 'technician' ? 'tech' : user.role?.name ?? 'None',
        maxLines: 1,
        overflow: TextOverflow.ellipsis,
        style: TextStyle(
          fontSize: screenWidth * 0.020,
          fontWeight: FontWeight.bold,
          color: const Color(0xFF1A73E8),
        ),
      ),
    );
  }
}
