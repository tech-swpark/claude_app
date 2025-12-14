import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';

import '../../../../core/constants/app_colors.dart';
import '../../../../core/constants/app_sizes.dart';
import '../../../../core/constants/app_strings.dart';
import '../../../../core/theme/app_text_styles.dart';
import '../providers/weather_providers.dart';
import '../widgets/forecast_card.dart';
import '../widgets/weather_details_card.dart';
import '../widgets/weather_icon.dart';

/// 날씨 정보를 표시하는 메인 페이지 (새 버전) - Riverpod 기반
/// 
/// 주요 기능:
/// - 현재 위치 기반 날씨 정보 표시 (GPS 좌표 활용)
/// - Riverpod을 통한 상태 관리 및 데이터 로딩
/// - 스크롤 기반 UI 애니메이션 (헤더 축소/확장)
/// - Pull-to-refresh를 통한 데이터 새로고침
/// - 날씨 상세 정보 및 5일 예보 표시
/// - 즐겨찾기 페이지로의 내비게이션
/// - 날씨 상태에 따른 동적 UI 변화
class WeatherPageNew extends ConsumerStatefulWidget {
  const WeatherPageNew({super.key});

  @override
  ConsumerState<WeatherPageNew> createState() => _WeatherPageNewState();
}

///  WeatherPageNew   
class _WeatherPageNewState extends ConsumerState<WeatherPageNew> {
  //     
  late ScrollController _scrollController;
  
  //     ( )
  double _scrollOffset = 0.0;

  ///   
  @override
  void initState() {
    super.initState();
    
    //    
    _scrollController = ScrollController();
    _scrollController.addListener(_onScroll);
    
    //          ( API)
    WidgetsBinding.instance.addPostFrameCallback((_) {
      ref.read(currentWeatherProvider.notifier).loadCurrentLocationWeather();
    });
  }

  ///     ( )
  @override
  void dispose() {
    _scrollController.removeListener(_onScroll);
    _scrollController.dispose();
    super.dispose();
  }

  ///     (  )
  void _onScroll() {
    setState(() {
      _scrollOffset = _scrollController.offset;
    });
  }

