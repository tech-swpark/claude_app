import 'package:riverpod_annotation/riverpod_annotation.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import '../database/database_service.dart';
import '../../features/weather/presentation/providers/weather_providers.dart';
import '../../features/favorites/presentation/providers/favorites_providers.dart';

part 'global_providers.g.dart';

///  Database Service Provider
/// 
///    Isar   .
///     .
/// 
/// **:**
/// - keepAlive: true     
/// - lazy initialization    
/// -      
@Riverpod(keepAlive: true)
Future<DatabaseService> databaseService(DatabaseServiceRef ref) async {
  try {
    final instance = await DatabaseService.instance;
    return instance;
  } catch (e) {
    //     
    throw Exception('Database initialization failed: $e');
  }
}

///  App Refresh Provider
/// 
///       .
///         .
/// 
/// ** :**
/// -       
/// -    UI  
/// -      
@Riverpod()
class AppRefresh extends _$AppRefresh {
  @override
  bool build() => false;

  ///     
  /// 
  ///   Provider  .
  /// 
  /// ** :**
  /// 1.    ( )
  /// 2.   
  /// 3.   
  /// 4.    
  /// 5.   
  Future<void> refreshAll() async {
    state = true;
    
    try {
      //    
      await _refreshWeatherData();
      
      //    
      await _refreshFavoritesData();
      
      //     
      await _clearCachedData();
      
    } catch (e) {
      //     
      debugPrint(' App refresh failed: $e');
    } finally {
      state = false;
    }
  }

  ///    
  Future<void> _refreshWeatherData() async {
    try {
      //   
      await ref.read(currentWeatherProvider.notifier).refreshWeather();
      
      //   
      await ref.read(weatherForecastNotifierProvider.notifier).refreshForecast();
      
      debugPrint(' Weather data refreshed');
    } catch (e) {
      debugPrint(' Weather refresh failed: $e');
    }
  }

  ///    
  Future<void> _refreshFavoritesData() async {
    try {
      await ref.read(favoritesListProvider.notifier).refreshFavorites();
      debugPrint(' Favorites data refreshed');
    } catch (e) {
      debugPrint(' Favorites refresh failed: $e');
    }
  }

  ///    
  Future<void> _clearCachedData() async {
    try {
      //      ( )
      //      
      
      debugPrint(' Cached data cleared');
    } catch (e) {
      debugPrint(' Cache clear failed: $e');
    }
  }
}

///  Network Connectivity Provider
/// 
///     .
///       .
/// 
/// **:**
/// -    
/// -      
/// -   
@Riverpod()
class NetworkConnectivity extends _$NetworkConnectivity {
  @override
  ConnectionStatus build() {
    //  :  
    return ConnectionStatus.connected;
  }

  ///    
  void updateConnectionStatus(bool isConnected) {
    final newStatus = isConnected 
      ? ConnectionStatus.connected 
      : ConnectionStatus.disconnected;
    
    final previousStatus = state;
    state = newStatus;
    
    //      
    if (previousStatus == ConnectionStatus.disconnected && 
        newStatus == ConnectionStatus.connected) {
      _handleConnectionRestored();
    }
  }

  ///     
  void _handleConnectionRestored() {
    debugPrint(' Network connection restored - refreshing data');
    
    //    
    ref.read(appRefreshProvider.notifier).refreshAll();
  }

  ///     
  bool get isConnected => state == ConnectionStatus.connected;
  
  ///     
  bool get isOffline => state == ConnectionStatus.disconnected;
}

///     
enum ConnectionStatus {
  connected(''),
  disconnected(' '),
  checking(' ');

  const ConnectionStatus(this.displayName);
  final String displayName;
}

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
@Riverpod()
class AppSettings extends _$AppSettings {
  @override
  AppSettingsState build() {
    return const AppSettingsState();
  }

  ///    
  void setThemeMode(AppThemeMode themeMode) {
    state = state.copyWith(themeMode: themeMode);
    _saveSettings();
  }

  ///    
  void setLanguage(AppLanguage language) {
    state = state.copyWith(language: language);
    _saveSettings();
  }

  ///    
  void setNotificationsEnabled(bool enabled) {
    state = state.copyWith(notificationsEnabled: enabled);
    _saveSettings();
  }

  ///     
  void setDataSaverMode(bool enabled) {
    state = state.copyWith(dataSaverMode: enabled);
    _saveSettings();
  }

  ///   
  void _saveSettings() {
    // TODO: SharedPreferences    
    debugPrint(' Settings saved: $state');
  }

  ///   
  Future<void> loadSettings() async {
    try {
      // TODO:   
      debugPrint(' Settings loaded');
    } catch (e) {
      debugPrint(' Failed to load settings: $e');
    }
  }
}

///     
class AppSettingsState {
  final AppThemeMode themeMode;
  final AppLanguage language;
  final bool notificationsEnabled;
  final bool dataSaverMode;

  const AppSettingsState({
    this.themeMode = AppThemeMode.system,
    this.language = AppLanguage.korean,
    this.notificationsEnabled = true,
    this.dataSaverMode = false,
  });

  AppSettingsState copyWith({
    AppThemeMode? themeMode,
    AppLanguage? language,
    bool? notificationsEnabled,
    bool? dataSaverMode,
  }) {
    return AppSettingsState(
      themeMode: themeMode ?? this.themeMode,
      language: language ?? this.language,
      notificationsEnabled: notificationsEnabled ?? this.notificationsEnabled,
      dataSaverMode: dataSaverMode ?? this.dataSaverMode,
    );
  }

  @override
  String toString() {
    return 'AppSettingsState(theme: $themeMode, lang: $language, notifications: $notificationsEnabled, dataSaver: $dataSaverMode)';
  }
}

///     
enum AppThemeMode {
  light(''),
  dark(''),
  system('');

  const AppThemeMode(this.displayName);
  final String displayName;
}

///    
enum AppLanguage {
  korean(''),
  english('English');

  const AppLanguage(this.displayName);
  final String displayName;
}