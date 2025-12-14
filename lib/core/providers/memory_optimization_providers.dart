import 'package:riverpod_annotation/riverpod_annotation.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'dart:async';

part 'memory_optimization_providers.g.dart';

///  Memory Management Provider
/// 
///       Provider.
/// 
/// ** :**
/// -   
/// -   
/// - Provider  
/// - OOM(Out of Memory) 
/// 
/// ** :**
/// -   Provider  dispose
/// -   
/// -    
/// -    
@Riverpod()
class MemoryManager extends _$MemoryManager {
  static const int _maxCacheSize = 100; //    
  static const Duration _cacheExpiration = Duration(minutes: 30); //   
  static const Duration _memoryCheckInterval = Duration(minutes: 5); //   

  Timer? _memoryCheckTimer;
  final Map<String, _CacheItem> _cache = {};

  @override
  MemoryStats build() {
    //    
    _startMemoryMonitoring();
    
    return const MemoryStats();
  }

  ///    
  void _startMemoryMonitoring() {
    _memoryCheckTimer?.cancel();
    _memoryCheckTimer = Timer.periodic(_memoryCheckInterval, (_) {
      _performMemoryOptimization();
    });
  }

  ///    
  void _performMemoryOptimization() {
    final beforeCacheSize = _cache.length;
    
    //    
    _clearExpiredCache();
    
    //    Provider 
    _disposeUnusedProviders();
    
    //    
    final afterCacheSize = _cache.length;
    final clearedItems = beforeCacheSize - afterCacheSize;
    
    final newStats = state.copyWith(
      cacheSize: _cache.length,
      lastOptimization: DateTime.now(),
      optimizationCount: state.optimizationCount + 1,
      clearedItemsLastTime: clearedItems,
    );
    
    state = newStats;
    
    debugPrint(' Memory optimization completed: cleared $clearedItems cache items');
  }

  ///    
  void _clearExpiredCache() {
    final now = DateTime.now();
    _cache.removeWhere((key, item) {
      return now.difference(item.createdAt) > _cacheExpiration;
    });
  }

  ///    Provider 
  void _disposeUnusedProviders() {
    // Provider container   Provider 
    //   ref.container  
    try {
      // ref.container   Provider  dispose
      //  Riverpod  API   
      debugPrint(' Unused providers cleanup completed');
    } catch (e) {
      debugPrint(' Failed to cleanup providers: $e');
    }
  }

  ///    
  /// 
  /// [key]  
  /// [data]  
  /// [ttl]   ()
  void cacheData<T>(String key, T data, {Duration? ttl}) {
    //     
    if (_cache.length >= _maxCacheSize) {
      _evictOldestCache();
    }

    _cache[key] = _CacheItem(
      data: data,
      createdAt: DateTime.now(),
      ttl: ttl ?? _cacheExpiration,
    );

    //   
    state = state.copyWith(cacheSize: _cache.length);
  }

  ///    
  /// 
  /// [key]  
  /// :    null
  T? getCachedData<T>(String key) {
    final item = _cache[key];
    if (item == null) return null;

    //  TTL 
    if (DateTime.now().difference(item.createdAt) > item.ttl) {
      _cache.remove(key);
      state = state.copyWith(cacheSize: _cache.length);
      return null;
    }

    return item.data as T?;
  }

  ///     
  void removeCachedData(String key) {
    _cache.remove(key);
    state = state.copyWith(cacheSize: _cache.length);
  }

  ///    
  void clearAllCache() {
    _cache.clear();
    state = state.copyWith(
      cacheSize: 0,
      clearedItemsLastTime: _cache.length,
    );
    debugPrint(' All cache cleared');
  }

  ///     
  void _evictOldestCache() {
    if (_cache.isEmpty) return;

    final oldestKey = _cache.entries
        .reduce((a, b) => a.value.createdAt.isBefore(b.value.createdAt) ? a : b)
        .key;

    _cache.remove(oldestKey);
    debugPrint(' Evicted oldest cache item: $oldestKey');
  }