  ///   UI  
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Consumer(
        builder: (context, ref, child) {
          final weatherState = ref.watch(currentWeatherProvider);
          final forecastState = ref.watch(weatherForecastNotifierProvider);
          
          return weatherState.when(
            //    -  
            loading: () => Container(
              decoration: const BoxDecoration(
                gradient: LinearGradient(
                  begin: Alignment.topCenter,
                  end: Alignment.bottomCenter,
                  colors: AppColors.skyGradient,
                ),
              ),
              child: const Center(
                child: CircularProgressIndicator(
                  color: AppColors.white,
                ),
              ),
            ),
            
            //    -     
            error: (error, stackTrace) => Container(
              decoration: const BoxDecoration(
                gradient: LinearGradient(
                  begin: Alignment.topCenter,
                  end: Alignment.bottomCenter,
                  colors: AppColors.skyGradient,
                ),
              ),
              child: Center(
                child: Padding(
                  padding: const EdgeInsets.all(AppSizes.spaceL),
                  child: Column(
                    mainAxisAlignment: MainAxisAlignment.center,
                    children: [
                      const Icon(
                        Icons.cloud_off_rounded,
                        size: 80,
                        color: AppColors.white,
                      ),
                      const SizedBox(height: AppSizes.spaceL),
                      Text(
                        '    ',
                        style: AppTextStyles.headlineMedium.copyWith(
                          color: AppColors.white,
                          fontWeight: FontWeight.bold,
                        ),
                        textAlign: TextAlign.center,
                      ),
                      const SizedBox(height: AppSizes.spaceM),
                      Text(
                        error.toString(),
                        style: AppTextStyles.bodyMedium.copyWith(
                          color: AppColors.white.withValues(alpha: 0.9),
                        ),
                        textAlign: TextAlign.center,
                      ),
                      const SizedBox(height: AppSizes.spaceL),
                      ElevatedButton.icon(
                        onPressed: () {
                          //       
                          ref.read(currentWeatherProvider.notifier).loadCurrentLocationWeather();
                        },
                        style: ElevatedButton.styleFrom(
                          backgroundColor: AppColors.white,
                          foregroundColor: AppColors.primary,
                          padding: const EdgeInsets.symmetric(
                            horizontal: AppSizes.spaceL,
                            vertical: AppSizes.spaceM,
                          ),
                        ),
                        icon: const Icon(Icons.refresh),
                        label: const Text(' '),
                      ),
                    ],
                  ),
                ),
              ),
            ),
            
            //    -   
            data: (weather) {
              if (weather == null) {
                return Container(
                  decoration: const BoxDecoration(
                    gradient: LinearGradient(
                      begin: Alignment.topCenter,
                      end: Alignment.bottomCenter,
                      colors: AppColors.skyGradient,
                    ),
                  ),
                  child: const Center(
                    child: CircularProgressIndicator(
                      color: AppColors.white,
                    ),
                  ),
                );
              }

              //    
              final forecast = forecastState.valueOrNull ?? [];

              //     (0.0 ~ 1.0)
              final maxScrollExtent = 300.0;
              final scrollProgress = (_scrollOffset / maxScrollExtent).clamp(0.0, 1.0);

              return RefreshIndicator(
                //    
                onRefresh: () async {
                  await ref.read(currentWeatherProvider.notifier).refreshWeather();
                  await ref.read(weatherForecastNotifierProvider.notifier).refreshForecast();
                },
                child: Stack(
                  children: [
                    //     (  )
                    Container(
                      decoration: BoxDecoration(
                        gradient: LinearGradient(
                          begin: Alignment.topCenter,
                          end: Alignment.bottomCenter,
                          colors: [
                            AppColors.skyGradient[0],
                            AppColors.skyGradient[1].withValues(alpha: 1.0 - scrollProgress * 0.3),
                          ],
                        ),
                      ),
                    ),
                    //    
                    CustomScrollView(
                      controller: _scrollController,
                      slivers: [
                        //     (   )
                        SliverToBoxAdapter(
                          child: Container(
                            height: 400 - (scrollProgress * 30),     
                            decoration: BoxDecoration(
                              gradient: LinearGradient(
                                begin: Alignment.topCenter,
                                end: Alignment.bottomCenter,
                                colors: [
                                  Colors.transparent,
                                  Colors.black.withValues(alpha: scrollProgress * 0.1),
                                ],
                              ),
                            ),
                            child: SafeArea(
                              child: Column(
                                children: [
                                  //      
                                  Expanded(
                                    flex: 15,
                                    child: Center(
                                      child: Padding(
                                        padding: const EdgeInsets.symmetric(horizontal: AppSizes.paddingL),
                                        child: Row(
                                          mainAxisAlignment: MainAxisAlignment.spaceBetween,
                                          children: [
                                            //  
                                            IconButton(
                                              icon: Container(
                                                padding: const EdgeInsets.all(8),
                                                decoration: BoxDecoration(
                                                  color: AppColors.white.withValues(alpha: 0.1),
                                                  borderRadius: BorderRadius.circular(12),
                                                  border: Border.all(
                                                    color: AppColors.white.withValues(alpha: 0.2),
                                                    width: 1,
                                                  ),
                                                ),
                                                child: const Icon(
                                                  Icons.favorite_outline,
                                                  color: AppColors.white,
                                                  size: 20,
                                                ),
                                              ),
                                              onPressed: () {
                                                context.push('/favorites');
                                              },
                                            ),
                                            Expanded(
                                              child: Center(
                                                child: Text(
                                                  weather.location,
                                                  style: AppTextStyles.titleLarge.copyWith(
                                                    color: AppColors.white,
                                                    fontWeight: FontWeight.w600,
                                                    fontSize: 22 - (scrollProgress * 3),
                                                  ),
                                                  overflow: TextOverflow.ellipsis,
                                                  maxLines: 1,
                                                ),
                                              ),
                                            ),
                                            //  
                                            IconButton(
                                              icon: weatherState.isLoading
                                                  ? const SizedBox(
                                                      width: 20,
                                                      height: 20,
                                                      child: CircularProgressIndicator(
                                                        color: AppColors.white,
                                                        strokeWidth: 2,
                                                      ),
                                                    )
                                                  : Container(
                                                      padding: const EdgeInsets.all(8),
                                                      decoration: BoxDecoration(
                                                        color: AppColors.white.withValues(alpha: 0.1),
                                                        borderRadius: BorderRadius.circular(12),
                                                        border: Border.all(
                                                          color: AppColors.white.withValues(alpha: 0.2),
                                                          width: 1,
                                                        ),
                                                      ),
                                                      child: const Icon(
                                                        Icons.refresh,
                                                        color: AppColors.white,
                                                        size: 20,
                                                      ),
                                                    ),
                                              onPressed: () {
                                                ref.read(currentWeatherProvider.notifier).refreshWeather();
                                              },
                                            ),
                                          ],
                                        ),
                                      ),
                                    ),
                                  ),
                                  //    (   )
                                  Expanded(
                                    flex: 22,
                                    child: Center(
                                      child: Transform.scale(
                                        scale: 1.0 - (scrollProgress * 0.3),
                                        child: WeatherIcon(
                                          condition: weather.condition,
                                          size: AppSizes.weatherIconSize,
                                          color: AppColors.white,
                                        ),
                                      ),
                                    ),
                                  ),
                                  //    ( ,    )
                                  Expanded(
                                    flex: 25,
                                    child: Center(
                                      child: Transform.scale(
                                        scale: 1.0 - (scrollProgress * 0.2),
                                        child: FittedBox(
                                          fit: BoxFit.scaleDown,
                                          child: Text(
                                            '${weather.temperature.round()}${AppStrings.celsius}',
                                            style: AppTextStyles.temperature.copyWith(
                                              color: AppColors.white,
                                              fontSize: 64 - (scrollProgress * 16),
                                            ),
                                          ),
                                        ),
                                      ),
                                    ),
                                  ),
                                  //       
                                  Expanded(
                                    flex: 12,
                                    child: Center(
                                      child: Column(
                                        mainAxisSize: MainAxisSize.min,
                                        children: [
                                          //     (   )
                                          Opacity(
                                            opacity: 1.0 - scrollProgress,
                                            child: Text(
                                              weather.description,
                                              style: AppTextStyles.weatherCondition.copyWith(
                                                color: AppColors.white,
                                                fontSize: 14,
                                              ),
                                              overflow: TextOverflow.ellipsis,
                                              maxLines: 1,
                                              textAlign: TextAlign.center,
                                            ),
                                          ),
                                          const SizedBox(height: 2),
                                          //     (   )
                                          Opacity(
                                            opacity: 1.0 - scrollProgress,
                                            child: Text(
                                              ' : ${_formatTime(weather.lastUpdated)}',
                                              style: AppTextStyles.bodySmall.copyWith(
                                                color: AppColors.white.withValues(alpha: 0.8),
                                                fontSize: 10,
                                              ),
                                              overflow: TextOverflow.ellipsis,
                                              maxLines: 1,
                                              textAlign: TextAlign.center,
                                            ),
                                          ),
                                        ],
                                      ),
                                    ),
                                  ),
                                ],
                              ),
                            ),
                          ),
                        ),
                        //    (  & )
                        SliverToBoxAdapter(
                          child: Column(
                            children: [
                              const SizedBox(height: AppSizes.spaceL),
                              //      (, ,  )
                              WeatherDetailsCard(weather: weather),
                              const SizedBox(height: AppSizes.spaceL),
                              //  5   
                              Container(
                                decoration: BoxDecoration(
                                  color: AppColors.background,
                                  borderRadius: BorderRadius.vertical(
                                    top: Radius.circular(AppSizes.radiusXL * (1.0 - scrollProgress * 0.5)),
                                  ),
                                ),
                                child: Column(
                                  children: [
                                    const SizedBox(height: AppSizes.spaceL),
                                    ForecastCard(forecast: forecast),
                                    const SizedBox(height: AppSizes.spaceXXL),
                                  ],
                                ),
                              ),
                            ],
                          ),
                        ),
                      ],
                    ),
                    //     ( 70%   )
                    if (scrollProgress > 0.7)
                      Positioned(
                        top: 0,
                        left: 0,
                        right: 0,
                        child: Container(
                          height: MediaQuery.of(context).padding.top + 60,
                          decoration: BoxDecoration(
                            color: AppColors.primary.withValues(alpha: 0.9),
                            boxShadow: [
                              BoxShadow(
                                color: Colors.black.withValues(alpha: 0.1),
                                blurRadius: 10,
                                offset: const Offset(0, 2),
                              ),
                            ],
                          ),
                          child: SafeArea(
                            child: Padding(
                              padding: const EdgeInsets.symmetric(horizontal: AppSizes.paddingL),
                              child: Row(
                                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                                children: [
                                  Expanded(
                                    child: Row(
                                      children: [
                                        WeatherIcon(
                                          condition: weather.condition,
                                          size: 24,
                                          color: AppColors.white,
                                        ),
                                        const SizedBox(width: AppSizes.spaceS),
                                        Expanded(
                                          child: Column(
                                            mainAxisAlignment: MainAxisAlignment.center,
                                            crossAxisAlignment: CrossAxisAlignment.start,
                                            mainAxisSize: MainAxisSize.min,
                                            children: [
                                              Flexible(
                                                child: Text(
                                                  weather.location,
                                                  style: AppTextStyles.titleSmall.copyWith(
                                                    color: AppColors.white,
                                                    fontWeight: FontWeight.w600,
                                                    fontSize: 14,
                                                  ),
                                                  overflow: TextOverflow.ellipsis,
                                                  maxLines: 1,
                                                ),
                                              ),
                                              Flexible(
                                                child: Text(
                                                  weather.description,
                                                  style: AppTextStyles.bodySmall.copyWith(
                                                    color: AppColors.white.withValues(alpha: 0.8),
                                                    fontSize: 10,
                                                  ),
                                                  overflow: TextOverflow.ellipsis,
                                                  maxLines: 1,
                                                ),
                                              ),
                                            ],
                                          ),
                                        ),
                                      ],
                                    ),
                                  ),
                                  Text(
                                    '${weather.temperature.round()}°',
                                    style: AppTextStyles.titleLarge.copyWith(
                                      color: AppColors.white,
                                      fontWeight: FontWeight.w600,
                                      fontSize: 18,
                                    ),
                                  ),
                                ],
                              ),
                            ),
                          ),
                        ),
                      ),
                  ],
                ),
              );
            },
          );
        },
      ),
    );
  }

  /// 시간 포맷팅 헬퍼 메서드
  /// DateTime을 HH:MM 형식의 문자열로 변환
  /// [dateTime] 포맷팅할 날짜/시간 객체
  /// 반환값: "14:30" 형식의 시간 문자열
  String _formatTime(DateTime dateTime) {
    final hour = dateTime.hour.toString().padLeft(2, '0');
    final minute = dateTime.minute.toString().padLeft(2, '0');
    return '$hour:$minute';
  }
}