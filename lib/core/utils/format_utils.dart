import 'dart:math' as math;
import 'package:intl/intl.dart';

///  
/// 
///        .
/// -  
/// -  
/// -  
/// -  
class FormatUtils {
  FormatUtils._();

  //  
  static final NumberFormat _integerFormat = NumberFormat('#,###');
  static final NumberFormat _decimalFormat = NumberFormat('#,##0.0');
  static final NumberFormat _preciseFormat = NumberFormat('#,##0.00');
  static final NumberFormat _percentFormat = NumberFormat('#0.0%');
  static final NumberFormat _currencyFormat = NumberFormat.currency(
    locale: 'ko_KR', 
    symbol: '',
    decimalDigits: 0,
  );

  //  
  static const String _celsius = '°C';
  static const String _fahrenheit = '°F';
  static const String _kelvin = 'K';

  //  
  static const String _meterPerSecond = 'm/s';
  static const String _kilometerPerHour = 'km/h';
  static const String _milesPerHour = 'mph';
  static const String _knots = 'knots';

  //  
  static const String _hectoPascal = 'hPa';
  static const String _milliBar = 'mbar';
  static const String _inchOfMercury = 'inHg';
  static const String _millimeterOfMercury = 'mmHg';

  //  
  static const String _meter = 'm';
  static const String _kilometer = 'km';
  static const String _mile = 'mi';
  static const String _feet = 'ft';

  ///   ( 0)
  static String formatTemperature(double temperature, {bool showUnit = true}) {
    final temp = temperature.round();
    return showUnit ? '$temp$_celsius' : temp.toString();
  }

  ///    ( 1)
  static String formatTemperaturePrecise(double temperature, {bool showUnit = true}) {
    final temp = double.parse(temperature.toStringAsFixed(1));
    return showUnit ? '$temp$_celsius' : temp.toString();
  }

  ///   
  static String formatTemperatureRange(double min, double max) {
    return '${formatTemperature(min, showUnit: false)}° / ${formatTemperature(max)}';
  }

  ///   
  static double celsiusToFahrenheit(double celsius) {
    return (celsius * 9 / 5) + 32;
  }

  ///   
  static double fahrenheitToCelsius(double fahrenheit) {
    return (fahrenheit - 32) * 5 / 9;
  }

  ///   
  static double celsiusToKelvin(double celsius) {
    return celsius + 273.15;
  }

  ///   
  static double kelvinToCelsius(double kelvin) {
    return kelvin - 273.15;
  }

  ///     
  static String formatTemperatureWithUnit(
    double temperature, 
    String targetUnit, {
    bool showUnit = true,
  }) {
    double convertedTemp;
    String unit;

    switch (targetUnit.toLowerCase()) {
      case 'fahrenheit':
      case 'f':
        convertedTemp = celsiusToFahrenheit(temperature);
        unit = _fahrenheit;
        break;
      case 'kelvin':
      case 'k':
        convertedTemp = celsiusToKelvin(temperature);
        unit = _kelvin;
        break;
      case 'celsius':
      case 'c':
      default:
        convertedTemp = temperature;
        unit = _celsius;
        break;
    }

    final temp = convertedTemp.round();
    return showUnit ? '$temp$unit' : temp.toString();
  }

  ///  
  static String formatHumidity(double humidity) {
    return '${humidity.round()}%';
  }

  ///   (hPa)
  static String formatPressure(double pressure, {bool showUnit = true}) {
    final formattedPressure = pressure.round();
    return showUnit ? '$formattedPressure $_hectoPascal' : formattedPressure.toString();
  }

  ///     
  static String formatPressureWithUnit(double pressure, String targetUnit) {
    double convertedPressure;
    String unit;

    switch (targetUnit.toLowerCase()) {
      case 'mbar':
      case 'millibar':
        convertedPressure = pressure; // hPa mbar 
        unit = _milliBar;
        break;
      case 'inhg':
      case 'inch':
        convertedPressure = pressure * 0.02953; // hPa to inHg
        unit = _inchOfMercury;
        break;
      case 'mmhg':
      case 'torr':
        convertedPressure = pressure * 0.75006; // hPa to mmHg
        unit = _millimeterOfMercury;
        break;
      case 'hpa':
      case 'hectopascal':
      default:
        convertedPressure = pressure;
        unit = _hectoPascal;
        break;
    }

    if (targetUnit.toLowerCase().contains('hg')) {
      return '${convertedPressure.toStringAsFixed(2)} $unit';
    } else {
      return '${convertedPressure.round()} $unit';
    }
  }

