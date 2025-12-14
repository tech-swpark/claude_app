import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import '../providers/favorites_providers.dart';
import '../widgets/favorite_item_card.dart';
import '../widgets/add_location_dialog.dart';
import '../../domain/entities/favorite_location.dart';
import '../../../../core/constants/app_sizes.dart';
import '../../../../core/constants/app_colors.dart';

///  Riverpod   
/// 
/// ** :**
/// -    
/// -   
/// -  /
/// -   
/// -   
/// 
/// ** :**
/// -    
/// -   
/// -  dispose    
class FavoritesPageRiverpod extends ConsumerStatefulWidget {
  const FavoritesPageRiverpod({super.key});

  @override
  ConsumerState<FavoritesPageRiverpod> createState() => _FavoritesPageRiverpodState();
}

class _FavoritesPageRiverpodState extends ConsumerState<FavoritesPageRiverpod> {
  final TextEditingController _searchController = TextEditingController();
  final FocusNode _searchFocusNode = FocusNode();

  @override
  void initState() {
    super.initState();
    
    //        
    WidgetsBinding.instance.addPostFrameCallback((_) {
      ref.read(favoritesListProvider.notifier).refreshFavorites();
    });
  }

  @override
  void dispose() {
    //       
    _searchController.dispose();
    _searchFocusNode.dispose();
    super.dispose();
  }

  ///    
  void _onSearchChanged(String query) {
    ref.read(favoritesSearchProvider.notifier).setSearchQuery(query);
  }

  ///     
  void _showAddLocationDialog() {
    showDialog<void>(
      context: context,
      barrierDismissible: true,
      builder: (context) => AddLocationDialog(
        onAdd: (name, country, latitude, longitude) async {
          final success = await ref.read(favoritesListProvider.notifier).addFavorite(
            name: name,
            country: country,
            latitude: latitude,
            longitude: longitude,
          );

          if (mounted) {
            if (success) {
              _showSnackbar('  .', Colors.green);
            } else {
              _showSnackbar('   .', Colors.red);
            }
          }
        },
      ),
    );
  }

