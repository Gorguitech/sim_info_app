import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:sim_info_app/core/utils/platform_utils.dart';
import 'package:sim_info_app/features/sim_info/domain/repositories/sim_repository_impl.dart';
import 'package:sim_info_app/features/sim_info/domain/usecases/get_sim_cards_usecase.dartget_sim_cards_usecase.dart';
import '../../domain/entities/sim_card_entity.dart';

final simInfoProvider = StateNotifierProvider<SimInfoNotifier, SimInfoState>(
  (ref) => SimInfoNotifier(),
);

class SimInfoState {
  final List<SimCardEntity> simCards;
  final bool isLoading;
  final String? error;
  final bool permissionsGranted;

  const SimInfoState({
    this.simCards = const [],
    this.isLoading = false,
    this.error,
    this.permissionsGranted = false,
  });

  SimInfoState copyWith({
    List<SimCardEntity>? simCards,
    bool? isLoading,
    String? error,
    bool? permissionsGranted,
  }) {
    return SimInfoState(
      simCards: simCards ?? this.simCards,
      isLoading: isLoading ?? this.isLoading,
      error: error ?? this.error,
      permissionsGranted: permissionsGranted ?? this.permissionsGranted,
    );
  }
}

class SimInfoNotifier extends StateNotifier<SimInfoState> {
  final GetSimCardsUseCase _getSimCardsUseCase;

  SimInfoNotifier()
      : _getSimCardsUseCase = GetSimCardsUseCase(SimRepositoryImpl()),
        super(const SimInfoState());

  Future<void> loadSimCards() async {
    state = state.copyWith(isLoading: true, error: null);

    try {
      final simCards = await _getSimCardsUseCase();
      state = state.copyWith(
        simCards: simCards,
        isLoading: false,
        permissionsGranted: true,
      );
    } catch (e) {
      // Sur iOS, on ne bloque pas sur les erreurs
      if (PlatformUtils.isIOS) {
        // On retourne des données basiques pour iOS
        state = state.copyWith(
          simCards: _getBasicIosData(),
          isLoading: false,
          permissionsGranted: true,
          error: null, // Pas d'erreur sur iOS
        );
      } else {
        // Sur Android, on montre l'erreur normale
        state = state.copyWith(
          isLoading: false,
          error: e.toString(),
          permissionsGranted: false,
        );
      }
    }
  }

  Future<void> requestPermissionsAndLoad() async {
    state = state.copyWith(isLoading: true, error: null);

    try {
      final repository = SimRepositoryImpl();

      // Sur iOS, on ne demande pas vraiment de permissions spécifiques
      if (PlatformUtils.isIOS) {
        await loadSimCards();
      } else {
        // Sur Android, on demande les permissions
        final permissionsGranted = await repository.requestPermissions();

        if (permissionsGranted) {
          await loadSimCards();
        } else {
          state = state.copyWith(
            isLoading: false,
            error:
                'Permissions refusées. Veuillez autoriser l\'accès aux informations du téléphone.',
            permissionsGranted: false,
          );
        }
      }
    } catch (e) {
      if (PlatformUtils.isIOS) {
        // Sur iOS, on retourne des données basiques même en cas d'erreur
        state = state.copyWith(
          simCards: _getBasicIosData(),
          isLoading: false,
          permissionsGranted: true,
          error: null,
        );
      } else {
        state = state.copyWith(
          isLoading: false,
          error: 'Erreur: $e',
          permissionsGranted: false,
        );
      }
    }
  }

  // Données basiques pour iOS
  List<SimCardEntity> _getBasicIosData() {
    return [
      SimCardEntity(
        slotIndex: 0,
        displayName: 'iPhone',
        phoneNumber: null,
        carrierName: 'Opérateur Mobile',
        countryCode: null,
        countryIso: null,
        simSerialNumber: null,
        isDataRoaming: false,
        isNetworkRoaming: false,
      ),
    ];
  }

  void clearError() {
    state = state.copyWith(error: null);
  }

  void retry() {
    requestPermissionsAndLoad();
  }
}
