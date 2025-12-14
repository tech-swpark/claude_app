// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'weather_providers.dart';

// **************************************************************************
// RiverpodGenerator
// **************************************************************************

String _$weatherRepositoryHash() => r'92238fa74e122137c98ba790c1c32a7be0937ea6';

///  Weather Repository Provider
///
///        .
///       .
///
/// Copied from [weatherRepository].
@ProviderFor(weatherRepository)
final weatherRepositoryProvider = Provider<WeatherRepository>.internal(
  weatherRepository,
  name: r'weatherRepositoryProvider',
  debugGetCreateSourceHash: const bool.fromEnvironment('dart.vm.product')
      ? null
      : _$weatherRepositoryHash,
  dependencies: null,
  allTransitiveDependencies: null,
);

typedef WeatherRepositoryRef = ProviderRef<WeatherRepository>;
String _$currentWeatherHash() => r'c2211a166b3069da8e4f9209d969aef32515bd35';

///  Current Weather State Provider
///
///     .
/// AsyncValue  , ,    .
///
/// Copied from [CurrentWeather].
@ProviderFor(CurrentWeather)
final currentWeatherProvider =
    AutoDisposeAsyncNotifierProvider<CurrentWeather, Weather?>.internal(
  CurrentWeather.new,
  name: r'currentWeatherProvider',
  debugGetCreateSourceHash: const bool.fromEnvironment('dart.vm.product')
      ? null
      : _$currentWeatherHash,
  dependencies: null,
  allTransitiveDependencies: null,
);

typedef _$CurrentWeather = AutoDisposeAsyncNotifier<Weather?>;
String _$weatherForecastNotifierHash() =>
    r'21898e06a378a34532dc346deff9f24b7431c14d';

///  Weather Forecast State Provider
///
///     .
///        .
///
/// Copied from [WeatherForecastNotifier].
@ProviderFor(WeatherForecastNotifier)
final weatherForecastNotifierProvider = AutoDisposeAsyncNotifierProvider<
    WeatherForecastNotifier, List<WeatherForecast>>.internal(
  WeatherForecastNotifier.new,
  name: r'weatherForecastNotifierProvider',
  debugGetCreateSourceHash: const bool.fromEnvironment('dart.vm.product')
      ? null
      : _$weatherForecastNotifierHash,
  dependencies: null,
  allTransitiveDependencies: null,
);

typedef _$WeatherForecastNotifier
    = AutoDisposeAsyncNotifier<List<WeatherForecast>>;
String _$weatherSearchHistoryHash() =>
    r'004aef7f767f629d4b18f4eadbeaeaad4c61b065';

///  Weather Search History Provider
///
///     .
///          .
///
/// Copied from [WeatherSearchHistory].
@ProviderFor(WeatherSearchHistory)
final weatherSearchHistoryProvider =
    AutoDisposeNotifierProvider<WeatherSearchHistory, List<String>>.internal(
  WeatherSearchHistory.new,
  name: r'weatherSearchHistoryProvider',
  debugGetCreateSourceHash: const bool.fromEnvironment('dart.vm.product')
      ? null
      : _$weatherSearchHistoryHash,
  dependencies: null,
  allTransitiveDependencies: null,
);

typedef _$WeatherSearchHistory = AutoDisposeNotifier<List<String>>;
String _$weatherUnitPreferencesHash() =>
    r'e41b9719e2ddbdf7075be75e2c7b8649dac77264';

///  Weather Unit Preferences Provider
///
///     .
/// (: /, : m/s, km/h, mph )
///
/// Copied from [WeatherUnitPreferences].
@ProviderFor(WeatherUnitPreferences)
final weatherUnitPreferencesProvider =
    AutoDisposeNotifierProvider<WeatherUnitPreferences, WeatherUnits>.internal(
  WeatherUnitPreferences.new,
  name: r'weatherUnitPreferencesProvider',
  debugGetCreateSourceHash: const bool.fromEnvironment('dart.vm.product')
      ? null
      : _$weatherUnitPreferencesHash,
  dependencies: null,
  allTransitiveDependencies: null,
);

typedef _$WeatherUnitPreferences = AutoDisposeNotifier<WeatherUnits>;
// ignore_for_file: type=lint
// ignore_for_file: subtype_of_sealed_class, invalid_use_of_internal_member, invalid_use_of_visible_for_testing_member
