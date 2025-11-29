import '../entities/sim_card_entity.dart';

abstract class SimRepository {
  Future<List<SimCardEntity>> getSimCards();
  Future<bool> requestPermissions();
}