  ///   (m/s)
  static String formatWindSpeed(double windSpeed, {bool showUnit = true}) {
    final speed = double.parse(windSpeed.toStringAsFixed(1));
    return showUnit ? '$speed $_meterPerSecond' : speed.toString();
  }

  ///     
  static String formatWindSpeedWithUnit(double windSpeed, String targetUnit) {
    double convertedSpeed;
    String unit;

    switch (targetUnit.toLowerCase()) {
      case 'kmh':
      case 'kph':
      case 'km/h':
        convertedSpeed = windSpeed * 3.6; // m/s to km/h
        unit = _kilometerPerHour;
        break;
      case 'mph':
      case 'miles':
        convertedSpeed = windSpeed * 2.237; // m/s to mph
        unit = _milesPerHour;
        break;
      case 'knots':
      case 'kt':
        convertedSpeed = windSpeed * 1.944; // m/s to knots
        unit = _knots;
        break;
      case 'ms':
      case 'm/s':
      default:
        convertedSpeed = windSpeed;
        unit = _meterPerSecond;
        break;
    }

    return '${convertedSpeed.toStringAsFixed(1)} $unit';
  }

  ///   ( -> )
  static String formatWindDirection(double direction) {
    const directions = [
      '', '', '', '',
      '', '', '', '',
      '', '', '', '',
      '', '', '', ''
    ];

    final index = ((direction + 11.25) / 22.5).floor() % 16;
    return directions[index];
  }

  ///   ( )
  static String formatWindDirectionWithDegree(double direction) {
    final directionName = formatWindDirection(direction);
    return '$directionName (${direction.round()}°)';
  }

  ///  
  static String formatDistance(double distanceKm) {
    if (distanceKm < 1) {
      final meters = (distanceKm * 1000).round();
      return '$meters $_meter';
    } else {
      return '${distanceKm.toStringAsFixed(1)} $_kilometer';
    }
  }

  ///     
  static String formatDistanceWithUnit(double distanceKm, String targetUnit) {
    double convertedDistance;
    String unit;

    switch (targetUnit.toLowerCase()) {
      case 'mile':
      case 'miles':
      case 'mi':
        convertedDistance = distanceKm * 0.621371; // km to miles
        unit = _mile;
        break;
      case 'meter':
      case 'meters':
      case 'm':
        convertedDistance = distanceKm * 1000; // km to meters
        unit = _meter;
        break;
      case 'feet':
      case 'ft':
        convertedDistance = distanceKm * 3280.84; // km to feet
        unit = _feet;
        break;
      case 'kilometer':
      case 'km':
      default:
        convertedDistance = distanceKm;
        unit = _kilometer;
        break;
    }

    if (unit == _meter || unit == _feet) {
      return '${convertedDistance.round()} $unit';
    } else {
      return '${convertedDistance.toStringAsFixed(1)} $unit';
    }
  }

  ///  
  static String formatVisibility(double visibilityKm) {
    if (visibilityKm >= 10) {
      return '${visibilityKm.round()} $_kilometer ';
    } else if (visibilityKm >= 1) {
      return '${visibilityKm.toStringAsFixed(1)} $_kilometer';
    } else {
      final meters = (visibilityKm * 1000).round();
      return '$meters $_meter';
    }
  }

  /// UV  
  static String formatUvIndex(double uvIndex) {
    final index = uvIndex.round();
    String level;

    if (index <= 2) {
      level = '';
    } else if (index <= 5) {
      level = '';
    } else if (index <= 7) {
      level = '';
    } else if (index <= 10) {
      level = ' ';
    } else {
      level = '';
    }

    return '$index ($level)';
  }

  ///  
  static String formatPrecipitation(double precipitation) {
    if (precipitation == 0) {
      return '0mm';
    } else if (precipitation < 0.1) {
      return '0.1mm ';
    } else if (precipitation < 1) {
      return '${precipitation.toStringAsFixed(1)}mm';
    } else {
      return '${precipitation.round()}mm';
    }
  }

  ///  
  static String formatCloudCover(double cloudCover) {
    final percentage = (cloudCover * 100).round();
    return '$percentage%';
  }

  /// /  
  static String formatSunTime(DateTime time) {
    final formatter = DateFormat('HH:mm');
    return formatter.format(time);
  }

