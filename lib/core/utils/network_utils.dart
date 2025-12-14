import 'dart:async';
import 'dart:io';
import 'package:connectivity_plus/connectivity_plus.dart';

///  
/// 
///        .
/// -   
/// -   
/// -   
/// -  
class NetworkUtils {
  NetworkUtils._();

  static final Connectivity _connectivity = Connectivity();
  static StreamSubscription<List<ConnectivityResult>>? _connectivitySubscription;
  static final StreamController<NetworkStatus> _networkStatusController = 
      StreamController<NetworkStatus>.broadcast();

  ///   
  static Stream<NetworkStatus> get networkStatusStream => _networkStatusController.stream;

  ///   
  static NetworkStatus _currentStatus = NetworkStatus.unknown;
  static NetworkStatus get currentStatus => _currentStatus;

  ///   
  static Future<void> startMonitoring() async {
    //    
    await _updateNetworkStatus();
    
    //    
    _connectivitySubscription = _connectivity.onConnectivityChanged.listen(
      (List<ConnectivityResult> results) async {
        await _updateNetworkStatus();
      },
    );
  }

  ///   
  static Future<void> stopMonitoring() async {
    await _connectivitySubscription?.cancel();
    _connectivitySubscription = null;
  }

  ///   
  static Future<void> _updateNetworkStatus() async {
    final connectivityResults = await _connectivity.checkConnectivity();
    
    NetworkStatus newStatus;
    
    if (connectivityResults.contains(ConnectivityResult.none)) {
      newStatus = NetworkStatus.disconnected;
    } else {
      final hasInternet = await hasInternetConnection();
      if (hasInternet) {
        if (connectivityResults.contains(ConnectivityResult.wifi)) {
          newStatus = NetworkStatus.wifi;
        } else if (connectivityResults.contains(ConnectivityResult.mobile)) {
          newStatus = NetworkStatus.mobile;
        } else if (connectivityResults.contains(ConnectivityResult.ethernet)) {
          newStatus = NetworkStatus.ethernet;
        } else {
          newStatus = NetworkStatus.connected;
        }
      } else {
        newStatus = NetworkStatus.noInternet;
      }
    }
    
    if (_currentStatus != newStatus) {
      _currentStatus = newStatus;
      _networkStatusController.add(newStatus);
    }
  }

  ///   
  static Future<bool> isConnected() async {
    final connectivityResults = await _connectivity.checkConnectivity();
    return !connectivityResults.contains(ConnectivityResult.none);
  }

  ///    (    )
  static Future<bool> hasInternetConnection({
    String host = 'google.com',
    int port = 443,
    Duration timeout = const Duration(seconds: 3),
  }) async {
    try {
      final socket = await Socket.connect(host, port, timeout: timeout);
      socket.destroy();
      return true;
    } catch (e) {
      return false;
    }
  }

  /// WiFi   
  static Future<bool> isWifiConnected() async {
    final connectivityResults = await _connectivity.checkConnectivity();
    return connectivityResults.contains(ConnectivityResult.wifi);
  }

  ///     
  static Future<bool> isMobileConnected() async {
    final connectivityResults = await _connectivity.checkConnectivity();
    return connectivityResults.contains(ConnectivityResult.mobile);
  }

  ///    
  static Future<bool> isEthernetConnected() async {
    final connectivityResults = await _connectivity.checkConnectivity();
    return connectivityResults.contains(ConnectivityResult.ethernet);
  }

  ///   
  static Future<List<ConnectivityResult>> getConnectionTypes() async {
    return await _connectivity.checkConnectivity();
  }

  ///    
  static String connectionTypeToString(ConnectivityResult type) {
    switch (type) {
      case ConnectivityResult.wifi:
        return 'WiFi';
      case ConnectivityResult.mobile:
        return ' ';
      case ConnectivityResult.ethernet:
        return '';
      case ConnectivityResult.bluetooth:
        return '';
      case ConnectivityResult.vpn:
        return 'VPN';
      case ConnectivityResult.other:
        return '';
      case ConnectivityResult.none:
        return ' ';
    }
  }

  ///    
  static String networkStatusToString(NetworkStatus status) {
    switch (status) {
      case NetworkStatus.wifi:
        return 'WiFi ';
      case NetworkStatus.mobile:
        return '  ';
      case NetworkStatus.ethernet:
        return ' ';
      case NetworkStatus.connected:
        return '';
      case NetworkStatus.disconnected:
        return ' ';
      case NetworkStatus.noInternet:
        return ' ';
      case NetworkStatus.unknown:
        return '  ';
    }
  }

  ///    
  static Future<Duration?> measureLatency({
    String host = 'google.com',
    int port = 443,
    Duration timeout = const Duration(seconds: 5),
  }) async {
    try {
      final stopwatch = Stopwatch()..start();
      final socket = await Socket.connect(host, port, timeout: timeout);
      stopwatch.stop();
      socket.destroy();
      return stopwatch.elapsed;
    } catch (e) {
      return null;
    }
  }

