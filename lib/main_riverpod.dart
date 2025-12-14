import 'package:flutter/foundation.dart';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'core/constants/app_strings.dart';
import 'core/theme/app_theme.dart';
import 'core/router/app_router_riverpod.dart';
import 'core/database/database_service.dart';

/// Riverpod   
/// 
/// ** :**
/// - Bloc   Riverpod  
/// - ProviderScope    
/// -  DI  
/// -     
/// 
/// ** :**
/// - ProviderScope    
/// -  Provider  
/// -  dispose    
void main() async {
  // Flutter  
  WidgetsFlutterBinding.ensureInitialized();
  
  try {
    //  
    // Isar       
    await DatabaseService.instance;
    debugPrint(' Database initialized successfully');
  } catch (e) {
    //       
    debugPrint(' Database initialization failed: $e');
  }
  
  // Riverpod   
  runApp(
    // ProviderScope:  Provider  
    //     ,   .
    ProviderScope(
      //   Provider   
      observers: [
        if (kDebugMode) ProviderLogger(),
      ],
      child: const WeatherAppRiverpod(),
    ),
  );
}

/// Riverpod   
/// 
/// ** :**
/// - ConsumerWidget  Provider 
/// -     UI 
/// -    
class WeatherAppRiverpod extends ConsumerWidget {
  const WeatherAppRiverpod({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    return MaterialApp.router(
      //   
      title: AppStrings.appName,
      
      //  
      theme: AppTheme.lightTheme,
      darkTheme: AppTheme.darkTheme,
      themeMode: ThemeMode.system,
      
      //   
      debugShowCheckedModeBanner: false,
      
      //  
      routerConfig: AppRouterRiverpod.router,
      
      //   
      builder: (context, child) {
        return _AppLifecycleManager(child: child);
      },
    );
  }
}

///   
/// 
///  /  
///      .
class _AppLifecycleManager extends StatefulWidget {
  final Widget? child;
  
  const _AppLifecycleManager({this.child});

  @override
  State<_AppLifecycleManager> createState() => _AppLifecycleManagerState();
}

class _AppLifecycleManagerState extends State<_AppLifecycleManager>
    with WidgetsBindingObserver {
  
  @override
  void initState() {
    super.initState();
    //    
    WidgetsBinding.instance.addObserver(this);
  }

  @override
  void dispose() {
    //    
    WidgetsBinding.instance.removeObserver(this);
    super.dispose();
  }

  @override
  void didChangeAppLifecycleState(AppLifecycleState state) {
    super.didChangeAppLifecycleState(state);
    
    switch (state) {
      case AppLifecycleState.paused:
        //   
        _handleAppPaused();
        break;
      case AppLifecycleState.resumed:
        //   
        _handleAppResumed();
        break;
      case AppLifecycleState.detached:
        //   
        _handleAppDetached();
        break;
      default:
        break;
    }
  }

  ///   
  void _handleAppPaused() {
    debugPrint(' App paused - performing cleanup');
    
    // TODO:     
    // :   ,   
  }

  ///   
  void _handleAppResumed() {
    debugPrint(' App resumed - refreshing data');
    
    // TODO:     
    // :   ,    
  }

  ///   
  void _handleAppDetached() {
    debugPrint(' App detached - final cleanup');
    
    // TODO:     
    // :   ,    
  }

  @override
  Widget build(BuildContext context) {
    return widget.child ?? const SizedBox.shrink();
  }
}

///   Provider 
/// 
/// Provider        .
///   .
class ProviderLogger extends ProviderObserver {
  @override
  void didAddProvider(
    ProviderBase<Object?> provider,
    Object? value,
    ProviderContainer container,
  ) {
    debugPrint(' Provider added: ${provider.name ?? provider.runtimeType}');
  }

  @override
  void didUpdateProvider(
    ProviderBase<Object?> provider,
    Object? previousValue,
    Object? newValue,
    ProviderContainer container,
  ) {
    debugPrint(' Provider updated: ${provider.name ?? provider.runtimeType}');
  }

  @override
  void didDisposeProvider(
    ProviderBase<Object?> provider,
    ProviderContainer container,
  ) {
    debugPrint(' Provider disposed: ${provider.name ?? provider.runtimeType}');
  }

  @override
  void providerDidFail(
    ProviderBase<Object?> provider,
    Object error,
    StackTrace stackTrace,
    ProviderContainer container,
  ) {
    debugPrint(' Provider failed: ${provider.name ?? provider.runtimeType} - $error');
  }
}

///   
const bool kDebugMode = bool.fromEnvironment('dart.vm.product') == false;