  ///   
  static String formatAirQualityIndex(int aqi) {
    String level;
    
    if (aqi <= 50) {
      level = '';
    } else if (aqi <= 100) {
      level = '';
    } else if (aqi <= 150) {
      level = '';
    } else if (aqi <= 200) {
      level = ' ';
    } else {
      level = '';
    }

    return '$aqi ($level)';
  }

  ///   (  )
  static String formatNumber(num number) {
    return _integerFormat.format(number);
  }

  ///   (1)
  static String formatDecimal(double number) {
    return _decimalFormat.format(number);
  }

  ///    (2)
  static String formatPreciseDecimal(double number) {
    return _preciseFormat.format(number);
  }

  ///  
  static String formatPercentage(double ratio) {
    return _percentFormat.format(ratio);
  }

  ///  
  static String formatCurrency(num amount) {
    return _currencyFormat.format(amount);
  }

  ///   
  static String formatFileSize(int bytes) {
    if (bytes < 1024) {
      return '$bytes B';
    } else if (bytes < 1024 * 1024) {
      return '${(bytes / 1024).toStringAsFixed(1)} KB';
    } else if (bytes < 1024 * 1024 * 1024) {
      return '${(bytes / (1024 * 1024)).toStringAsFixed(1)} MB';
    } else {
      return '${(bytes / (1024 * 1024 * 1024)).toStringAsFixed(1)} GB';
    }
  }

  ///   ( )
  static String truncateText(String text, int maxLength, {String ellipsis = '...'}) {
    if (text.length <= maxLength) return text;
    return '${text.substring(0, maxLength - ellipsis.length)}$ellipsis';
  }

  ///    
  static String capitalize(String text) {
    if (text.isEmpty) return text;
    return text[0].toUpperCase() + text.substring(1).toLowerCase();
  }

  ///      
  static String capitalizeWords(String text) {
    return text.split(' ')
        .map((word) => word.isNotEmpty ? capitalize(word) : word)
        .join(' ');
  }

  ///   
  static String camelCaseToWords(String camelCase) {
    return camelCase
        .replaceAllMapped(RegExp(r'([A-Z])'), (match) => ' ${match.group(1)}')
        .trim();
  }

  ///   
  static String snakeCaseToWords(String snakeCase) {
    return snakeCase.replaceAll('_', ' ');
  }

  ///  
  static String formatPhoneNumber(String phoneNumber) {
    final cleaned = phoneNumber.replaceAll(RegExp(r'\D'), '');
    
    if (cleaned.length == 11 && cleaned.startsWith('01')) {
      return '${cleaned.substring(0, 3)}-${cleaned.substring(3, 7)}-${cleaned.substring(7)}';
    } else if (cleaned.length == 10) {
      return '${cleaned.substring(0, 3)}-${cleaned.substring(3, 6)}-${cleaned.substring(6)}';
    }
    
    return phoneNumber; //      
  }

  ///   
  static String maskCreditCard(String cardNumber) {
    final cleaned = cardNumber.replaceAll(RegExp(r'\D'), '');
    if (cleaned.length < 13) return cardNumber;
    
    final masked = '*' * (cleaned.length - 4);
    final lastFour = cleaned.substring(cleaned.length - 4);
    
    return '$masked$lastFour';
  }

  ///  
  static String maskEmail(String email) {
    final atIndex = email.indexOf('@');
    if (atIndex <= 0) return email;
    
    final username = email.substring(0, atIndex);
    final domain = email.substring(atIndex);
    
    if (username.length <= 2) {
      return email;
    }
    
    final maskedUsername = username[0] + '*' * (username.length - 2) + username[username.length - 1];
    return '$maskedUsername$domain';
  }

  ///  ::  
  static String formatDuration(int seconds) {
    final hours = seconds ~/ 3600;
    final minutes = (seconds % 3600) ~/ 60;
    final remainingSeconds = seconds % 60;
    
    if (hours > 0) {
      return '${hours.toString().padLeft(2, '0')}:'
             '${minutes.toString().padLeft(2, '0')}:'
             '${remainingSeconds.toString().padLeft(2, '0')}';
    } else {
      return '${minutes.toString().padLeft(2, '0')}:'
             '${remainingSeconds.toString().padLeft(2, '0')}';
    }
  }

  ///     
  static String formatMilliseconds(int milliseconds) {
    if (milliseconds < 1000) {
      return '${milliseconds}ms';
    } else if (milliseconds < 60000) {
      return '${(milliseconds / 1000).toStringAsFixed(1)}s';
    } else {
      final minutes = milliseconds ~/ 60000;
      final seconds = (milliseconds % 60000) / 1000;
      return '${minutes}m ${seconds.toStringAsFixed(1)}s';
    }
  }

