import '../../domain/entities/sim_card_entity.dart';

class SimCardModel extends SimCardEntity {
  const SimCardModel({
    required super.slotIndex,
    super.displayName,
    super.phoneNumber,
    super.carrierName,
    super.countryCode,
    super.countryIso,
    super.simSerialNumber,
    super.isDataRoaming,
    super.isNetworkRoaming,
  });

  factory SimCardModel.fromEntity(SimCardEntity entity) {
    return SimCardModel(
      slotIndex: entity.slotIndex,
      displayName: entity.displayName,
      phoneNumber: entity.phoneNumber,
      carrierName: entity.carrierName,
      countryCode: entity.countryCode,
      countryIso: entity.countryIso,
      simSerialNumber: entity.simSerialNumber,
      isDataRoaming: entity.isDataRoaming,
      isNetworkRoaming: entity.isNetworkRoaming,
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'slotIndex': slotIndex,
      'displayName': displayName,
      'phoneNumber': phoneNumber,
      'carrierName': carrierName,
      'countryCode': countryCode,
      'countryIso': countryIso,
      'simSerialNumber': simSerialNumber,
      'isDataRoaming': isDataRoaming,
      'isNetworkRoaming': isNetworkRoaming,
    };
  }
}