  ///    ( )
  static Future<double?> measureDownloadSpeed({
    String testUrl = 'https://httpbin.org/bytes/1048576', // 1MB  
    Duration timeout = const Duration(seconds: 10),
  }) async {
    try {
      final stopwatch = Stopwatch()..start();
      
      final client = HttpClient();
      client.connectionTimeout = timeout;
      
      final request = await client.getUrl(Uri.parse(testUrl));
      final response = await request.close();
      
      int totalBytes = 0;
      await for (final chunk in response) {
        totalBytes += chunk.length;
      }
      
      stopwatch.stop();
      client.close();
      
      final seconds = stopwatch.elapsedMilliseconds / 1000.0;
      final bytesPerSecond = totalBytes / seconds;
      final mbps = (bytesPerSecond * 8) / (1024 * 1024); // Mbps 
      
      return mbps;
    } catch (e) {
      return null;
    }
  }

  ///   
  static Future<NetworkQuality> assessNetworkQuality() async {
    final latency = await measureLatency();
    
    if (latency == null) {
      return NetworkQuality.none;
    }
    
    final latencyMs = latency.inMilliseconds;
    
    if (latencyMs < 100) {
      return NetworkQuality.excellent;
    } else if (latencyMs < 300) {
      return NetworkQuality.good;
    } else if (latencyMs < 600) {
      return NetworkQuality.fair;
    } else {
      return NetworkQuality.poor;
    }
  }

  ///    
  static String networkQualityToString(NetworkQuality quality) {
    switch (quality) {
      case NetworkQuality.excellent:
        return '';
      case NetworkQuality.good:
        return '';
      case NetworkQuality.fair:
        return '';
      case NetworkQuality.poor:
        return '';
      case NetworkQuality.none:
        return '';
    }
  }

  ///   (  )
  static Future<bool> waitForConnection({
    Duration timeout = const Duration(minutes: 1),
    Duration checkInterval = const Duration(seconds: 1),
  }) async {
    final endTime = DateTime.now().add(timeout);
    
    while (DateTime.now().isBefore(endTime)) {
      if (await hasInternetConnection()) {
        return true;
      }
      await Future.delayed(checkInterval);
    }
    
    return false;
  }

  ///  
  static Future<T?> retryOnFailure<T>(
    Future<T> Function() operation, {
    int maxRetries = 3,
    Duration delay = const Duration(seconds: 1),
    bool Function(dynamic error)? retryIf,
    Duration Function(int attempt)? backoffStrategy,
  }) async {
    int attempt = 0;
    
    while (attempt < maxRetries) {
      try {
        return await operation();
      } catch (error) {
        attempt++;
        
        //   
        if (retryIf != null && !retryIf(error)) {
          rethrow;
        }
        
        //    
        if (attempt >= maxRetries) {
          rethrow;
        }
        
        //   
        Duration waitTime = delay;
        if (backoffStrategy != null) {
          waitTime = backoffStrategy(attempt);
        }
        
        await Future.delayed(waitTime);
      }
    }
    
    return null;
  }

  ///   
  static Duration exponentialBackoff(int attempt, {
    Duration baseDelay = const Duration(seconds: 1),
    double multiplier = 2.0,
    Duration maxDelay = const Duration(minutes: 1),
  }) {
    final delay = Duration(
      milliseconds: (baseDelay.inMilliseconds * 
                    (multiplier * attempt)).round(),
    );
    
    return delay.compareTo(maxDelay) > 0 ? maxDelay : delay;
  }

  ///   
  static Duration linearBackoff(int attempt, {
    Duration baseDelay = const Duration(seconds: 1),
    Duration increment = const Duration(seconds: 1),
    Duration maxDelay = const Duration(minutes: 1),
  }) {
    final delay = Duration(
      milliseconds: baseDelay.inMilliseconds + 
                   (increment.inMilliseconds * attempt),
    );
    
    return delay.compareTo(maxDelay) > 0 ? maxDelay : delay;
  }

  ///    
  static bool isNetworkError(dynamic error) {
    return error is SocketException ||
           error is HttpException ||
           error is TimeoutException ||
           (error is Exception && 
            error.toString().toLowerCase().contains('network')) ||
           (error is Exception && 
            error.toString().toLowerCase().contains('connection'));
  }

  ///    
  static bool isTimeoutError(dynamic error) {
    return error is TimeoutException ||
           (error is SocketException && 
            error.message.toLowerCase().contains('timeout'));
  }

  ///     
  static bool isConnectionRefusedError(dynamic error) {
    return error is SocketException && 
           error.message.toLowerCase().contains('connection refused');
  }

