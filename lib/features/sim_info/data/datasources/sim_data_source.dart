import '../../domain/entities/sim_card_entity.dart';

abstract class SimDataSource {
  Future<List<SimCardEntity>> getSimCards();
  Future<bool> requestPermissions();
}
