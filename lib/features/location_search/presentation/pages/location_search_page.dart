import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:go_router/go_router.dart';
import '../../../favorites/presentation/bloc/favorites_bloc.dart';
import '../../../favorites/presentation/bloc/favorites_event.dart';
import '../../data/services/vworld_api_service.dart';
import '../../data/services/alternative_address_service.dart';

///    
/// 
///   :
/// -  VWorld API ()     
/// -  //    
/// -     
/// -     
/// -       
/// -  BLoC   
class LocationSearchPage extends StatefulWidget {
  const LocationSearchPage({super.key});

  @override
  State<LocationSearchPage> createState() => _LocationSearchPageState();
}

///       
class _LocationSearchPageState extends State<LocationSearchPage> {
  //    
  final TextEditingController _searchController = TextEditingController();
  final FocusNode _searchFocus = FocusNode();
  
  //    
  List<LocationResult> _searchResults = [];
  bool _isLoading = false;
  String? _errorMessage;

  @override
  void initState() {
    super.initState();
    WidgetsBinding.instance.addPostFrameCallback((_) {
      _searchFocus.requestFocus();
    });
  }

  @override
  void dispose() {
    _searchController.dispose();
    _searchFocus.dispose();
    super.dispose();
  }

  ///     
  /// 
  /// VWorld API ()     .
  /// //    .
  void _performSearch(String query) async {
    //     
    if (query.trim().isEmpty) {
      setState(() {
        _searchResults = [];
        _errorMessage = null;
      });
      return;
    }

    //    
    setState(() {
      _isLoading = true;
      _errorMessage = null;
    });

    try {
      List<Map<String, dynamic>> searchResults = [];
      String apiUsed = '';

      //  2  
      
      // 1 VWorld API  (  API)
      try {
        searchResults = await VWorldApiService.searchAddress(query);
        if (searchResults.isNotEmpty) {
          apiUsed = 'VWorld API ()';
        }
      } catch (e) {
        print('VWorld API : $e');
      }
      
      // 2 :    (VWorld  )
      if (searchResults.isEmpty) {
        searchResults = await AlternativeAddressService.searchKoreanAddress(query);
        apiUsed = '  ';
      }
      
      //    
      print('   : ${searchResults.length}');
      print('  : $searchResults');
      
      final locationResults = searchResults.map((result) => LocationResult(
        name: result['name'] as String,
        country: result['country'] as String,
        latitude: result['latitude'] as double,
        longitude: result['longitude'] as double,
      )).toList();
      
      print(' LocationResult : ${locationResults.length}');
      
      setState(() {
        _searchResults = locationResults;
        _isLoading = false;
        
        //  API   (UI  )
        if (searchResults.isNotEmpty) {
          if (apiUsed == '  ') {
            print('      (${searchResults.length} )');
          } else {
            print(' $apiUsed     (${searchResults.length} )');
          }
        }
        
        //     (  )
        _errorMessage = null;
      });
      
      print(' UI   . _searchResults.length: ${_searchResults.length}');
      
    } catch (e) {
      //   
      setState(() {
        _searchResults = [];
        _isLoading = false;
        _errorMessage = e.toString().replaceAll('Exception: ', '');
      });
      
      //  API       
      if (e.toString().contains('YOUR_VWORLD_API_KEY')) {
        _showDummyData(query);
      }
    }
  }

