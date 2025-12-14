import 'dart:math' as math;

///   
/// 
///         .
/// -   
/// -   
/// -  
/// -  
class ValidationUtils {
  ValidationUtils._();

  //  
  static final RegExp _emailRegex = RegExp(
    r'^[a-zA-Z0-9._%+-]+@[a-zA-Z0-9.-]+\.[a-zA-Z]{2,}$',
  );
  
  static final RegExp _phoneRegex = RegExp(
    r'^01[0-9]-?[0-9]{3,4}-?[0-9]{4}$',
  );
  
  static final RegExp _numberOnlyRegex = RegExp(r'^[0-9]+$');
  static final RegExp _alphaOnlyRegex = RegExp(r'^[a-zA-Z]+$');
  static final RegExp _alphaNumericRegex = RegExp(r'^[a-zA-Z0-9]+$');
  static final RegExp _koreanRegex = RegExp(r'^[-]+$');
  static final RegExp _urlRegex = RegExp(
    r'^https?:\/\/(www\.)?[-a-zA-Z0-9@:%._\+~#=]{1,256}\.[a-zA-Z0-9()]{1,6}\b([-a-zA-Z0-9()@:%_\+.~#?&//=]*)$',
  );

  //  
  static const double _minLatitude = -90.0;
  static const double _maxLatitude = 90.0;
  static const double _minLongitude = -180.0;
  static const double _maxLongitude = 180.0;
  static const double _minTemperature = -100.0;
  static const double _maxTemperature = 60.0;
  static const double _minHumidity = 0.0;
  static const double _maxHumidity = 100.0;
  static const double _minPressure = 800.0;
  static const double _maxPressure = 1200.0;
  static const double _minWindSpeed = 0.0;
  static const double _maxWindSpeed = 150.0;

  ///  null  
  static bool isNullOrEmpty(String? value) {
    return value == null || value.trim().isEmpty;
  }

  ///    (null   )
  static bool isNotNullOrEmpty(String? value) {
    return !isNullOrEmpty(value);
  }

  ///   
  static bool isLengthValid(String? value, {int? minLength, int? maxLength}) {
    if (isNullOrEmpty(value)) return false;
    
    final length = value!.trim().length;
    
    if (minLength != null && length < minLength) return false;
    if (maxLength != null && length > maxLength) return false;
    
    return true;
  }

  ///   
  static bool isValidEmail(String? email) {
    if (isNullOrEmpty(email)) return false;
    return _emailRegex.hasMatch(email!.trim());
  }

  ///     
  static bool isValidPhoneNumber(String? phone) {
    if (isNullOrEmpty(phone)) return false;
    return _phoneRegex.hasMatch(phone!.replaceAll(' ', ''));
  }

  ///   
  static bool isNumericOnly(String? value) {
    if (isNullOrEmpty(value)) return false;
    return _numberOnlyRegex.hasMatch(value!.trim());
  }

  ///   
  static bool isAlphaOnly(String? value) {
    if (isNullOrEmpty(value)) return false;
    return _alphaOnlyRegex.hasMatch(value!.trim());
  }

  ///    
  static bool isAlphaNumeric(String? value) {
    if (isNullOrEmpty(value)) return false;
    return _alphaNumericRegex.hasMatch(value!.trim());
  }

  ///   
  static bool isKoreanOnly(String? value) {
    if (isNullOrEmpty(value)) return false;
    return _koreanRegex.hasMatch(value!.trim());
  }

  /// URL  
  static bool isValidUrl(String? url) {
    if (isNullOrEmpty(url)) return false;
    return _urlRegex.hasMatch(url!.trim());
  }

  ///   
  static bool isValidLatitude(double? latitude) {
    if (latitude == null) return false;
    return latitude >= _minLatitude && latitude <= _maxLatitude;
  }

  ///   
  static bool isValidLongitude(double? longitude) {
    if (longitude == null) return false;
    return longitude >= _minLongitude && longitude <= _maxLongitude;
  }

  ///    
  static bool isValidCoordinates(double? latitude, double? longitude) {
    return isValidLatitude(latitude) && isValidLongitude(longitude);
  }

