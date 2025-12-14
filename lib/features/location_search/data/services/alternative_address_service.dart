import 'dart:convert';
import 'package:http/http.dart' as http;

///      ( API )
/// 
///  API      API .
///     .
class AlternativeAddressService {
  
  ///    API  (,  )
  static Future<List<Map<String, dynamic>>> searchKoreanAddress(String query) async {
    try {
      if (query.trim().isEmpty) return [];

      //    API ()
      final uri = Uri.parse('https://business.juso.go.kr/addrlink/addrLinkApi.do').replace(
        queryParameters: {
          'confmKey': 'devU01TX0FVVEgyMDI0MTIzMTE2NDcxNDExNTI5Mzc=', //  
          'currentPage': '1',
          'countPerPage': '10',
          'keyword': query.trim(),
          'resultType': 'json',
        },
      );

      final response = await http.get(uri).timeout(const Duration(seconds: 10));

      if (response.statusCode == 200) {
        final decodedBody = utf8.decode(response.bodyBytes);
        final jsonData = json.decode(decodedBody);
        
        if (jsonData['results'] != null && jsonData['results']['juso'] != null) {
          final addresses = jsonData['results']['juso'] as List;
          
          return addresses.map<Map<String, dynamic>>((addr) {
            //  +  +  
            final sido = addr['siNm'] ?? '';
            final sigungu = addr['sggNm'] ?? '';
            final eupmyeon = addr['emdNm'] ?? '';
            final displayName = '$sido $sigungu $eupmyeon'.trim();
            
            return {
              'name': displayName.isNotEmpty ? displayName : (addr['roadAddr'] ?? ''),
              'country': '',
              'latitude': 37.5665, //  ()
              'longitude': 126.9780, //  ()
            };
          }).toList();
        }
      }
      
      return _getFallbackResults(query);
      
    } catch (e) {
      return _getFallbackResults(query);
    }
  }

