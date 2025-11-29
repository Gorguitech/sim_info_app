class SimCardEntity {
  final int slotIndex;
  final String? displayName;
  final String? phoneNumber;
  final String? carrierName;
  final String? countryCode;
  final String? countryIso;
  final String? simSerialNumber;
  final bool? isDataRoaming;
  final bool? isNetworkRoaming;

  const SimCardEntity({
    required this.slotIndex,
    this.displayName,
    this.phoneNumber,
    this.carrierName,
    this.countryCode,
    this.countryIso,
    this.simSerialNumber,
    this.isDataRoaming,
    this.isNetworkRoaming,
  });

  String get slotLabel => 'SIM ${slotIndex + 1}';

  SimCardEntity copyWith({
    int? slotIndex,
    String? displayName,
    String? phoneNumber,
    String? carrierName,
    String? countryCode,
    String? countryIso,
    String? simSerialNumber,
    bool? isDataRoaming,
    bool? isNetworkRoaming,
  }) {
    return SimCardEntity(
      slotIndex: slotIndex ?? this.slotIndex,
      displayName: displayName ?? this.displayName,
      phoneNumber: phoneNumber ?? this.phoneNumber,
      carrierName: carrierName ?? this.carrierName,
      countryCode: countryCode ?? this.countryCode,
      countryIso: countryIso ?? this.countryIso,
      simSerialNumber: simSerialNumber ?? this.simSerialNumber,
      isDataRoaming: isDataRoaming ?? this.isDataRoaming,
      isNetworkRoaming: isNetworkRoaming ?? this.isNetworkRoaming,
    );
  }

  @override
  String toString() {
    return 'SimCardEntity{slotIndex: $slotIndex, displayName: $displayName, phoneNumber: $phoneNumber, carrierName: $carrierName, countryCode: $countryCode, countryIso: $countryIso}';
  }
}