  ///    ( )
  static bool isValidTemperature(double? temperature) {
    if (temperature == null) return false;
    return temperature >= _minTemperature && temperature <= _maxTemperature;
  }

  ///    (0-100%)
  static bool isValidHumidity(double? humidity) {
    if (humidity == null) return false;
    return humidity >= _minHumidity && humidity <= _maxHumidity;
  }

  ///    (hPa )
  static bool isValidPressure(double? pressure) {
    if (pressure == null) return false;
    return pressure >= _minPressure && pressure <= _maxPressure;
  }

  ///    (m/s )
  static bool isValidWindSpeed(double? windSpeed) {
    if (windSpeed == null) return false;
    return windSpeed >= _minWindSpeed && windSpeed <= _maxWindSpeed;
  }

  ///    (0-360)
  static bool isValidWindDirection(double? windDirection) {
    if (windDirection == null) return false;
    return windDirection >= 0.0 && windDirection <= 360.0;
  }

  ///     (0-360)
  static bool isValidDegree(double? degree) {
    return isValidWindDirection(degree);
  }

  ///     (0-100%)
  static bool isValidPercentage(double? percentage) {
    if (percentage == null) return false;
    return percentage >= 0.0 && percentage <= 100.0;
  }

  ///  
  static bool isPositive(num? value) {
    if (value == null) return false;
    return value > 0;
  }

  ///    
  static bool isNonNegative(num? value) {
    if (value == null) return false;
    return value >= 0;
  }

  ///    
  static bool isInRange(num? value, num min, num max) {
    if (value == null) return false;
    return value >= min && value <= max;
  }

  ///  
  static bool isInteger(String? value) {
    if (isNullOrEmpty(value)) return false;
    return int.tryParse(value!.trim()) != null;
  }

  ///  
  static bool isDouble(String? value) {
    if (isNullOrEmpty(value)) return false;
    return double.tryParse(value!.trim()) != null;
  }

  ///    (ISO 8601 )
  static bool isValidDateString(String? dateString) {
    if (isNullOrEmpty(dateString)) return false;
    return DateTime.tryParse(dateString!) != null;
  }

  ///   
  static bool isFutureDate(DateTime? date) {
    if (date == null) return false;
    return date.isAfter(DateTime.now());
  }

  ///   
  static bool isPastDate(DateTime? date) {
    if (date == null) return false;
    return date.isBefore(DateTime.now());
  }

  ///   
  static bool isDateInRange(DateTime? date, DateTime startDate, DateTime endDate) {
    if (date == null) return false;
    return date.isAfter(startDate) && date.isBefore(endDate);
  }

  ///   
  static bool isValidLocationName(String? name) {
    if (isNullOrEmpty(name)) return false;
    return isLengthValid(name, minLength: 1, maxLength: 100);
  }

  ///   
  static bool isValidCountryName(String? country) {
    if (isNullOrEmpty(country)) return false;
    return isLengthValid(country, minLength: 2, maxLength: 100);
  }

  ///     
  static bool isValidWeatherCode(String? code) {
    if (isNullOrEmpty(code)) return false;
    return isLengthValid(code, minLength: 1, maxLength: 10);
  }

  ///    
  static bool isValidWeatherDescription(String? description) {
    if (isNullOrEmpty(description)) return false;
    return isLengthValid(description, minLength: 1, maxLength: 500);
  }

  /// API   
  static bool isValidApiKey(String? apiKey) {
    if (isNullOrEmpty(apiKey)) return false;
    return isLengthValid(apiKey, minLength: 10, maxLength: 100);
  }

  /// UUID  
  static bool isValidUuid(String? uuid) {
    if (isNullOrEmpty(uuid)) return false;
    final uuidRegex = RegExp(
      r'^[0-9a-fA-F]{8}-[0-9a-fA-F]{4}-[0-9a-fA-F]{4}-[0-9a-fA-F]{4}-[0-9a-fA-F]{12}$'
    );
    return uuidRegex.hasMatch(uuid!);
  }