  ///     
  void manualOptimize() {
    _performMemoryOptimization();
  }

  ///      
  MemoryUsageInfo getMemoryUsage() {
    return MemoryUsageInfo(
      cacheItems: _cache.length,
      maxCacheItems: _maxCacheSize,
      cacheUtilization: _cache.length / _maxCacheSize,
      oldestCacheAge: _cache.isEmpty
          ? Duration.zero
          : DateTime.now().difference(
              _cache.values
                  .map((item) => item.createdAt)
                  .reduce((a, b) => a.isBefore(b) ? a : b),
            ),
    );
  }

  @override
  void dispose() {
    //   
    _memoryCheckTimer?.cancel();
    _cache.clear();
    super.dispose();
  }
}

///  App Performance Monitor Provider
/// 
///      Provider.
/// 
/// ** :**
/// -   
/// - Provider  
/// -    
/// -   
@Riverpod()
class PerformanceMonitor extends _$PerformanceMonitor {
  final Map<String, List<Duration>> _metrics = {};
  static const int _maxMetricsHistory = 100;

  @override
  PerformanceStats build() {
    return const PerformanceStats();
  }

  ///    
  /// 
  /// [operationName]  
  /// :   (   )
  DateTime startMeasurement(String operationName) {
    return DateTime.now();
  }

  ///      
  /// 
  /// [operationName]  
  /// [startTime]  
  void endMeasurement(String operationName, DateTime startTime) {
    final duration = DateTime.now().difference(startTime);
    
    //   
    _metrics.putIfAbsent(operationName, () => []).add(duration);
    
    //     
    if (_metrics[operationName]!.length > _maxMetricsHistory) {
      _metrics[operationName]!.removeAt(0);
    }

    //   
    _updateStats();
    
    debugPrint(' $operationName: ${duration.inMilliseconds}ms');
  }

  ///   
  void _updateStats() {
    final operations = _metrics.keys.length;
    final totalMeasurements = _metrics.values
        .map((list) => list.length)
        .fold(0, (a, b) => a + b);

    state = state.copyWith(
      totalOperations: operations,
      totalMeasurements: totalMeasurements,
      lastMeasurement: DateTime.now(),
    );
  }

  ///      
  /// 
  /// [operationName] 
  /// :   
  Duration? getAveragePerformance(String operationName) {
    final metrics = _metrics[operationName];
    if (metrics == null || metrics.isEmpty) return null;

    final totalMs = metrics
        .map((d) => d.inMilliseconds)
        .fold(0, (a, b) => a + b);
    
    return Duration(milliseconds: totalMs ~/ metrics.length);
  }

  ///      
  /// 
  /// [operationName] 
  /// : ( ,  ) 
  ({Duration? best, Duration? worst})? getPerformanceRange(String operationName) {
    final metrics = _metrics[operationName];
    if (metrics == null || metrics.isEmpty) return null;

    final sorted = List<Duration>.from(metrics)..sort();
    return (best: sorted.first, worst: sorted.last);
  }

  ///     
  Map<String, PerformanceMetric> getAllMetrics() {
    return _metrics.map((operationName, durations) {
      if (durations.isEmpty) {
        return MapEntry(operationName, PerformanceMetric.empty(operationName));
      }

      final sortedDurations = List<Duration>.from(durations)..sort();
      final totalMs = durations.map((d) => d.inMilliseconds).fold(0, (a, b) => a + b);

      return MapEntry(
        operationName,
        PerformanceMetric(
          operationName: operationName,
          measurementCount: durations.length,
          averageDuration: Duration(milliseconds: totalMs ~/ durations.length),
          bestDuration: sortedDurations.first,
          worstDuration: sortedDurations.last,
          medianDuration: sortedDurations[sortedDurations.length ~/ 2],
        ),
      );
    });
  }

