import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import '../../../../core/utils/platform_utils.dart';

class PlatformInfoHeader extends ConsumerWidget {
  const PlatformInfoHeader({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final platformName = PlatformUtils.platformName;

    return Card(
      child: Padding(
        padding: const EdgeInsets.all(16.0),
        child: Row(
          children: [
            Icon(
              PlatformUtils.isAndroid ? Icons.android : Icons.phone_iphone,
              color: Theme.of(context).colorScheme.primary,
            ),
            const SizedBox(width: 12),
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    'Informations SIM - $platformName',
                    style: Theme.of(context).textTheme.titleMedium?.copyWith(
                          fontWeight: FontWeight.bold,
                        ),
                  ),
                  const SizedBox(height: 4),
                  Text(
                    _getPlatformInfoText(),
                    style: Theme.of(context).textTheme.bodySmall?.copyWith(
                          color: Theme.of(context).colorScheme.onSurfaceVariant,
                        ),
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }

  String _getPlatformInfoText() {
    if (PlatformUtils.isAndroid) {
      return 'Sur Android, plus d\'informations sont disponibles (numéro, opérateur, etc.)';
    } else if (PlatformUtils.isIOS) {
      return 'Sur iOS, l\'accès aux informations SIM est limité pour des raisons de confidentialité';
    }
    return 'Plateforme non supportée';
  }
}
