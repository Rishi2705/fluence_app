import '../models/counter.dart';

/// Counter Repository Interface
/// 
/// This abstract class defines the contract for counter data operations.
/// Implementing classes should provide concrete implementations for data persistence.
abstract class CounterRepository {
  /// Get a counter by its ID
  Future<Counter?> getCounter(String id);

  /// Get all counters
  Future<List<Counter>> getAllCounters();

  /// Save a counter
  Future<void> saveCounter(Counter counter);

  /// Update a counter
  Future<void> updateCounter(Counter counter);

  /// Delete a counter by its ID
  Future<void> deleteCounter(String id);

  /// Check if a counter exists
  Future<bool> counterExists(String id);

  /// Get the default counter
  Future<Counter> getDefaultCounter();
}

/// Local Counter Repository Implementation
/// 
/// This implementation uses in-memory storage for demo purposes.
/// In a real app, you might use SQLite, Hive, or other storage solutions.
class LocalCounterRepository implements CounterRepository {
  LocalCounterRepository._();
  
  static final LocalCounterRepository _instance = LocalCounterRepository._();
  static LocalCounterRepository get instance => _instance;

  // In-memory storage for demo purposes
  final Map<String, Counter> _counters = {};
  
  @override
  Future<Counter?> getCounter(String id) async {
    // Simulate network delay
    await Future.delayed(const Duration(milliseconds: 100));
    return _counters[id];
  }

  @override
  Future<List<Counter>> getAllCounters() async {
    // Simulate network delay
    await Future.delayed(const Duration(milliseconds: 100));
    return _counters.values.toList();
  }

  @override
  Future<void> saveCounter(Counter counter) async {
    // Simulate network delay
    await Future.delayed(const Duration(milliseconds: 100));
    _counters[counter.id] = counter.copyWith(
      createdAt: counter.createdAt ?? DateTime.now(),
      updatedAt: DateTime.now(),
    );
  }

  @override
  Future<void> updateCounter(Counter counter) async {
    // Simulate network delay
    await Future.delayed(const Duration(milliseconds: 100));
    if (_counters.containsKey(counter.id)) {
      _counters[counter.id] = counter.copyWith(
        updatedAt: DateTime.now(),
      );
    }
  }

  @override
  Future<void> deleteCounter(String id) async {
    // Simulate network delay
    await Future.delayed(const Duration(milliseconds: 100));
    _counters.remove(id);
  }

  @override
  Future<bool> counterExists(String id) async {
    // Simulate network delay
    await Future.delayed(const Duration(milliseconds: 50));
    return _counters.containsKey(id);
  }

  @override
  Future<Counter> getDefaultCounter() async {
    const defaultId = 'default_counter';
    
    // Check if default counter exists
    if (_counters.containsKey(defaultId)) {
      return _counters[defaultId]!;
    }
    
    // Create default counter if it doesn't exist
    final defaultCounter = Counter(
      id: defaultId,
      value: 0,
      name: 'Main Counter',
      createdAt: DateTime.now(),
    );
    
    await saveCounter(defaultCounter);
    return defaultCounter;
  }

  /// Clear all counters (useful for testing)
  Future<void> clearAll() async {
    _counters.clear();
  }
}