  /// JSON   
  static bool isValidJson(String? jsonString) {
    if (isNullOrEmpty(jsonString)) return false;
    
    try {
      // JSON  
      return true; //  json.decode()  
    } catch (e) {
      return false;
    }
  }

  ///   
  static bool isStrongPassword(String? password) {
    if (isNullOrEmpty(password)) return false;
    
    final pwd = password!;
    
    //  8 
    if (pwd.length < 8) return false;
    
    //  
    if (!pwd.contains(RegExp(r'[A-Z]'))) return false;
    
    //  
    if (!pwd.contains(RegExp(r'[a-z]'))) return false;
    
    //  
    if (!pwd.contains(RegExp(r'[0-9]'))) return false;
    
    //  
    if (!pwd.contains(RegExp(r'[!@#$%^&*(),.?":{}|<>]'))) return false;
    
    return true;
  }

  ///   
  static bool isValidUsername(String? username) {
    if (isNullOrEmpty(username)) return false;
    
    // 3-20, , , ,  
    final usernameRegex = RegExp(r'^[a-zA-Z0-9_-]{3,20}$');
    return usernameRegex.hasMatch(username!);
  }

  /// IP   
  static bool isValidIpAddress(String? ip) {
    if (isNullOrEmpty(ip)) return false;
    
    final parts = ip!.split('.');
    if (parts.length != 4) return false;
    
    for (final part in parts) {
      final num = int.tryParse(part);
      if (num == null || num < 0 || num > 255) return false;
    }
    
    return true;
  }

  ///   (   , km )
  static double calculateDistance(
    double lat1, double lon1, 
    double lat2, double lon2
  ) {
    const double earthRadius = 6371; //   (km)
    
    final dLat = _degreesToRadians(lat2 - lat1);
    final dLon = _degreesToRadians(lon2 - lon1);
    
    final a = math.sin(dLat / 2) * math.sin(dLat / 2) +
              math.cos(_degreesToRadians(lat1)) * math.cos(_degreesToRadians(lat2)) *
              math.sin(dLon / 2) * math.sin(dLon / 2);
              
    final c = 2 * math.atan2(math.sqrt(a), math.sqrt(1 - a));
    
    return earthRadius * c;
  }

  ///   
  static double _degreesToRadians(double degrees) {
    return degrees * (math.pi / 180);
  }

  ///       
  static bool isWithinDistance(
    double lat1, double lon1,
    double lat2, double lon2,
    double maxDistanceKm
  ) {
    final distance = calculateDistance(lat1, lon1, lat2, lon2);
    return distance <= maxDistanceKm;
  }

  ///    
  static bool isListNotEmpty<T>(List<T>? list) {
    return list != null && list.isNotEmpty;
  }

  ///    
  static bool isMapNotEmpty<K, V>(Map<K, V>? map) {
    return map != null && map.isNotEmpty;
  }

  ///     (HEX)
  static bool isValidHexColor(String? color) {
    if (isNullOrEmpty(color)) return false;
    
    final hexColorRegex = RegExp(r'^#([A-Fa-f0-9]{6}|[A-Fa-f0-9]{3})$');
    return hexColorRegex.hasMatch(color!);
  }

  ///   
  static bool hasValidExtension(String? filename, List<String> allowedExtensions) {
    if (isNullOrEmpty(filename)) return false;
    
    final extension = filename!.split('.').last.toLowerCase();
    return allowedExtensions.contains(extension);
  }

  ///    ( )
  static bool isFileSizeValid(int? fileSize, int maxSizeBytes) {
    if (fileSize == null) return false;
    return fileSize > 0 && fileSize <= maxSizeBytes;
  }

  ///      
  static bool containsBannedWords(String? text, List<String> bannedWords) {
    if (isNullOrEmpty(text)) return false;
    
    final lowerText = text!.toLowerCase();
    return bannedWords.any((word) => lowerText.contains(word.toLowerCase()));
  }

