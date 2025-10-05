import 'package:equatable/equatable.dart';

/// Counter Model
/// 
/// This model represents counter data in the application.
/// It uses Equatable for value comparison and immutability.
class Counter extends Equatable {
  const Counter({
    required this.id,
    required this.value,
    this.name = 'Default Counter',
    this.maxValue = 100,
    this.minValue = 0,
    this.createdAt,
    this.updatedAt,
  });

  final String id;
  final int value;
  final String name;
  final int maxValue;
  final int minValue;
  final DateTime? createdAt;
  final DateTime? updatedAt;

  @override
  List<Object?> get props => [
        id,
        value,
        name,
        maxValue,
        minValue,
        createdAt,
        updatedAt,
      ];

  /// Creates a copy of this counter with the given fields replaced
  Counter copyWith({
    String? id,
    int? value,
    String? name,
    int? maxValue,
    int? minValue,
    DateTime? createdAt,
    DateTime? updatedAt,
  }) {
    return Counter(
      id: id ?? this.id,
      value: value ?? this.value,
      name: name ?? this.name,
      maxValue: maxValue ?? this.maxValue,
      minValue: minValue ?? this.minValue,
      createdAt: createdAt ?? this.createdAt,
      updatedAt: updatedAt ?? this.updatedAt,
    );
  }

  /// Creates a Counter from a JSON map
  factory Counter.fromJson(Map<String, dynamic> json) {
    return Counter(
      id: json['id'] as String,
      value: json['value'] as int,
      name: json['name'] as String? ?? 'Default Counter',
      maxValue: json['maxValue'] as int? ?? 100,
      minValue: json['minValue'] as int? ?? 0,
      createdAt: json['createdAt'] != null 
          ? DateTime.parse(json['createdAt'] as String)
          : null,
      updatedAt: json['updatedAt'] != null
          ? DateTime.parse(json['updatedAt'] as String)
          : null,
    );
  }

  /// Converts the Counter to a JSON map
  Map<String, dynamic> toJson() {
    return {
      'id': id,
      'value': value,
      'name': name,
      'maxValue': maxValue,
      'minValue': minValue,
      'createdAt': createdAt?.toIso8601String(),
      'updatedAt': updatedAt?.toIso8601String(),
    };
  }

  /// Check if the counter is at its maximum value
  bool get isAtMax => value >= maxValue;

  /// Check if the counter is at its minimum value
  bool get isAtMin => value <= minValue;

  /// Check if the value can be incremented
  bool get canIncrement => value < maxValue;

  /// Check if the value can be decremented
  bool get canDecrement => value > minValue;

  @override
  String toString() {
    return 'Counter(id: $id, value: $value, name: $name, max: $maxValue, min: $minValue)';
  }
}