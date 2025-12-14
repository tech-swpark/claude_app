// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'memory_optimization_providers.dart';

// **************************************************************************
// RiverpodGenerator
// **************************************************************************

String _$memoryManagerHash() => r'467ef79ba636641c077f21517284f47cefbb07d5';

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
///
/// Copied from [MemoryManager].
@ProviderFor(MemoryManager)
final memoryManagerProvider =
    AutoDisposeNotifierProvider<MemoryManager, MemoryStats>.internal(
  MemoryManager.new,
  name: r'memoryManagerProvider',
  debugGetCreateSourceHash: const bool.fromEnvironment('dart.vm.product')
      ? null
      : _$memoryManagerHash,
  dependencies: null,
  allTransitiveDependencies: null,
);

typedef _$MemoryManager = AutoDisposeNotifier<MemoryStats>;
String _$performanceMonitorHash() =>
    r'1e3a77409ffd559fb39b5a5897d8bbcb551aabfe';

///  App Performance Monitor Provider
///
///      Provider.
///
/// ** :**
/// -   
/// - Provider  
/// -    
/// -   
///
/// Copied from [PerformanceMonitor].
@ProviderFor(PerformanceMonitor)
final performanceMonitorProvider =
    AutoDisposeNotifierProvider<PerformanceMonitor, PerformanceStats>.internal(
  PerformanceMonitor.new,
  name: r'performanceMonitorProvider',
  debugGetCreateSourceHash: const bool.fromEnvironment('dart.vm.product')
      ? null
      : _$performanceMonitorHash,
  dependencies: null,
  allTransitiveDependencies: null,
);

typedef _$PerformanceMonitor = AutoDisposeNotifier<PerformanceStats>;
// ignore_for_file: type=lint
// ignore_for_file: subtype_of_sealed_class, invalid_use_of_internal_member, invalid_use_of_visible_for_testing_member
