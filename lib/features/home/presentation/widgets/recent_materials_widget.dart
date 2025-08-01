import 'package:flutter/material.dart';
import 'package:get/get.dart';

import '../../../../core/constants/app_constants.dart';
import '../../../../core/constants/app_styles.dart';
import '../../../material/domain/entities/material_entity.dart';

class RecentMaterialsWidget extends StatelessWidget {
  final List<MaterialEntity> materials;
  final Function(MaterialEntity) onMaterialTap;

  const RecentMaterialsWidget({
    super.key,
    required this.materials,
    required this.onMaterialTap,
  });

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          'Materi Terbaru',
          style: Get.textTheme.titleMedium?.copyWith(
            fontWeight: FontWeight.w600,
          ),
        ),
        const SizedBox(height: AppConstants.mediumSpacing),
        Expanded(
          child: ListView.builder(
            itemCount: materials.length,
            itemBuilder: (context, index) {
              final material = materials[index];
              return _buildMaterialCard(material);
            },
          ),
        ),
      ],
    );
  }

  Widget _buildMaterialCard(MaterialEntity material) {
    return Card(
      margin: const EdgeInsets.only(bottom: AppConstants.smallSpacing),
      elevation: AppDimensions.lowElevation,
      child: InkWell(
        onTap: () => onMaterialTap(material),
        borderRadius: BorderRadius.circular(AppDimensions.mediumRadius),
        child: Padding(
          padding: const EdgeInsets.all(AppConstants.mediumSpacing),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Row(
                children: [
                  Icon(
                    Icons.description_outlined,
                    size: AppDimensions.mediumIcon,
                    color: Get.theme.colorScheme.primary,
                  ),
                  const SizedBox(width: AppConstants.smallSpacing),
                  Expanded(
                    child: Text(
                      material.title,
                      style: Get.textTheme.titleSmall?.copyWith(
                        fontWeight: FontWeight.w600,
                      ),
                      maxLines: 1,
                      overflow: TextOverflow.ellipsis,
                    ),
                  ),
                ],
              ),
              const SizedBox(height: AppConstants.smallSpacing),
              Text(
                _getFileName(material.filePath),
                style: Get.textTheme.bodySmall?.copyWith(
                  color: Get.theme.colorScheme.onSurfaceVariant,
                ),
                maxLines: 1,
                overflow: TextOverflow.ellipsis,
              ),
              if (material.lastOpened != null) ...[
                const SizedBox(height: AppConstants.smallSpacing),
                Text(
                  'Terakhir dibuka: ${_formatDate(material.lastOpened!)}',
                  style: Get.textTheme.bodySmall?.copyWith(
                    color: Get.theme.colorScheme.onSurfaceVariant,
                    fontSize: 11,
                  ),
                ),
              ],
            ],
          ),
        ),
      ),
    );
  }

  String _getFileName(String path) {
    return path.split('/').last;
  }

  String _formatDate(DateTime date) {
    final now = DateTime.now();
    final difference = now.difference(date);

    if (difference.inDays > 0) {
      return '${difference.inDays} hari lalu';
    } else if (difference.inHours > 0) {
      return '${difference.inHours} jam lalu';
    } else if (difference.inMinutes > 0) {
      return '${difference.inMinutes} menit lalu';
    } else {
      return 'Baru saja';
    }
  }
}