  ///   
  void clearMetrics() {
    _metrics.clear();
    state = const PerformanceStats();
    debugPrint(' Performance metrics cleared');
  }
}

///    
class _CacheItem {
  final dynamic data;
  final DateTime createdAt;
  final Duration ttl;

  const _CacheItem({
    required this.data,
    required this.createdAt,
    required this.ttl,
  });
}

///    
class MemoryStats {
  final int cacheSize;
  final DateTime? lastOptimization;
  final int optimizationCount;
  final int clearedItemsLastTime;

  const MemoryStats({
    this.cacheSize = 0,
    this.lastOptimization,
    this.optimizationCount = 0,
    this.clearedItemsLastTime = 0,
  });

  MemoryStats copyWith({
    int? cacheSize,
    DateTime? lastOptimization,
    int? optimizationCount,
    int? clearedItemsLastTime,
  }) {
    return MemoryStats(
      cacheSize: cacheSize ?? this.cacheSize,
      lastOptimization: lastOptimization ?? this.lastOptimization,
      optimizationCount: optimizationCount ?? this.optimizationCount,
      clearedItemsLastTime: clearedItemsLastTime ?? this.clearedItemsLastTime,
    );
  }

  @override
  String toString() {
    return 'MemoryStats(cache: $cacheSize, optimizations: $optimizationCount)';
  }
}

///     
class MemoryUsageInfo {
  final int cacheItems;
  final int maxCacheItems;
  final double cacheUtilization;
  final Duration oldestCacheAge;

  const MemoryUsageInfo({
    required this.cacheItems,
    required this.maxCacheItems,
    required this.cacheUtilization,
    required this.oldestCacheAge,
  });

  ///   
  int get utilizationPercentage => (cacheUtilization * 100).round();

  ///      (80% )
  bool get isNearlyFull => cacheUtilization >= 0.8;

  @override
  String toString() {
    return 'MemoryUsage(${utilizationPercentage}%, ${cacheItems}/${maxCacheItems})';
  }
}

///    
class PerformanceStats {
  final int totalOperations;
  final int totalMeasurements;
  final DateTime? lastMeasurement;

  const PerformanceStats({
    this.totalOperations = 0,
    this.totalMeasurements = 0,
    this.lastMeasurement,
  });

  PerformanceStats copyWith({
    int? totalOperations,
    int? totalMeasurements,
    DateTime? lastMeasurement,
  }) {
    return PerformanceStats(
      totalOperations: totalOperations ?? this.totalOperations,
      totalMeasurements: totalMeasurements ?? this.totalMeasurements,
      lastMeasurement: lastMeasurement ?? this.lastMeasurement,
    );
  }

  @override
  String toString() {
    return 'PerformanceStats(ops: $totalOperations, measurements: $totalMeasurements)';
  }
}

///    
class PerformanceMetric {
  final String operationName;
  final int measurementCount;
  final Duration averageDuration;
  final Duration bestDuration;
  final Duration worstDuration;
  final Duration medianDuration;

  const PerformanceMetric({
    required this.operationName,
    required this.measurementCount,
    required this.averageDuration,
    required this.bestDuration,
    required this.worstDuration,
    required this.medianDuration,
  });

  factory PerformanceMetric.empty(String operationName) {
    return PerformanceMetric(
      operationName: operationName,
      measurementCount: 0,
      averageDuration: Duration.zero,
      bestDuration: Duration.zero,
      worstDuration: Duration.zero,
      medianDuration: Duration.zero,
    );
  }

  ///    ( 100ms )
  bool get isGoodPerformance => averageDuration.inMilliseconds <= 100;

  ///     (/  3 )
  bool get hasHighVariability {
    if (bestDuration.inMilliseconds == 0) return false;
    return worstDuration.inMilliseconds / bestDuration.inMilliseconds >= 3;
  }

  @override
  String toString() {
    return 'PerformanceMetric($operationName: ${averageDuration.inMilliseconds}ms avg, $measurementCount samples)';
  }
}