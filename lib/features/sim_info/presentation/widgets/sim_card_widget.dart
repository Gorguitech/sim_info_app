import 'package:flutter/material.dart';
import '../../domain/entities/sim_card_entity.dart';
import '../../../../core/utils/platform_utils.dart';

class SimCardWidget extends StatelessWidget {
  final SimCardEntity simCard;

  const SimCardWidget({super.key, required this.simCard});

  @override
  Widget build(BuildContext context) {
    return Card(
      child: Padding(
        padding: const EdgeInsets.all(16.0),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Row(
              children: [
                Icon(
                  Icons.sim_card,
                  color: Theme.of(context).colorScheme.primary,
                  size: 24,
                ),
                const SizedBox(width: 12),
                Text(
                  simCard.slotLabel,
                  style: Theme.of(context).textTheme.titleMedium?.copyWith(
                        fontWeight: FontWeight.bold,
                      ),
                ),
                if (simCard.displayName != null) ...[
                  const SizedBox(width: 8),
                  Chip(
                    label: Text(simCard.displayName!),
                    visualDensity: VisualDensity.compact,
                  ),
                ],
              ],
            ),
            const SizedBox(height: 12),
            _buildInfoRow('Opérateur', simCard.carrierName ?? 'Non disponible'),
            _buildInfoRow('Numéro', _formatPhoneNumber(simCard.phoneNumber)),
            if (simCard.countryIso != null || simCard.countryCode != null)
              _buildInfoRow(
                'Pays',
                '${simCard.countryIso ?? ''} ${simCard.countryCode ?? ''}'
                    .trim(),
              ),
            if (PlatformUtils.isAndroid && simCard.simSerialNumber != null)
              _buildInfoRow('Numéro de série', simCard.simSerialNumber!),
            if (simCard.isDataRoaming != null ||
                simCard.isNetworkRoaming != null)
              _buildRoamingInfo(),
          ],
        ),
      ),
    );
  }

  Widget _buildInfoRow(String label, String value) {
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 4.0),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          SizedBox(
            width: 100,
            child: Text(
              '$label:',
              style: const TextStyle(fontWeight: FontWeight.w500),
            ),
          ),
          Expanded(
            child: Text(
              value.isEmpty ? 'Non disponible' : value,
              style: TextStyle(
                color: value.isEmpty ? Colors.grey : null,
              ),
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildRoamingInfo() {
    final roamingStatus = [];
    if (simCard.isDataRoaming == true) roamingStatus.add('Données');
    if (simCard.isNetworkRoaming == true) roamingStatus.add('Réseau');

    if (roamingStatus.isEmpty) return const SizedBox();

    return Padding(
      padding: const EdgeInsets.only(top: 8.0),
      child: Row(
        children: [
          Icon(
            Icons.warning_amber,
            color: Colors.orange,
            size: 16,
          ),
          const SizedBox(width: 8),
          Text(
            'En itinérance (${roamingStatus.join(', ')})',
            style: const TextStyle(color: Colors.orange),
          ),
        ],
      ),
    );
  }

  String _formatPhoneNumber(String? phoneNumber) {
    if (phoneNumber == null || phoneNumber.isEmpty) {
      return PlatformUtils.isIOS ? 'Non accessible sur iOS' : 'Non disponible';
    }
    return phoneNumber;
  }
}