  ///     (API    )
  void _showDummyData(String query) {
    final dummyData = [
      LocationResult(
        name: '  ',
        country: '',
        latitude: 37.5000,
        longitude: 127.0368,
      ),
      LocationResult(
        name: '  ',
        country: '',
        latitude: 37.5890,
        longitude: 126.9736,
      ),
      LocationResult(
        name: '  ',
        country: '',
        latitude: 35.1631,
        longitude: 129.1640,
      ),
      LocationResult(
        name: '   ',
        country: '',
        latitude: 37.3595,
        longitude: 127.1052,
      ),
      LocationResult(
        name: '  ',
        country: '',
        latitude: 37.3860,
        longitude: 126.6440,
      ),
    ];

    setState(() {
      _searchResults = dummyData
          .where((location) => 
            location.name.toLowerCase().contains(query.toLowerCase()))
          .toList();
      _errorMessage = ' API      (  )';
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.grey[50],
      appBar: AppBar(
        backgroundColor: Colors.transparent,
        elevation: 0,
        leading: IconButton(
          icon: const Icon(Icons.arrow_back, color: Colors.black87),
          onPressed: () => context.pop(),
        ),
        title: const Text(
          ' ',
          style: TextStyle(
            color: Colors.black87,
            fontSize: 18,
            fontWeight: FontWeight.w600,
          ),
        ),
      ),
      body: Column(
        children: [
          //   
          Container(
            margin: const EdgeInsets.all(16),
            decoration: BoxDecoration(
              color: Colors.white,
              borderRadius: BorderRadius.circular(12),
              boxShadow: [
                BoxShadow(
                  color: Colors.black.withValues(alpha: 0.1),
                  blurRadius: 10,
                  offset: const Offset(0, 2),
                ),
              ],
            ),
            child: TextField(
              controller: _searchController,
              focusNode: _searchFocus,
              onChanged: _performSearch,
              decoration: InputDecoration(
                hintText: '  ',
                prefixIcon: const Icon(Icons.search, color: Colors.grey),
                suffixIcon: _searchController.text.isNotEmpty
                    ? IconButton(
                        icon: const Icon(Icons.clear, color: Colors.grey),
                        onPressed: () {
                          _searchController.clear();
                          _performSearch('');
                        },
                      )
                    : null,
                border: InputBorder.none,
                contentPadding: const EdgeInsets.symmetric(
                  horizontal: 16,
                  vertical: 16,
                ),
              ),
            ),
          ),
          
          //      ()
          Expanded(
            child: _isLoading
                ? const Center(
                    child: CircularProgressIndicator(), //   
                  )
                : _searchResults.isEmpty
                    ? _buildEmptyState() //   
                    : Column(
                        children: [
                          //    ()
                          if (_searchResults.isNotEmpty)
                            Container(
                              width: double.infinity,
                              padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
                              color: Colors.blue[50],
                              child: Text(
                                ' ${_searchResults.length}  ',
                                style: TextStyle(
                                  fontSize: 14,
                                  color: Colors.blue[700],
                                  fontWeight: FontWeight.w500,
                                ),
                              ),
                            ),
                          //    
                          Expanded(
                            child: ListView.builder(
                              itemCount: _searchResults.length,
                              itemBuilder: (context, index) {
                                final location = _searchResults[index];
                                return _buildLocationTile(location);
                              },
                            ),
                          ),
                        ],
                      ),
          ),
        ],
      ),
    );
  }

  ///      
  Widget _buildEmptyState() {
    return Center(
      child: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          Icon(
            Icons.search,
            size: 64,
            color: Colors.grey[400],
          ),
          const SizedBox(height: 16),
          Text(
            _searchController.text.isEmpty
                ? '   \n: "", " ", ""'
                : '   \n  ',
            style: TextStyle(
              fontSize: 16,
              color: Colors.grey[600],
            ),
            textAlign: TextAlign.center,
          ),
        ],
      ),
    );
  }

  ///      
  Widget _buildErrorState(String errorMessage) {
    return Center(
      child: Padding(
        padding: const EdgeInsets.all(16),
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Icon(
              Icons.error_outline,
              size: 64,
              color: Colors.red[400],
            ),
            const SizedBox(height: 16),
            Text(
              errorMessage,
              style: TextStyle(
                fontSize: 14,
                color: Colors.grey[600],
              ),
              textAlign: TextAlign.center,
            ),
            if (errorMessage.contains(' ') || errorMessage.contains('API ')) ...[
              const SizedBox(height: 16),
              Container(
                padding: const EdgeInsets.all(12),
                decoration: BoxDecoration(
                  color: Colors.orange[50],
                  borderRadius: BorderRadius.circular(8),
                  border: Border.all(color: Colors.orange[200]!),
                ),
                child: Column(
                  children: [
                    Text(
                      '  API  ',
                      style: TextStyle(
                        fontSize: 14,
                        color: Colors.orange[800],
                        fontWeight: FontWeight.w600,
                      ),
                    ),
                    const SizedBox(height: 4),
                    Text(
                      '  NAVER_API_SETUP.md\n   API ',
                      style: TextStyle(
                        fontSize: 12,
                        color: Colors.orange[700],
                      ),
                      textAlign: TextAlign.center,
                    ),
                  ],
                ),
              ),
            ]
          ],
        ),
      ),
    );
  }

  Widget _buildLocationTile(LocationResult location) {
    return Container(
      margin: const EdgeInsets.symmetric(horizontal: 16, vertical: 4),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(12),
        boxShadow: [
          BoxShadow(
            color: Colors.black.withValues(alpha: 0.05),
            blurRadius: 5,
            offset: const Offset(0, 1),
          ),
        ],
      ),
      child: ListTile(
        contentPadding: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
        leading: Container(
          width: 40,
          height: 40,
          decoration: BoxDecoration(
            color: Theme.of(context).primaryColor.withValues(alpha: 0.1),
            shape: BoxShape.circle,
          ),
          child: Icon(
            Icons.location_on,
            color: Theme.of(context).primaryColor,
            size: 20,
          ),
        ),
        title: Text(
          location.name,
          style: const TextStyle(
            fontSize: 16,
            fontWeight: FontWeight.w600,
          ),
        ),
        subtitle: Text(
          location.country,
          style: TextStyle(
            fontSize: 14,
            color: Colors.grey[600],
          ),
        ),
        trailing: Icon(
          Icons.add,
          color: Theme.of(context).primaryColor,
        ),
        onTap: () => _addToFavorites(location),
      ),
    );
  }

  void _addToFavorites(LocationResult location) async {
    //  
    context.read<FavoritesBloc>().add(
      AddFavoriteEvent(
        name: location.name,
        country: location.country,
        latitude: location.latitude,
        longitude: location.longitude,
      ),
    );
    
    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(
        content: Text('${location.name}()  '),
        backgroundColor: Theme.of(context).primaryColor,
        behavior: SnackBarBehavior.floating,
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(8),
        ),
      ),
    );
    
    //     
    await Future.delayed(const Duration(milliseconds: 1500));
    if (mounted) {
      context.pop();
    }
  }
}

class LocationResult {
  final String name;
  final String country;
  final double latitude;
  final double longitude;

  LocationResult({
    required this.name,
    required this.country,
    required this.latitude,
    required this.longitude,
  });
}