  ///       
  static bool isHostNotFoundError(dynamic error) {
    return error is SocketException && 
           (error.message.toLowerCase().contains('host') ||
            error.message.toLowerCase().contains('resolve'));
  }

  ///     
  static Future<T?> executeOnConnection<T>(
    Future<T> Function() operation, {
    Duration timeout = const Duration(minutes: 1),
    bool waitForConnection = true,
  }) async {
    if (!waitForConnection) {
      if (await hasInternetConnection()) {
        return await operation();
      } else {
        throw const NetworkException('  .');
      }
    }
    
    //  
    final isConnected = await NetworkUtils.waitForConnection(timeout: timeout);
    if (!isConnected) {
      throw const NetworkException('  .');
    }
    
    return await operation();
  }

  ///   
  static Future<NetworkInfo> getNetworkInfo() async {
    final connectionTypes = await getConnectionTypes();
    final isConnected = await NetworkUtils.isConnected();
    final hasInternet = isConnected ? await hasInternetConnection() : false;
    final latency = hasInternet ? await measureLatency() : null;
    final quality = hasInternet ? await assessNetworkQuality() : NetworkQuality.none;
    
    return NetworkInfo(
      connectionTypes: connectionTypes,
      isConnected: isConnected,
      hasInternet: hasInternet,
      latency: latency,
      quality: quality,
      status: _currentStatus,
    );
  }

  ///  
  static void dispose() {
    _connectivitySubscription?.cancel();
    _networkStatusController.close();
  }
}

///   
enum NetworkStatus {
  wifi,
  mobile,
  ethernet,
  connected,
  disconnected,
  noInternet,
  unknown,
}

///   
enum NetworkQuality {
  excellent,
  good,
  fair,
  poor,
  none,
}

///   
class NetworkInfo {
  final List<ConnectivityResult> connectionTypes;
  final bool isConnected;
  final bool hasInternet;
  final Duration? latency;
  final NetworkQuality quality;
  final NetworkStatus status;

  const NetworkInfo({
    required this.connectionTypes,
    required this.isConnected,
    required this.hasInternet,
    this.latency,
    required this.quality,
    required this.status,
  });

  ///    
  List<String> get connectionTypeStrings {
    return connectionTypes.map(NetworkUtils.connectionTypeToString).toList();
  }

  ///   ()
  int? get latencyMs => latency?.inMilliseconds;

  ///   
  String get statusString => NetworkUtils.networkStatusToString(status);

  ///   
  String get qualityString => NetworkUtils.networkQualityToString(quality);

  /// WiFi  
  bool get isWifi => connectionTypes.contains(ConnectivityResult.wifi);

  ///    
  bool get isMobile => connectionTypes.contains(ConnectivityResult.mobile);

  ///   
  bool get isEthernet => connectionTypes.contains(ConnectivityResult.ethernet);

  ///    (WiFi  )
  bool get isWired => isWifi || isEthernet;

  ///    ( )
  bool get isWireless => isMobile;

  @override
  String toString() {
    return 'NetworkInfo('
           'connectionTypes: $connectionTypeStrings, '
           'isConnected: $isConnected, '
           'hasInternet: $hasInternet, '
           'latency: ${latencyMs}ms, '
           'quality: $qualityString, '
           'status: $statusString'
           ')';
  }
}

///   
class NetworkException implements Exception {
  final String message;
  final dynamic originalError;

  const NetworkException(this.message, [this.originalError]);

  @override
  String toString() {
    return 'NetworkException: $message';
  }
}

///   
class NetworkMonitor {
  static final NetworkMonitor _instance = NetworkMonitor._internal();
  factory NetworkMonitor() => _instance;
  NetworkMonitor._internal();

  final List<Function(NetworkStatus)> _listeners = [];
  bool _isMonitoring = false;

  ///  
  void addListener(Function(NetworkStatus) listener) {
    _listeners.add(listener);
    
    if (!_isMonitoring) {
      startMonitoring();
    }
  }

  ///  
  void removeListener(Function(NetworkStatus) listener) {
    _listeners.remove(listener);
    
    if (_listeners.isEmpty && _isMonitoring) {
      stopMonitoring();
    }
  }

  ///  
  void startMonitoring() {
    if (_isMonitoring) return;
    
    _isMonitoring = true;
    NetworkUtils.startMonitoring();
    
    NetworkUtils.networkStatusStream.listen((status) {
      for (final listener in _listeners) {
        listener(status);
      }
    });
  }

  ///  
  void stopMonitoring() {
    if (!_isMonitoring) return;
    
    _isMonitoring = false;
    NetworkUtils.stopMonitoring();
  }

  ///   
  void clearListeners() {
    _listeners.clear();
    if (_isMonitoring) {
      stopMonitoring();
    }
  }
}