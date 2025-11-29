import 'package:sim_info_app/core/utils/platform_utils.dart';
import 'package:sim_info_app/features/sim_info/data/datasources/android_sim_data_source.dart';
import 'package:sim_info_app/features/sim_info/data/datasources/ios_sim_data_source.dart';
import 'package:sim_info_app/features/sim_info/data/datasources/sim_data_source.dart';

import '../../domain/entities/sim_card_entity.dart';
import '../../domain/repositories/sim_repository.dart';

class SimRepositoryImpl implements SimRepository {
  late final SimDataSource _dataSource;

  SimRepositoryImpl() {
    if (PlatformUtils.isAndroid) {
      _dataSource = AndroidSimDataSource();
    } else {
      _dataSource = IosSimDataSource();
    }
  }

  @override
  Future<List<SimCardEntity>> getSimCards() async {
    return await _dataSource.getSimCards();
  }

  @override
  Future<bool> requestPermissions() async {
    return await _dataSource.requestPermissions();
  }
}
