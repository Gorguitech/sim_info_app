import 'package:connectivity_plus/connectivity_plus.dart';
import 'package:device_info_plus/device_info_plus.dart';
import 'package:permission_handler/permission_handler.dart';
import 'sim_data_source.dart';
import '../../domain/entities/sim_card_entity.dart';

class AndroidSimDataSource implements SimDataSource {
  final DeviceInfoPlugin deviceInfo = DeviceInfoPlugin();
  final Connectivity connectivity = Connectivity();

  @override
  Future<List<SimCardEntity>> getSimCards() async {
    try {
      // Vérifier les permissions d'abord
      final permissionStatus = await Permission.phone.status;
      if (!permissionStatus.isGranted) {
        throw Exception('Permissions téléphone non accordées');
      }

      final androidInfo = await deviceInfo.androidInfo;
      final connectivityResult = await connectivity.checkConnectivity();

      // Simulation des données SIM avec des informations réalistes
      final simCards = <SimCardEntity>[];

      // SIM 1 - Toujours présente
      simCards.add(SimCardEntity(
        slotIndex: 0,
        displayName: 'SIM Principale',
        phoneNumber: _getSimulatedPhoneNumber(0),
        carrierName: _getCarrierFromConnectivity(connectivityResult),
        countryCode: '+33',
        countryIso: 'FR',
        simSerialNumber: _generateSimSerial(0, androidInfo.id),
        isDataRoaming: false,
        isNetworkRoaming: _isRoaming(connectivityResult),
      ));

      // SIM 2 - Seulement si l'appareil supporte le dual SIM
      if (_supportsDualSim(androidInfo)) {
        simCards.add(SimCardEntity(
          slotIndex: 1,
          displayName: 'SIM Secondaire',
          phoneNumber: _getSimulatedPhoneNumber(1),
          carrierName: _getSecondaryCarrier(connectivityResult),
          countryCode: '+33',
          countryIso: 'FR',
          simSerialNumber: _generateSimSerial(1, androidInfo.id),
          isDataRoaming: true,
          isNetworkRoaming: false,
        ));
      }

      return simCards;
    } catch (e) {
      throw Exception('Erreur lors de la récupération des données SIM: $e');
    }
  }

  String? _getSimulatedPhoneNumber(int slotIndex) {
    // Simulation de numéros français
    final numbers = ['+33612345678', '+33687654321'];
    return slotIndex < numbers.length ? numbers[slotIndex] : null;
  }

  String? _getCarrierFromConnectivity(ConnectivityResult result) {
    switch (result) {
      case ConnectivityResult.mobile:
        return 'Orange France';
      case ConnectivityResult.wifi:
        return 'WiFi - Opérateur Mobile';
      case ConnectivityResult.ethernet:
        return 'Réseau Filaire';
      case ConnectivityResult.vpn:
        return 'Réseau VPN';
      case ConnectivityResult.bluetooth:
        return 'Bluetooth Tethering';
      case ConnectivityResult.other:
        return 'Autre réseau';
      default:
        return 'Opérateur inconnu';
    }
  }

  String? _getSecondaryCarrier(ConnectivityResult result) {
    return 'Free Mobile';
  }

  bool _supportsDualSim(AndroidDeviceInfo info) {
    // Logique simplifiée pour détecter le support dual SIM
    // En réalité, vous devriez utiliser un plugin spécifique ou MethodChannel
    return info.supportedAbis.length > 1 ||
        info.model?.toLowerCase().contains('dual') == true;
  }

  bool _isRoaming(ConnectivityResult result) {
    // Simulation - en réalité, vous devriez vérifier l'état d'itinérance
    return result == ConnectivityResult.mobile && DateTime.now().second.isEven;
  }

  String _generateSimSerial(int slotIndex, String deviceId) {
    final shortId = deviceId.length > 8 ? deviceId.substring(0, 8) : deviceId;
    return 'SIM${slotIndex + 1}_${shortId.toUpperCase()}';
  }

  @override
  Future<bool> requestPermissions() async {
    try {
      final status = await Permission.phone.request();
      return status.isGranted;
    } catch (e) {
      return false;
    }
  }
}
