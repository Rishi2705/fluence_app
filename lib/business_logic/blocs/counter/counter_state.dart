import 'package:equatable/equatable.dart';

/// Counter State
/// 
/// This file contains all the possible states of the CounterBloc.
abstract class CounterState extends Equatable {
  const CounterState();

  @override
  List<Object> get props => [];
}

/// Initial state of the counter
class CounterInitial extends CounterState {
  const CounterInitial();
}

/// State representing the current counter value
class CounterValue extends CounterState {
  const CounterValue({
    required this.value,
    this.isLoading = false,
    this.error,
  });

  final int value;
  final bool isLoading;
  final String? error;

  @override
  List<Object> get props => [value, isLoading];

  /// Copy this state with new values
  CounterValue copyWith({
    int? value,
    bool? isLoading,
    String? error,
  }) {
    return CounterValue(
      value: value ?? this.value,
      isLoading: isLoading ?? this.isLoading,
      error: error ?? this.error,
    );
  }
}