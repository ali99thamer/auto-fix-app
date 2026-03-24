enum ServiceType {
  MAINTENANCE,
  REPAIR,
  DIAGNOSTIC,
  INSPECTION,
  OIL_CHANGE,
  BRAKE_SERVICE,
  TIRE_SERVICE,
  ALIGNMENT,
  BATTERY_SERVICE,
  ENGINE_SERVICE,
  TRANSMISSION,
  ELECTRICAL,
  AIR_CONDITIONING,
  COOLING_SYSTEM,
  EXHAUST_SYSTEM,
  SUSPENSION,
  BODYWORK,
  PAINTING,
  EMERGENCY,
}

extension ServiceTypeExtension on ServiceType {
  /// Returns the backend-compatible string representation
  String toBackendString() {
    return toString().split('.').last;
  }

  /// Returns a user-friendly display name
  String get displayName {
    switch (this) {
      case ServiceType.MAINTENANCE:
        return 'Maintenance';
      case ServiceType.REPAIR:
        return 'Repair';
      case ServiceType.DIAGNOSTIC:
        return 'Diagnostic';
      case ServiceType.INSPECTION:
        return 'Inspection';
      case ServiceType.OIL_CHANGE:
        return 'Oil Change';
      case ServiceType.BRAKE_SERVICE:
        return 'Brake Service';
      case ServiceType.TIRE_SERVICE:
        return 'Tire Service';
      case ServiceType.ALIGNMENT:
        return 'Alignment';
      case ServiceType.BATTERY_SERVICE:
        return 'Battery Service';
      case ServiceType.ENGINE_SERVICE:
        return 'Engine Service';
      case ServiceType.TRANSMISSION:
        return 'Transmission';
      case ServiceType.ELECTRICAL:
        return 'Electrical';
      case ServiceType.AIR_CONDITIONING:
        return 'Air Conditioning';
      case ServiceType.COOLING_SYSTEM:
        return 'Cooling System';
      case ServiceType.EXHAUST_SYSTEM:
        return 'Exhaust System';
      case ServiceType.SUSPENSION:
        return 'Suspension';
      case ServiceType.BODYWORK:
        return 'Bodywork';
      case ServiceType.PAINTING:
        return 'Painting';
      case ServiceType.EMERGENCY:
        return 'Emergency';
    }
  }

  /// Parse a string to ServiceType
  static ServiceType fromString(String value) {
    final upperValue = value.toUpperCase();
    return ServiceType.values.firstWhere(
      (type) => type.toBackendString() == upperValue,
      orElse: () => ServiceType.MAINTENANCE, // Default fallback
    );
  }
}
