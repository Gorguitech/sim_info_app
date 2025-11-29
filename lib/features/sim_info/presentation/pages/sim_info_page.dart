import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:sim_info_app/features/sim_info/domain/entities/sim_card_entity.dart';
import '../providers/sim_info_provider.dart';
import '../widgets/sim_card_widget.dart';
import '../widgets/platform_info_header.dart';
import '../widgets/loading_widget.dart';
import '../widgets/error_widget.dart';
import '../widgets/empty_state_widget.dart';
import '../../../../core/utils/platform_utils.dart';

class SimInfoPage extends ConsumerStatefulWidget {
  const SimInfoPage({super.key});

  @override
  ConsumerState<SimInfoPage> createState() => _SimInfoPageState();
}

class _SimInfoPageState extends ConsumerState<SimInfoPage> {
  @override
  void initState() {
    super.initState();
    WidgetsBinding.instance.addPostFrameCallback((_) {
      _loadSimData();
    });
  }

  void _loadSimData() {
    ref.read(simInfoProvider.notifier).requestPermissionsAndLoad();
  }

  @override
  Widget build(BuildContext context) {
    final state = ref.watch(simInfoProvider);

    return Scaffold(
      appBar: AppBar(
        title: const Text('Informations SIM'),
        backgroundColor: Theme.of(context).colorScheme.inversePrimary,
        actions: [
          IconButton(
            icon: const Icon(Icons.refresh),
            onPressed: _loadSimData,
          ),
        ],
      ),
      body: Padding(
        padding: const EdgeInsets.all(16.0),
        child: Column(
          children: [
            const PlatformInfoHeader(),
            const SizedBox(height: 16),
            Expanded(
              child: _buildContent(state),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildContent(SimInfoState state) {
    if (state.isLoading) {
      return const LoadingWidget();
    }

    // Gestion spéciale pour iOS - même avec une "erreur", on affiche les données
    if (state.error != null && state.simCards.isEmpty && !PlatformUtils.isIOS) {
      return CustomErrorWidget(
        message: state.error!,
        onRetry: _loadSimData,
      );
    }

    // Sur iOS, si on a des cartes SIM mais aussi une erreur, on affiche les deux
    if (state.error != null && state.simCards.isNotEmpty) {
      return Column(
        children: [
          // Message d'information (pas d'erreur bloquante)
          Container(
            width: double.infinity,
            margin: const EdgeInsets.only(bottom: 16),
            padding: const EdgeInsets.all(12),
            decoration: BoxDecoration(
              color: Theme.of(context).colorScheme.surfaceVariant,
              borderRadius: BorderRadius.circular(8),
            ),
            child: Row(
              children: [
                Icon(
                  Icons.info_outline,
                  color: Theme.of(context).colorScheme.primary,
                ),
                const SizedBox(width: 8),
                Expanded(
                  child: Text(
                    PlatformUtils.isIOS
                        ? 'Informations limitées sur iOS'
                        : state.error!,
                    style: Theme.of(context).textTheme.bodyMedium,
                  ),
                ),
              ],
            ),
          ),
          // Liste des cartes SIM
          Expanded(
            child: _buildSimCardsList(state.simCards),
          ),
        ],
      );
    }

    if (state.simCards.isEmpty) {
      return EmptyStateWidget(
        title:
            PlatformUtils.isIOS ? 'Appareil iOS' : 'Aucune carte SIM détectée',
        message: _getEmptyStateMessage(),
        icon: PlatformUtils.isIOS ? Icons.phone_iphone : Icons.sim_card_alert,
      );
    }

    return _buildSimCardsList(state.simCards);
  }

  Widget _buildSimCardsList(List<SimCardEntity> simCards) {
    return ListView.builder(
      itemCount: simCards.length,
      itemBuilder: (context, index) {
        final simCard = simCards[index];
        return Padding(
          padding: const EdgeInsets.only(bottom: 12.0),
          child: SimCardWidget(simCard: simCard),
        );
      },
    );
  }

  String _getEmptyStateMessage() {
    if (PlatformUtils.isIOS) {
      return 'Les informations détaillées des cartes SIM ne sont pas accessibles sur iOS pour des raisons de confidentialité. Seules les informations basiques de l\'appareil sont disponibles.';
    } else {
      return 'Aucune carte SIM n\'a été trouvée ou les informations ne sont pas accessibles. Vérifiez les permissions de l\'application.';
    }
  }
}