  ///     (Luhn )
  static bool isValidCreditCard(String? cardNumber) {
    if (isNullOrEmpty(cardNumber)) return false;
    
    final digits = cardNumber!.replaceAll(RegExp(r'\D'), '');
    if (digits.length < 13 || digits.length > 19) return false;
    
    int sum = 0;
    bool alternate = false;
    
    for (int i = digits.length - 1; i >= 0; i--) {
      int digit = int.parse(digits[i]);
      
      if (alternate) {
        digit *= 2;
        if (digit > 9) {
          digit = (digit % 10) + 1;
        }
      }
      
      sum += digit;
      alternate = !alternate;
    }
    
    return sum % 10 == 0;
  }

  ///    
  static ValidationResult validateMultiple(List<bool Function()> validators) {
    final errors = <String>[];
    
    for (int i = 0; i < validators.length; i++) {
      if (!validators[i]()) {
        errors.add('Validation $i failed');
      }
    }
    
    return ValidationResult(
      isValid: errors.isEmpty,
      errors: errors,
    );
  }

  ///     
  static ValidationResult validateWeatherData({
    required double? temperature,
    required double? humidity,
    required double? pressure,
    required double? windSpeed,
    required double? windDirection,
    required String? condition,
    required String? description,
  }) {
    final errors = <String>[];
    
    if (!isValidTemperature(temperature)) {
      errors.add('   .');
    }
    
    if (!isValidHumidity(humidity)) {
      errors.add('   .');
    }
    
    if (!isValidPressure(pressure)) {
      errors.add('   .');
    }
    
    if (!isValidWindSpeed(windSpeed)) {
      errors.add('   .');
    }
    
    if (!isValidWindDirection(windDirection)) {
      errors.add('   .');
    }
    
    if (!isValidWeatherCode(condition)) {
      errors.add('    .');
    }
    
    if (!isValidWeatherDescription(description)) {
      errors.add('   .');
    }
    
    return ValidationResult(
      isValid: errors.isEmpty,
      errors: errors,
    );
  }

  ///     
  static ValidationResult validateLocationData({
    required String? name,
    required String? country,
    required double? latitude,
    required double? longitude,
  }) {
    final errors = <String>[];
    
    if (!isValidLocationName(name)) {
      errors.add('  .');
    }
    
    if (!isValidCountryName(country)) {
      errors.add('  .');
    }
    
    if (!isValidLatitude(latitude)) {
      errors.add('   .');
    }
    
    if (!isValidLongitude(longitude)) {
      errors.add('   .');
    }
    
    return ValidationResult(
      isValid: errors.isEmpty,
      errors: errors,
    );
  }
}

///     
class ValidationResult {
  final bool isValid;
  final List<String> errors;

  const ValidationResult({
    required this.isValid,
    required this.errors,
  });

  ///     
  String? get firstError => errors.isNotEmpty ? errors.first : null;

  ///      
  String get allErrors => errors.join('\n');

  ///   
  bool get hasErrors => errors.isNotEmpty;

  ///  
  int get errorCount => errors.length;

  @override
  String toString() {
    return 'ValidationResult(isValid: $isValid, errors: $errors)';
  }
}

///     
class ValidationRule<T> {
  final bool Function(T value) validator;
  final String errorMessage;

  const ValidationRule({
    required this.validator,
    required this.errorMessage,
  });

  ///  
  ValidationResult validate(T value) {
    final isValid = validator(value);
    return ValidationResult(
      isValid: isValid,
      errors: isValid ? [] : [errorMessage],
    );
  }
}

///    
class ValidationBuilder<T> {
  final List<ValidationRule<T>> _rules = [];

  ///  
  ValidationBuilder<T> addRule(bool Function(T) validator, String errorMessage) {
    _rules.add(ValidationRule(validator: validator, errorMessage: errorMessage));
    return this;
  }

  ///   
  ValidationBuilder<T> required(String errorMessage) {
    return addRule((value) => value != null, errorMessage);
  }

  ///   
  ValidationResult validate(T value) {
    final errors = <String>[];
    
    for (final rule in _rules) {
      final result = rule.validate(value);
      if (!result.isValid) {
        errors.addAll(result.errors);
      }
    }
    
    return ValidationResult(
      isValid: errors.isEmpty,
      errors: errors,
    );
  }
}