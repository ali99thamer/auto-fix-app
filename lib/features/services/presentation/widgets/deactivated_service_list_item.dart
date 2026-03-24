import 'package:cached_network_image/cached_network_image.dart';
import 'package:car_fix_app/core/enums/service_type.dart';
import 'package:car_fix_app/core/texts/urls.dart';
import 'package:car_fix_app/core/utils/auth_helper.dart';
import 'package:car_fix_app/features/services/domain/entity/service.dart';
import 'package:flutter/material.dart';

import '../../../../l10n/app_localizations.dart';

class DeactivatedServiceListItem extends StatelessWidget {
  final Service service;
  final VoidCallback onReactivate;

  const DeactivatedServiceListItem({
    super.key,
    required this.service,
    required this.onReactivate,
  });

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context)!;

    return Container(
      margin: const EdgeInsets.only(bottom: 16),
      padding: const EdgeInsets.all(12),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(16),
        boxShadow: [
          BoxShadow(
            color: Colors.black.withAlpha(13),
            blurRadius: 10,
            offset: const Offset(0, 4),
          ),
        ],
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              _buildImage(),
              const SizedBox(width: 12),
              Flexible(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      service.name,
                      style: const TextStyle(
                        fontWeight: FontWeight.bold,
                        fontSize: 16,
                      ),
                    ),
                    const SizedBox(height: 4),
                    _buildCategoryTag(),
                    const SizedBox(height: 8),
                    Text(
                      service.description,
                      style: TextStyle(color: Colors.grey[600], fontSize: 13),
                      maxLines: 2,
                      overflow: TextOverflow.ellipsis,
                    ),
                  ],
                ),
              ),
            ],
          ),
          const SizedBox(height: 12),
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Text(
                'IQD ${service.price.toStringAsFixed(0)}', // العملة ثابتة
                style: const TextStyle(
                  fontWeight: FontWeight.bold,
                  fontSize: 18,
                ),
              ),
              SizedBox(
                width: 130,
                child: ElevatedButton.icon(
                  onPressed: onReactivate,
                  icon: const Icon(Icons.refresh, size: 18),
                  label: Text(l10n.reactivateButton), // تم استخدام المفتاح
                  style: ElevatedButton.styleFrom(
                    backgroundColor: Colors.green[600],
                    foregroundColor: Colors.white,
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(8),
                    ),
                    padding: const EdgeInsets.symmetric(
                      horizontal: 16,
                      vertical: 10,
                    ),
                  ),
                ),
              ),
            ],
          ),
        ],
      ),
    );
  }

  Widget _buildImage() {
    return ClipRRect(
      borderRadius: BorderRadius.circular(12),
      child: service.image.isNotEmpty
          ? FutureBuilder<Map<String, String>>(
              future: AuthHelper.getAuthHeaders(),
              builder: (context, snapshot) {
                if (!snapshot.hasData) {
                  return _buildImagePlaceholder();
                }
                return CachedNetworkImage(
                  imageUrl: "${BASE_URL}/files/image/services/${service.image}",
                  width: 80,
                  height: 80,
                  httpHeaders: snapshot.data!,
                  fit: BoxFit.cover,
                  placeholder: (context, url) => _buildImagePlaceholder(),
                  errorWidget: (context, url, error) =>
                      _buildImagePlaceholder(),
                );
              },
            )
          : _buildImagePlaceholder(),
    );
  }

  Widget _buildImagePlaceholder() {
    return Container(
      width: 80,
      height: 80,
      decoration: BoxDecoration(
        color: Colors.grey[200],
        borderRadius: BorderRadius.circular(12),
      ),
      child: const Icon(Icons.broken_image, color: Colors.grey, size: 40),
    );
  }

  Widget _buildCategoryTag() {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 4),
      decoration: BoxDecoration(
        color: _getCategoryColor(service.type).withAlpha(25),
        borderRadius: BorderRadius.circular(6),
      ),
      child: Text(
        service.type.displayName,
        style: TextStyle(
          color: _getCategoryColor(service.type),
          fontSize: 11,
          fontWeight: FontWeight.bold,
        ),
      ),
    );
  }

  Color _getCategoryColor(type) {
    switch (type) {
      case ServiceType.MAINTENANCE:
      case ServiceType.OIL_CHANGE:
      case ServiceType.INSPECTION:
        return Colors.blue[700]!;
      case ServiceType.REPAIR:
      case ServiceType.ENGINE_SERVICE:
      case ServiceType.TRANSMISSION:
      case ServiceType.ELECTRICAL:
      case ServiceType.EMERGENCY:
        return Colors.orange[700]!;
      default:
        return Colors.purple[700]!;
    }
  }
}
