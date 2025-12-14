import 'package:dartz/dartz.dart';
import '../errors/failures.dart';

///   
/// 
///      .
/// Either        .

///    (  )
typedef ResultFuture<T> = Future<Either<Failure, T>>;

///    (  )
typedef ResultStream<T> = Stream<Either<Failure, T>>;

/// JSON   
typedef DataMap = Map<String, dynamic>;

/// void    
typedef ResultVoid = Future<Either<Failure, void>>;

/// JSON  
typedef JsonString = String;

/// /  
typedef Coordinates = ({double latitude, double longitude});

///    ()
typedef Temperature = double;

///  
typedef Timestamp = int;

/// API  
typedef ApiKey = String;

///  
typedef LocationName = String;

///    
typedef WeatherCode = String;

///   
typedef VoidCallback = void Function();
typedef ValueCallback<T> = void Function(T value);
typedef AsyncCallback = Future<void> Function();
typedef AsyncValueCallback<T> = Future<void> Function(T value);

///   
typedef Validator<T> = bool Function(T value);
typedef AsyncValidator<T> = Future<bool> Function(T value);

///   
typedef Mapper<T, R> = R Function(T input);
typedef AsyncMapper<T, R> = Future<R> Function(T input);

///   
typedef Filter<T> = bool Function(T item);
typedef AsyncFilter<T> = Future<bool> Function(T item);

///   
typedef Comparator<T> = int Function(T a, T b);

///   
typedef ErrorHandler = void Function(Object error, StackTrace? stackTrace);
typedef AsyncErrorHandler = Future<void> Function(Object error, StackTrace? stackTrace);

///   
typedef RecoveryFunction<T> = T Function();
typedef AsyncRecoveryFunction<T> = Future<T> Function();

///   
typedef Predicate<T> = bool Function(T value);
typedef AsyncPredicate<T> = Future<bool> Function(T value);

///   (null )
typedef Optional<T> = T?;

///  
typedef StringList = List<String>;
typedef IntList = List<int>;
typedef DoubleList = List<double>;
typedef BoolList = List<bool>;

///  
typedef StringMap = Map<String, String>;
typedef IntMap = Map<String, int>;
typedef DoubleMap = Map<String, double>;
typedef BoolMap = Map<String, bool>;

///   
typedef PageNumber = int;
typedef PageSize = int;
typedef TotalCount = int;
typedef HasNextPage = bool;

/// ID 
typedef UserId = String;
typedef LocationId = int;
typedef WeatherId = String;
typedef FavoriteId = int;

///   
typedef SettingsKey = String;
typedef SettingsValue = dynamic;
typedef SettingsMap = Map<SettingsKey, SettingsValue>;

///   
typedef CacheKey = String;
typedef CacheValue = dynamic;
typedef CacheDuration = Duration;
typedef CacheSize = int;

///   
typedef HttpStatusCode = int;
typedef HttpHeaders = Map<String, String>;
typedef HttpMethod = String;
typedef UrlPath = String;
typedef QueryParameters = Map<String, dynamic>;

///   
typedef Milliseconds = int;
typedef Seconds = int;
typedef Minutes = int;
typedef Hours = int;

///   
typedef Bytes = int;
typedef Kilobytes = double;
typedef Megabytes = double;

///  
typedef Percentage = double;

///  
typedef Version = String;

///   
typedef LogLevel = String;

///  
typedef Environment = String;

///   
typedef DeviceId = String;
typedef DeviceName = String;
typedef DeviceModel = String;
typedef OsVersion = String;
typedef AppVersion = String;