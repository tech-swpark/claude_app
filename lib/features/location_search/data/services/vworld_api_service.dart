import 'dart:convert';
import 'package:http/http.dart' as http;

///  VWorld API  ()
/// 
///     API 
///    .
class VWorldApiService {
  //  VWorld API   ()
  static const String _apiKey = 'F3CAA17B-6698-39A7-837D-A7E5F8964933'; // VWorld API  
  static const String _baseUrl = 'https://api.vworld.kr/req/data';

  ///    
  /// 
  /// [query]:   (: "", "", " ")
  /// :   
  static Future<List<Map<String, dynamic>>> searchAddress(String query) async {
    try {
      if (query.trim().isEmpty) return [];

      //  VWorld  API  (//  )
      final uri = Uri.parse(_baseUrl).replace(
        queryParameters: {
          'service': 'data',
          'version': '2.0',
          'request': 'GetFeature',
          'format': 'json',
          'size': '100', //  100 
          'page': '1',
          'data': 'LT_C_ADEMD_INFO', //  
          'key': _apiKey,
          'domain': 'localhost',
          'geomFilter': '',
          'geometry': 'false',
          'attribute': 'true',
          'crs': 'epsg:4326',
          'attrFilter': 'emd_kor_nm:like:${query.trim()}', //  
        },
      );

      print(' VWorld API  URL: $uri');
      print(' API : $_apiKey');
      
      final response = await http.get(uri).timeout(const Duration(seconds: 10));
      
      print(' VWorld API  : ${response.statusCode}');
      print(' VWorld API  : ${response.body}');

      if (response.statusCode == 200) {
        final jsonData = json.decode(response.body);
        
        if (jsonData['response'] != null && 
            jsonData['response']['status'] == 'OK' &&
            jsonData['response']['result'] != null) {
          
          final result = jsonData['response']['result'];
          final featureCollection = result['featureCollection'];
          
          if (featureCollection != null && featureCollection['features'] != null) {
            final features = featureCollection['features'] as List;
            
            return features.map<Map<String, dynamic>>((feature) {
              final properties = feature['properties'];
              final fullName = properties['full_nm'] ?? '';
              final emdName = properties['emd_kor_nm'] ?? '';
              
              return {
                'name': fullName.isNotEmpty ? fullName : emdName,
                'country': '',
                'latitude': 37.5665, // VWorld  API    
                'longitude': 126.9780, //   ( )
              };
            }).toList();
          }
        }
        
        print(' VWorld API:   ');
        return [];
      } else if (response.statusCode == 401) {
        throw Exception(' VWorld API  : API  ');
      } else {
        throw Exception(' VWorld API  (${response.statusCode}): ${response.body}');
      }
      
      return [];
      
    } catch (e) {
      if (e.toString().contains('TimeoutException')) {
        throw Exception('   :   ');
      } else if (e.toString().contains('SocketException')) {
        throw Exception('   :   ');
      } else {
        throw Exception('   : ${e.toString()}');
      }
    }
  }

  ///  API    
  static bool isApiKeyConfigured() {
    return _apiKey != 'YOUR_VWORLD_API_KEY' && _apiKey.isNotEmpty;
  }
}