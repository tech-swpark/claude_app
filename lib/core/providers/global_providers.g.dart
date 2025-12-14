// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'global_providers.dart';

// **************************************************************************
// RiverpodGenerator
// **************************************************************************

String _$databaseServiceHash() => r'6af7f83b3f3b4dffb687838331497d30c6ad7965';

///  Database Service Provider
///
///    Isar   .
///     .
///
/// **:**
/// - keepAlive: true     
/// - lazy initialization    
/// -      
///
/// Copied from [databaseService].
@ProviderFor(databaseService)
final databaseServiceProvider = FutureProvider<DatabaseService>.internal(
  databaseService,
  name: r'databaseServiceProvider',
  debugGetCreateSourceHash: const bool.fromEnvironment('dart.vm.product')
      ? null
      : _$databaseServiceHash,
  dependencies: null,
  allTransitiveDependencies: null,
);

typedef DatabaseServiceRef = FutureProviderRef<DatabaseService>;
String _$appRefreshHash() => r'476c0dfa8e7b92e739ca0a0e61fdece97968f922';

///  App Refresh Provider
///
///       .
///         .
///
/// ** :**
/// -       
/// -    UI  
/// -      
///
/// Copied from [AppRefresh].
@ProviderFor(AppRefresh)
final appRefreshProvider =
    AutoDisposeNotifierProvider<AppRefresh, bool>.internal(
  AppRefresh.new,
  name: r'appRefreshProvider',
  debugGetCreateSourceHash:
      const bool.fromEnvironment('dart.vm.product') ? null : _$appRefreshHash,
  dependencies: null,
  allTransitiveDependencies: null,
);

typedef _$AppRefresh = AutoDisposeNotifier<bool>;
String _$networkConnectivityHash() =>
    r'9a4a804a696b28c9387aa4702663748fec130c7d';

///  Network Connectivity Provider
///
///     .
///       .
///
/// **:**
/// -    
/// -      
/// -   
///
/// Copied from [NetworkConnectivity].
@ProviderFor(NetworkConnectivity)
final networkConnectivityProvider =
    AutoDisposeNotifierProvider<NetworkConnectivity, ConnectionStatus>.internal(
  NetworkConnectivity.new,
  name: r'networkConnectivityProvider',
  debugGetCreateSourceHash: const bool.fromEnvironment('dart.vm.product')
      ? null
      : _$networkConnectivityHash,
  dependencies: null,
  allTransitiveDependencies: null,
);

typedef _$NetworkConnectivity = AutoDisposeNotifier<ConnectionStatus>;
String _$appSettingsHash() => r'79d4686d3e00636ab385c180909b123d3afec9f9';

///  App Settings Provider
///
///      .
///   , ,   .
///
/// ** :**
/// -   (//)
/// -  
/// -  
/// -   
///
/// Copied from [AppSettings].
@ProviderFor(AppSettings)
final appSettingsProvider =
    AutoDisposeNotifierProvider<AppSettings, AppSettingsState>.internal(
  AppSettings.new,
  name: r'appSettingsProvider',
  debugGetCreateSourceHash:
      const bool.fromEnvironment('dart.vm.product') ? null : _$appSettingsHash,
  dependencies: null,
  allTransitiveDependencies: null,
);

typedef _$AppSettings = AutoDisposeNotifier<AppSettingsState>;
// ignore_for_file: type=lint
// ignore_for_file: subtype_of_sealed_class, invalid_use_of_internal_member, invalid_use_of_visible_for_testing_member
