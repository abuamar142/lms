import 'package:flutter/material.dart';
import 'package:flutter_markdown/flutter_markdown.dart';
import 'package:get/get.dart';
import 'package:url_launcher/url_launcher.dart';

import '../../../../core/constants/app_styles.dart';
import '../../../../core/helpers/snackbar_helper.dart';
import '../../../material/domain/entities/material_entity.dart';

class MaterialViewerWidget extends StatelessWidget {
  final MaterialEntity material;
  final double fontSize;
  final String fontFamily;

  const MaterialViewerWidget({
    super.key,
    required this.material,
    required this.fontSize,
    required this.fontFamily,
  });

  @override
  Widget build(BuildContext context) {
    final theme = Get.theme;
    final colorScheme = theme.colorScheme;

    return Container(
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: colorScheme.surface,
        borderRadius: BorderRadius.circular(8),
      ),
      child: Markdown(
        data: material.content,
        styleSheet: _buildMarkdownStyleSheet(),
        onTapLink: (text, href, title) {
          _handleLinkTap(href);
        },
      ),
    );
  }

  MarkdownStyleSheet _buildMarkdownStyleSheet() {
    final theme = Get.theme;
    final colorScheme = theme.colorScheme;

    final baseStyle = TextStyle(
      fontSize: fontSize,
      fontFamily: fontFamily == 'System' ? null : fontFamily,
      color: colorScheme.onSurface,
      height: 1.6, // Better line height for readability
    );

    return MarkdownStyleSheet(
      p: baseStyle.copyWith(
        color: colorScheme.onSurface.withValues(alpha: 0.9),
      ),
      h1: baseStyle.copyWith(
        fontSize: fontSize + 10,
        fontWeight: FontWeight.bold,
        color: colorScheme.primary,
        height: 1.4,
      ),
      h2: baseStyle.copyWith(
        fontSize: fontSize + 6,
        fontWeight: FontWeight.bold,
        color: colorScheme.primary,
        height: 1.4,
      ),
      h3: baseStyle.copyWith(
        fontSize: fontSize + 2,
        fontWeight: FontWeight.w600,
        color: colorScheme.primary,
        height: 1.4,
      ),
      h4: baseStyle.copyWith(
        fontSize: fontSize + 1,
        fontWeight: FontWeight.w600,
        color: colorScheme.onSurface.withValues(alpha: 0.9),
      ),
      h5: baseStyle.copyWith(
        fontWeight: FontWeight.w500,
        color: colorScheme.onSurface.withValues(alpha: 0.9),
      ),
      h6: baseStyle.copyWith(
        fontWeight: FontWeight.w500,
        color: colorScheme.onSurface.withValues(alpha: 0.8),
      ),
      code: baseStyle.copyWith(
        fontFamily: 'monospace',
        backgroundColor: colorScheme.surfaceContainer,
        color: colorScheme.onSurface.withValues(alpha: 0.9),
        fontSize: fontSize - 1,
      ),
      codeblockDecoration: BoxDecoration(
        color: colorScheme.surfaceContainer,
        borderRadius: BorderRadius.circular(AppDimensions.smallRadius),
        border: Border.all(color: colorScheme.outline.withValues(alpha: 0.3)),
      ),
      blockquote: baseStyle.copyWith(
        color: colorScheme.onSurface.withValues(alpha: 0.8),
        fontStyle: FontStyle.italic,
      ),
      blockquoteDecoration: BoxDecoration(
        border: Border(
          left: BorderSide(
            color: colorScheme.primary.withValues(alpha: 0.4),
            width: 4,
          ),
        ),
      ),
      listBullet: baseStyle.copyWith(
        color: colorScheme.onSurface.withValues(alpha: 0.9),
      ),
      tableHead: baseStyle.copyWith(
        fontWeight: FontWeight.bold,
        color: colorScheme.onSurface.withValues(alpha: 0.9),
      ),
      tableBody: baseStyle.copyWith(
        color: colorScheme.onSurface.withValues(alpha: 0.9),
      ),
      a: baseStyle.copyWith(
        color: colorScheme.primary,
        decoration: TextDecoration.underline,
        decorationColor: colorScheme.primary.withValues(alpha: 0.6),
      ),
    );
  }

  Future<void> _handleLinkTap(String? href) async {
    if (href == null || href.isEmpty) {
      SnackbarHelper.showWarning('Link tidak valid');
      return;
    }

    try {
      final uri = Uri.parse(href);

      // Validasi bahwa ini adalah URL yang valid
      if (!uri.hasScheme ||
          (!uri.scheme.startsWith('http') && !uri.scheme.startsWith('https'))) {
        SnackbarHelper.showWarning('Hanya link HTTP/HTTPS yang didukung');
        return;
      }

      // Cek apakah URL dapat dibuka
      if (await canLaunchUrl(uri)) {
        await launchUrl(uri, mode: LaunchMode.externalApplication);
        SnackbarHelper.showInfo('Membuka link di browser...');
      } else {
        SnackbarHelper.showError('Tidak dapat membuka link: $href');
      }
    } catch (e) {
      SnackbarHelper.showError('Error saat membuka link: ${e.toString()}');
    }
  }
}