  /// RGB  HEX 
  static String rgbToHex(int r, int g, int b) {
    return '#${r.toRadixString(16).padLeft(2, '0')}'
           '${g.toRadixString(16).padLeft(2, '0')}'
           '${b.toRadixString(16).padLeft(2, '0')}';
  }

  /// HEX  RGB 
  static Map<String, int> hexToRgb(String hex) {
    final color = hex.replaceFirst('#', '');
    
    return {
      'r': int.parse(color.substring(0, 2), radix: 16),
      'g': int.parse(color.substring(2, 4), radix: 16),
      'b': int.parse(color.substring(4, 6), radix: 16),
    };
  }

  ///   16  
  static String bytesToHex(List<int> bytes) {
    return bytes.map((byte) => byte.toRadixString(16).padLeft(2, '0')).join();
  }

  /// 16    
  static List<int> hexToBytes(String hex) {
    final bytes = <int>[];
    for (int i = 0; i < hex.length; i += 2) {
      bytes.add(int.parse(hex.substring(i, i + 2), radix: 16));
    }
    return bytes;
  }

  ///   
  static double degreesToRadians(double degrees) {
    return degrees * (math.pi / 180);
  }

  ///   
  static double radiansToDegrees(double radians) {
    return radians * (180 / math.pi);
  }

  ///    (1st, 2nd, 3rd...)
  static String formatOrdinal(int number) {
    if (number % 100 >= 11 && number % 100 <= 13) {
      return '${number}th';
    }
    
    switch (number % 10) {
      case 1:
        return '${number}st';
      case 2:
        return '${number}nd';
      case 3:
        return '${number}rd';
      default:
        return '${number}th';
    }
  }

  ///   ()
  static String pluralize(String word, int count) {
    if (count == 1) return word;
    
    //   
    if (word.endsWith('y')) {
      return '${word.substring(0, word.length - 1)}ies';
    } else if (word.endsWith('s') || word.endsWith('x') || word.endsWith('z') || 
               word.endsWith('ch') || word.endsWith('sh')) {
      return '${word}es';
    } else {
      return '${word}s';
    }
  }

  ///    
  static String sanitizeFilename(String filename) {
    return filename
        .replaceAll(RegExp(r'[<>:"/\\|?*]'), '_')
        .replaceAll(RegExp(r'\s+'), '_')
        .replaceAll(RegExp(r'_{2,}'), '_')
        .replaceAll(RegExp(r'^_|_$'), '');
  }

  /// URL 
  static String urlEncode(String text) {
    return Uri.encodeComponent(text);
  }

  /// URL 
  static String urlDecode(String encodedText) {
    return Uri.decodeComponent(encodedText);
  }

  ///    
  static String padString(String text, int length, {String padding = ' ', bool left = true}) {
    if (text.length >= length) return text;
    
    final padLength = length - text.length;
    final padText = padding * padLength;
    
    return left ? '$padText$text' : '$text$padText';
  }

  ///  
  static String repeat(String text, int count) {
    return text * count;
  }

  ///  ID 
  static String generateRandomId({int length = 8}) {
    const chars = 'abcdefghijklmnopqrstuvwxyzABCDEFGHIJKLMNOPQRSTUVWXYZ0123456789';
    final random = math.Random();
    
    return String.fromCharCodes(
      Iterable.generate(length, (_) => chars.codeUnitAt(random.nextInt(chars.length))),
    );
  }

  ///  
  static List<String> extractHashtags(String text) {
    final regex = RegExp(r'#([a-zA-Z0-9_]+)');
    return regex.allMatches(text)
        .map((match) => match.group(1)!)
        .toList();
  }

  ///   (@username)
  static List<String> extractMentions(String text) {
    final regex = RegExp(r'@([a-zA-Z0-9_]+)');
    return regex.allMatches(text)
        .map((match) => match.group(1)!)
        .toList();
  }

  /// URL 
  static List<String> extractUrls(String text) {
    final regex = RegExp(
      r'https?:\/\/(www\.)?[-a-zA-Z0-9@:%._\+~#=]{1,256}\.[a-zA-Z0-9()]{1,6}\b([-a-zA-Z0-9()@:%_\+.~#?&//=]*)',
    );
    return regex.allMatches(text)
        .map((match) => match.group(0)!)
        .toList();
  }
}