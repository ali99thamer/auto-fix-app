import 'package:cached_network_image/cached_network_image.dart';
import 'package:car_fix_app/core/enums/service_type.dart';
import 'package:car_fix_app/core/texts/urls.dart';
import 'package:car_fix_app/core/utils/auth_helper.dart';
import 'package:car_fix_app/features/services/domain/entity/service.dart';
import 'package:flutter/material.dart';

import '../../../../l10n/app_localizations.dart';

class ServiceListItem extends StatelessWidget {
  final Service service;
  final VoidCallback onEdit;
  final VoidCallback onDelete;

  const ServiceListItem({
    super.key,
    required this.service,
    required this.onEdit,
    required this.onDelete,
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
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Row(
                      mainAxisAlignment: MainAxisAlignment.spaceBetween,
                      children: [
                        Expanded(
                          child: Text(
                            service.name,
                            style: const TextStyle(
                              fontWeight: FontWeight.bold,
                              fontSize: 16,
                            ),
                          ),
                        ),
                        const Icon(Icons.more_vert, color: Colors.grey),
                      ],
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
                'IQD ${service.price.toStringAsFixed(0)}',
                style: const TextStyle(
                  fontWeight: FontWeight.bold,
                  fontSize: 18,
                ),
              ),
              Row(
                children: [
                  _buildActionButton(
                    icon: Icons.edit,
                    label: l10n.editButton, // مفتاح: تعديل
                    color: Colors.blue[50]!,
                    textColor: Colors.blue,
                    onPressed: onEdit,
                  ),
                  const SizedBox(width: 8),
                  _buildActionButton(
                    icon: Icons.delete,
                    label: '',
                    color: Colors.red[50]!,
                    textColor: Colors.red,
                    onPressed: onDelete,
                  ),
                ],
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
                  imageUrl: "$BASE_URL/files/image/services/${service.image}",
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
      color: Colors.grey[200],
      child: const Icon(Icons.broken_image, color: Colors.grey),
    );
  }

  Widget _buildCategoryTag() {
    Color? bgColor;
    Color? textColor;

    switch (service.type) {
      case ServiceType.MAINTENANCE:
      case ServiceType.OIL_CHANGE:
      case ServiceType.INSPECTION:
        bgColor = Colors.blue[50];
        textColor = Colors.blue[700];
        break;
      case ServiceType.REPAIR:
      case ServiceType.ENGINE_SERVICE:
      case ServiceType.TRANSMISSION:
      case ServiceType.ELECTRICAL:
      case ServiceType.EMERGENCY:
        bgColor = Colors.orange[50];
        textColor = Colors.orange[700];
        break;
      case ServiceType.DIAGNOSTIC:
      case ServiceType.BRAKE_SERVICE:
      case ServiceType.TIRE_SERVICE:
      case ServiceType.ALIGNMENT:
      case ServiceType.BATTERY_SERVICE:
      case ServiceType.AIR_CONDITIONING:
      case ServiceType.COOLING_SYSTEM:
      case ServiceType.EXHAUST_SYSTEM:
      case ServiceType.SUSPENSION:
      case ServiceType.BODYWORK:
      case ServiceType.PAINTING:
        bgColor = Colors.purple[50];
        textColor = Colors.purple[700];
        break;
    }

    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 4),
      decoration: BoxDecoration(
        color: bgColor,
        borderRadius: BorderRadius.circular(6),
      ),
      child: Text(
        service.type.displayName,
        style: TextStyle(
          color: textColor,
          fontSize: 11,
          fontWeight: FontWeight.bold,
        ),
      ),
    );
  }

  Widget _buildActionButton({
    required IconData icon,
    required String label,
    required Color color,
    required Color textColor,
    required VoidCallback onPressed,
  }) {
    return GestureDetector(
      onTap: onPressed,
      child: Container(
        padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 6),
        decoration: BoxDecoration(
          color: color,
          borderRadius: BorderRadius.circular(8),
        ),
        child: Row(
          children: [
            Icon(icon, size: 16, color: textColor),
            if (label.isNotEmpty) ...[
              const SizedBox(width: 4),
              Text(
                label,
                style: TextStyle(
                  color: textColor,
                  fontWeight: FontWeight.bold,
                  fontSize: 13,
                ),
              ),
            ],
          ],
        ),
      ),
    );
  }
}
