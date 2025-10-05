import 'package:equatable/equatable.dart';

/// Counter Events
/// 
/// This file contains all the events that can be dispatched to the CounterBloc.
abstract class CounterEvent extends Equatable {
  const CounterEvent();

  @override
  List<Object> get props => [];
}

/// Event to increment the counter
class CounterIncrement extends CounterEvent {
  const CounterIncrement();
}

/// Event to decrement the counter
class CounterDecrement extends CounterEvent {
  const CounterDecrement();
}

/// Event to reset the counter
class CounterReset extends CounterEvent {
  const CounterReset();
}

/// Event to set counter to a specific value
class CounterSetValue extends CounterEvent {
  const CounterSetValue(this.value);

  final int value;

  @override
  List<Object> get props => [value];
}