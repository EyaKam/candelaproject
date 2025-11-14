// Fichier : models/system.dart
class System {
  final String name;
  final String type;
  final String status;
  final double totalFlow;
  final double totalEnergy;
  final DateTime createdAt;
  final String operationFrequency;
  final String outputCurrent;
  final String operationTime;
  final String busVoltage;
  final String outputVoltage;
  final String errorCode;
  final String realTimePower;
  
  System({
    required this.name,
    required this.type,
    required this.status,
    required this.totalFlow,
    required this.totalEnergy,
    required this.createdAt,
    required this.operationFrequency,
    required this.outputCurrent,
    required this.operationTime,
    required this.busVoltage,
    required this.outputVoltage,
    required this.errorCode,
    required this.realTimePower,
  });
}