  ///     
  void _showDeleteConfirmDialog(int id, String locationName) {
    showDialog<void>(
      context: context,
      builder: (context) => AlertDialog(
        title: const Text('  '),
        content: Text('\'$locationName\'()  ?'),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(context),
            child: const Text(''),
          ),
          TextButton(
            onPressed: () async {
              Navigator.pop(context);
              final success = await ref.read(favoritesListProvider.notifier).removeFavorite(id);
              
              if (mounted) {
                if (success) {
                  _showSnackbar('  .', Colors.green);
                } else {
                  _showSnackbar('  .', Colors.red);
                }
              }
            },
            style: TextButton.styleFrom(foregroundColor: Colors.red),
            child: const Text(''),
          ),
        ],
      ),
    );
  }

  ///   
  void _showSnackbar(String message, Color backgroundColor) {
    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(
        content: Text(message),
        backgroundColor: backgroundColor,
        duration: const Duration(seconds: 2),
        behavior: SnackBarBehavior.floating,
        margin: const EdgeInsets.all(AppSizes.paddingM),
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(AppSizes.radiusM),
        ),
      ),
    );
  }

  ///   
  Future<void> _refreshFavorites() async {
    await ref.read(favoritesListProvider.notifier).refreshFavorites();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.background,
      body: RefreshIndicator(
        onRefresh: _refreshFavorites,
        color: AppColors.primary,
        child: CustomScrollView(
          physics: const AlwaysScrollableScrollPhysics(),
          slivers: [
            //   
            _buildSliverAppBar(),
            
            //    
            SliverToBoxAdapter(
              child: _buildStatsSection(),
            ),
            
            //   
            SliverToBoxAdapter(
              child: _buildSearchSection(),
            ),
            
            //   
            _buildFavoritesList(),
          ],
        ),
      ),
      
      //    
      floatingActionButton: FloatingActionButton.extended(
        onPressed: _showAddLocationDialog,
        backgroundColor: AppColors.primary,
        foregroundColor: Colors.white,
        icon: const Icon(Icons.add_location),
        label: const Text(' '),
      ),
    );
  }

  ///    
  Widget _buildSliverAppBar() {
    return SliverAppBar(
      expandedHeight: 100.0,
      floating: false,
      pinned: true,
      backgroundColor: AppColors.primary,
      foregroundColor: Colors.white,
      flexibleSpace: const FlexibleSpaceBar(
        title: Text(
          ' ',
          style: TextStyle(
            fontSize: 20,
            fontWeight: FontWeight.bold,
            color: Colors.white,
          ),
        ),
        centerTitle: true,
      ),
      actions: [
        //    
        Consumer(
          builder: (context, ref, child) {
            final stats = ref.watch(favoritesStatsProvider);
            
            return PopupMenuButton<String>(
              icon: const Icon(Icons.more_vert),
              onSelected: (value) {
                if (value == 'clear_all') {
                  _showClearAllConfirmDialog();
                }
              },
              itemBuilder: (context) => [
                PopupMenuItem<String>(
                  value: 'clear_all',
                  enabled: stats.totalCount > 0,
                  child: const Row(
                    children: [
                      Icon(Icons.clear_all, color: Colors.red),
                      SizedBox(width: 8),
                      Text(' '),
                    ],
                  ),
                ),
              ],
            );
          },
        ),
      ],
    );
  }

  ///    
  Widget _buildStatsSection() {
    return Consumer(
      builder: (context, ref, child) {
        final stats = ref.watch(favoritesStatsProvider);
        
        if (stats.isEmpty) {
          return const SizedBox.shrink();
        }
        
        return Container(
          margin: const EdgeInsets.all(AppSizes.paddingM),
          padding: const EdgeInsets.all(AppSizes.paddingM),
          decoration: BoxDecoration(
            color: Colors.white,
            borderRadius: BorderRadius.circular(AppSizes.radiusL),
            boxShadow: [
              BoxShadow(
                color: Colors.black.withOpacity(0.05),
                blurRadius: 10,
                offset: const Offset(0, 2),
              ),
            ],
          ),
          child: Row(
            children: [
              //  
              Expanded(
                child: _buildStatItem(
                  icon: Icons.location_on,
                  title: ' ',
                  value: '${stats.totalCount}',
                  color: AppColors.primary,
                ),
              ),
              
              // 
              Container(
                width: 1,
                height: 40,
                color: Colors.grey.withOpacity(0.3),
              ),
              
              //    
              Expanded(
                child: _buildStatItem(
                  icon: Icons.cloud,
                  title: ' ',
                  value: '${stats.weatherCoveragePercentage}%',
                  color: stats.weatherCoveragePercentage > 50 
                    ? Colors.green 
                    : Colors.orange,
                ),
              ),
            ],
          ),
        );
      },
    );
  }

  ///    
  Widget _buildStatItem({
    required IconData icon,
    required String title,
    required String value,
    required Color color,
  }) {
    return Column(
      children: [
        Icon(icon, color: color, size: 24),
        const SizedBox(height: 4),
        Text(
          title,
          style: TextStyle(
            fontSize: 12,
            color: Colors.grey[600],
          ),
        ),
        const SizedBox(height: 2),
        Text(
          value,
          style: TextStyle(
            fontSize: 16,
            fontWeight: FontWeight.bold,
            color: color,
          ),
        ),
      ],
    );
  }

  ///   
  Widget _buildSearchSection() {
    return Padding(
      padding: const EdgeInsets.symmetric(
        horizontal: AppSizes.paddingM,
        vertical: AppSizes.paddingS,
      ),
      child: TextField(
        controller: _searchController,
        focusNode: _searchFocusNode,
        decoration: InputDecoration(
          hintText: '  ...',
          prefixIcon: const Icon(Icons.search),
          suffixIcon: Consumer(
            builder: (context, ref, child) {
              final searchQuery = ref.watch(favoritesSearchProvider);
              
              if (searchQuery.isEmpty) {
                return const SizedBox.shrink();
              }
              
              return IconButton(
                onPressed: () {
                  _searchController.clear();
                  ref.read(favoritesSearchProvider.notifier).clearSearch();
                  _searchFocusNode.unfocus();
                },
                icon: const Icon(Icons.clear),
              );
            },
          ),
          border: OutlineInputBorder(
            borderRadius: BorderRadius.circular(AppSizes.radiusM),
          ),
          filled: true,
          fillColor: Colors.white,
        ),
        onChanged: _onSearchChanged,
      ),
    );
  }

  ///   
  Widget _buildFavoritesList() {
    return Consumer(
      builder: (context, ref, child) {
        final favoritesAsync = ref.watch(favoritesListProvider);
        final filteredFavorites = ref.watch(filteredFavoritesProvider);
        
        return favoritesAsync.when(
          //   
          data: (favorites) {
            if (favorites.isEmpty) {
              return _buildEmptyState();
            }
            
            if (filteredFavorites.isEmpty) {
              return _buildNoSearchResults();
            }
            
            return SliverList(
              delegate: SliverChildBuilderDelegate(
                (context, index) {
                  final favorite = filteredFavorites[index];
                  
                  return Padding(
                    padding: EdgeInsets.fromLTRB(
                      AppSizes.paddingM,
                      index == 0 ? AppSizes.paddingM : AppSizes.paddingS,
                      AppSizes.paddingM,
                      index == filteredFavorites.length - 1 
                        ? 100  // FAB  
                        : AppSizes.paddingS,
                    ),
                    child: FavoriteItemCard(
                      favorite: favorite,
                      onTap: () {
                        //      
                        _navigateToWeatherPage(favorite);
                      },
                      onRemove: () {
                        _showDeleteConfirmDialog(favorite.id, favorite.displayName);
                      },
                    ),
                  );
                },
                childCount: filteredFavorites.length,
              ),
            );
          },
          
          //   
          loading: () => _buildLoadingState(),
          
          //   
          error: (error, stackTrace) => _buildErrorState(error.toString()),
        );
      },
    );
  }

  ///    
  Widget _buildEmptyState() {
    return SliverFillRemaining(
      hasScrollBody: false,
      child: Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Icon(
              Icons.star_border,
              size: 80,
              color: Colors.grey[400],
            ),
            const SizedBox(height: AppSizes.spaceL),
            Text(
              '  ',
              style: TextStyle(
                fontSize: 18,
                fontWeight: FontWeight.w600,
                color: Colors.grey[600],
              ),
            ),
            const SizedBox(height: AppSizes.spaceM),
            Text(
              '  \n ',
              textAlign: TextAlign.center,
              style: TextStyle(
                fontSize: 14,
                color: Colors.grey[500],
                height: 1.4,
              ),
            ),
            const SizedBox(height: AppSizes.spaceL),
            ElevatedButton.icon(
              onPressed: _showAddLocationDialog,
              icon: const Icon(Icons.add_location),
              label: const Text('  '),
              style: ElevatedButton.styleFrom(
                backgroundColor: AppColors.primary,
                foregroundColor: Colors.white,
                padding: const EdgeInsets.symmetric(
                  horizontal: 24,
                  vertical: 12,
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }

  ///     
  Widget _buildNoSearchResults() {
    return SliverFillRemaining(
      hasScrollBody: false,
      child: Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Icon(
              Icons.search_off,
              size: 60,
              color: Colors.grey[400],
            ),
            const SizedBox(height: AppSizes.spaceM),
            Text(
              '  ',
              style: TextStyle(
                fontSize: 16,
                fontWeight: FontWeight.w600,
                color: Colors.grey[600],
              ),
            ),
            const SizedBox(height: AppSizes.spaceS),
            Consumer(
              builder: (context, ref, child) {
                final searchQuery = ref.watch(favoritesSearchProvider);
                return Text(
                  '\'$searchQuery\'     ',
                  textAlign: TextAlign.center,
                  style: TextStyle(
                    fontSize: 14,
                    color: Colors.grey[500],
                  ),
                );
              },
            ),
          ],
        ),
      ),
    );
  }

  ///    
  Widget _buildLoadingState() {
    return const SliverFillRemaining(
      hasScrollBody: false,
      child: Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            CircularProgressIndicator(),
            SizedBox(height: AppSizes.spaceM),
            Text(
              '  ...',
              style: TextStyle(
                fontSize: 14,
                color: Colors.grey,
              ),
            ),
          ],
        ),
      ),
    );
  }

  ///    
  Widget _buildErrorState(String error) {
    return SliverFillRemaining(
      hasScrollBody: false,
      child: Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Icon(
              Icons.error_outline,
              size: 60,
              color: Colors.red[400],
            ),
            const SizedBox(height: AppSizes.spaceM),
            const Text(
              '   ',
              style: TextStyle(
                fontSize: 16,
                fontWeight: FontWeight.w600,
                color: Colors.red,
              ),
            ),
            const SizedBox(height: AppSizes.spaceS),
            Text(
              error,
              textAlign: TextAlign.center,
              style: const TextStyle(
                fontSize: 12,
                color: Colors.grey,
              ),
            ),
            const SizedBox(height: AppSizes.spaceL),
            ElevatedButton(
              onPressed: _refreshFavorites,
              child: const Text(' '),
            ),
          ],
        ),
      ),
    );
  }

  ///     
  void _showClearAllConfirmDialog() {
    showDialog<void>(
      context: context,
      builder: (context) => AlertDialog(
        title: const Text('  '),
        content: const Text('  ?\n    .'),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(context),
            child: const Text(''),
          ),
          TextButton(
            onPressed: () async {
              Navigator.pop(context);
              final success = await ref.read(favoritesListProvider.notifier).clearAllFavorites();
              
              if (mounted) {
                if (success) {
                  _showSnackbar('   .', Colors.green);
                } else {
                  _showSnackbar('  .', Colors.red);
                }
              }
            },
            style: TextButton.styleFrom(foregroundColor: Colors.red),
            child: const Text(' '),
          ),
        ],
      ),
    );
  }

  ///    
  void _navigateToWeatherPage(FavoriteLocation favorite) {
    // TODO:     
    // : context.go('/weather?lat=${favorite.latitude}&lon=${favorite.longitude}');
    _showSnackbar('${favorite.displayName}    ( )', Colors.blue);
  }
}