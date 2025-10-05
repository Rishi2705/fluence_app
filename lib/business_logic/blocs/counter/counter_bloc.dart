import 'package:flutter_bloc/flutter_bloc.dart';
import 'counter_event.dart';
import 'counter_state.dart';

/// Counter BLoC
/// 
/// This BLoC manages the counter state and handles counter-related events.
/// It demonstrates the basic BLoC pattern for state management.
class CounterBloc extends Bloc<CounterEvent, CounterState> {
  CounterBloc() : super(const CounterInitial()) {
    // Register event handlers
    on<CounterIncrement>(_onIncrement);
    on<CounterDecrement>(_onDecrement);
    on<CounterReset>(_onReset);
    on<CounterSetValue>(_onSetValue);
    
    // Initialize with default value
    add(const CounterSetValue(0));
  }

  /// Handle increment event
  void _onIncrement(CounterIncrement event, Emitter<CounterState> emit) {
    final currentState = state;
    if (currentState is CounterValue) {
      emit(currentState.copyWith(value: currentState.value + 1));
    } else {
      emit(const CounterValue(value: 1));
    }
  }

  /// Handle decrement event
  void _onDecrement(CounterDecrement event, Emitter<CounterState> emit) {
    final currentState = state;
    if (currentState is CounterValue) {
      final newValue = currentState.value > 0 ? currentState.value - 1 : 0;
      emit(currentState.copyWith(value: newValue));
    } else {
      emit(const CounterValue(value: 0));
    }
  }

  /// Handle reset event
  void _onReset(CounterReset event, Emitter<CounterState> emit) {
    emit(const CounterValue(value: 0));
  }

  /// Handle set value event
  void _onSetValue(CounterSetValue event, Emitter<CounterState> emit) {
    if (event.value >= 0) {
      emit(CounterValue(value: event.value));
    } else {
      emit(const CounterValue(value: 0, error: 'Counter cannot be negative'));
    }
  }

  /// Get current counter value
  int get currentValue {
    final currentState = state;
    if (currentState is CounterValue) {
      return currentState.value;
    }
    return 0;
  }

  /// Check if counter is at maximum (example business logic)
  bool get isAtMaximum => currentValue >= 100;

  /// Check if counter is at minimum
  bool get isAtMinimum => currentValue <= 0;
}