  ///    (API  ) -   // ( )
  static List<Map<String, dynamic>> _getFallbackResults(String query) {
    final fallbackData = [
      //  -  ()
      {'name': '', 'country': '', 'latitude': 37.5172, 'longitude': 127.0473},
      {'name': '', 'country': '', 'latitude': 37.4979, 'longitude': 127.0276},
      {'name': ' ', 'country': '', 'latitude': 37.5172, 'longitude': 127.0473},
      {'name': '  ', 'country': '', 'latitude': 37.5000, 'longitude': 127.0368},
      {'name': '  ', 'country': '', 'latitude': 37.4979, 'longitude': 127.0276},
      {'name': '  ', 'country': '', 'latitude': 37.5141, 'longitude': 127.0594},
      {'name': '  ', 'country': '', 'latitude': 37.5172, 'longitude': 127.0473},
      {'name': '  ', 'country': '', 'latitude': 37.5116, 'longitude': 127.0229},
      {'name': '  ', 'country': '', 'latitude': 37.5271, 'longitude': 127.0281},
      {'name': '  ', 'country': '', 'latitude': 37.5200, 'longitude': 127.0200},
      {'name': '  ', 'country': '', 'latitude': 37.4944, 'longitude': 127.0594},
      {'name': '  ', 'country': '', 'latitude': 37.4874, 'longitude': 127.0407},
      {'name': '  ', 'country': '', 'latitude': 37.4830, 'longitude': 127.0658},
      {'name': '  ', 'country': '', 'latitude': 37.4813, 'longitude': 127.0827},
      {'name': '  ', 'country': '', 'latitude': 37.4869, 'longitude': 127.1028},
      
      //  -  
      {'name': '  ', 'country': '', 'latitude': 37.5890, 'longitude': 126.9736},
      {'name': '  ', 'country': '', 'latitude': 37.5133, 'longitude': 127.1000},
      {'name': '  ', 'country': '', 'latitude': 37.5563, 'longitude': 126.9236},
      {'name': '  ', 'country': '', 'latitude': 37.5219, 'longitude': 126.9245},
      
      // 
      {'name': '  ', 'country': '', 'latitude': 35.1631, 'longitude': 129.1640},
      {'name': '  ', 'country': '', 'latitude': 35.1588, 'longitude': 129.1603},
      {'name': '  ', 'country': '', 'latitude': 35.1581, 'longitude': 129.0594},
      
      // 
      {'name': '   ', 'country': '', 'latitude': 37.3595, 'longitude': 127.1052},
      {'name': '   ', 'country': '', 'latitude': 37.3836, 'longitude': 127.1021},
      {'name': '   ', 'country': '', 'latitude': 37.4510, 'longitude': 127.1373},
      //   ()
      {'name': '', 'country': '', 'latitude': 37.3595, 'longitude': 126.9347},
      {'name': '', 'country': '', 'latitude': 37.3595, 'longitude': 126.9347},
      {'name': '  ', 'country': '', 'latitude': 37.3595, 'longitude': 126.9347},
      {'name': '  1', 'country': '', 'latitude': 37.3580, 'longitude': 126.9330},
      {'name': '  2', 'country': '', 'latitude': 37.3610, 'longitude': 126.9364},
      
      //   ()
      {'name': '', 'country': '', 'latitude': 37.1142, 'longitude': 126.8271},
      {'name': '', 'country': '', 'latitude': 37.1142, 'longitude': 126.8271},
      {'name': '  ', 'country': '', 'latitude': 37.1142, 'longitude': 126.8271},
      {'name': '  ', 'country': '', 'latitude': 37.1997, 'longitude': 126.8313},
      {'name': '  ', 'country': '', 'latitude': 37.2010, 'longitude': 126.8300},
      {'name': '   ', 'country': '', 'latitude': 37.6583, 'longitude': 126.7725},
      {'name': '   ', 'country': '', 'latitude': 37.6736, 'longitude': 126.7506},
      {'name': '   ', 'country': '', 'latitude': 37.2636, 'longitude': 127.0286},
      {'name': '   ', 'country': '', 'latitude': 37.2945, 'longitude': 127.0104},
      {'name': '   ', 'country': '', 'latitude': 37.3895, 'longitude': 126.9543},
      {'name': '   ', 'country': '', 'latitude': 37.4014, 'longitude': 126.9214},
      {'name': '   ', 'country': '', 'latitude': 37.2692, 'longitude': 127.1178},
      {'name': '   ', 'country': '', 'latitude': 37.3244, 'longitude': 127.1064},
      {'name': '   ', 'country': '', 'latitude': 37.5036, 'longitude': 126.7636},
      {'name': '  ', 'country': '', 'latitude': 37.4791, 'longitude': 126.8661},
      {'name': '  ', 'country': '', 'latitude': 37.3736, 'longitude': 126.7394},
      
      // 
      {'name': '  ', 'country': '', 'latitude': 37.3860, 'longitude': 126.6440},
      {'name': '  ', 'country': '', 'latitude': 37.4563, 'longitude': 126.7052},
      {'name': '  ', 'country': '', 'latitude': 37.4890, 'longitude': 126.7214},
      
      // 
      {'name': '  ', 'country': '', 'latitude': 35.8580, 'longitude': 128.6300},
      {'name': '  ', 'country': '', 'latitude': 35.8297, 'longitude': 128.5339},
      
      // 
      {'name': '  ', 'country': '', 'latitude': 35.1595, 'longitude': 126.8526},
      {'name': '  ', 'country': '', 'latitude': 35.1743, 'longitude': 126.9125},
      
      // 
      {'name': '  ', 'country': '', 'latitude': 36.3504, 'longitude': 127.3845},
      {'name': '  ', 'country': '', 'latitude': 36.3504, 'longitude': 127.3845},
      
      // 
      {'name': '  ', 'country': '', 'latitude': 35.5384, 'longitude': 129.3114},
      {'name': '  ', 'country': '', 'latitude': 35.5049, 'longitude': 129.4178},
      
      // 
      {'name': '  ', 'country': '', 'latitude': 37.8813, 'longitude': 127.7298},
      {'name': '  ', 'country': '', 'latitude': 37.3422, 'longitude': 127.9202},
      {'name': '  ', 'country': '', 'latitude': 37.7519, 'longitude': 128.8761},
      
      // 
      {'name': '   ', 'country': '', 'latitude': 36.6424, 'longitude': 127.4890},
      {'name': '   ', 'country': '', 'latitude': 36.6424, 'longitude': 127.4890},
      
      // 
      {'name': '   ', 'country': '', 'latitude': 36.8151, 'longitude': 127.1139},
      {'name': '  ', 'country': '', 'latitude': 36.7898, 'longitude': 127.0025},
      
      // 
      {'name': '   ', 'country': '', 'latitude': 35.8242, 'longitude': 127.1480},
      {'name': '   ', 'country': '', 'latitude': 35.8515, 'longitude': 127.1284},
      
      // 
      {'name': '  ', 'country': '', 'latitude': 34.9506, 'longitude': 127.4897},
      {'name': '  ', 'country': '', 'latitude': 34.7604, 'longitude': 127.6622},
      
      // 
      {'name': '   ', 'country': '', 'latitude': 36.0322, 'longitude': 129.3651},
      {'name': '  ', 'country': '', 'latitude': 35.8562, 'longitude': 129.2247},
      
      // 
      {'name': '   ', 'country': '', 'latitude': 35.2272, 'longitude': 128.6811},
      {'name': '  ', 'country': '', 'latitude': 35.1967, 'longitude': 128.8089},
      {'name': '  ', 'country': '', 'latitude': 35.1794, 'longitude': 128.1081},
      
      // 
      {'name': '  ', 'country': '', 'latitude': 33.4996, 'longitude': 126.5312},
      {'name': '  ', 'country': '', 'latitude': 33.2507, 'longitude': 126.4075},
      
      // 
      {'name': ' ', 'country': '', 'latitude': 36.4800, 'longitude': 127.2890},
      {'name': ' ', 'country': '', 'latitude': 36.5040, 'longitude': 127.2590},
    ];

    //      (  )
    final matchedResults = fallbackData
        .where((location) => 
          (location['name'] as String).toLowerCase().contains(query.toLowerCase()))
        .toList();

    //        (  )
    print(' "${query}"   ${matchedResults.length} ');
    
    return matchedResults;
  }
}