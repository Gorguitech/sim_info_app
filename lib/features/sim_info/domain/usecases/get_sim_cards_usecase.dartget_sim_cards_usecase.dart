import '../entities/sim_card_entity.dart';
import '../repositories/sim_repository.dart';

class GetSimCardsUseCase {
  final SimRepository repository;

  GetSimCardsUseCase(this.repository);

  Future<List<SimCardEntity>> call() async {
    return await repository.getSimCards();
  }
}
