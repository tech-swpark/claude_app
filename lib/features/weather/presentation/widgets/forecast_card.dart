import 'package:flutter/material.dart';
import '../../../../core/constants/app_colors.dart';
import '../../../../core/constants/app_sizes.dart';
import '../../../../core/constants/app_strings.dart';
import '../../../../core/theme/app_text_styles.dart';
import '../../domain/entities/weather_forecast.dart';
import 'weather_icon.dart';

class ForecastCard extends StatelessWidget {
  final List<WeatherForecast> forecast;

  const ForecastCard({
    super.key,
    required this.forecast,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      margin: const EdgeInsets.symmetric(horizontal: AppSizes.paddingM),
      decoration: BoxDecoration(
        gradient: LinearGradient(
          begin: Alignment.topLeft,
          end: Alignment.bottomRight,
          colors: [
            AppColors.primary.withValues(alpha: 0.05),
            AppColors.primaryLight.withValues(alpha: 0.1),
          ],
        ),
        borderRadius: BorderRadius.circular(AppSizes.radiusL),
        boxShadow: [
          BoxShadow(
            color: AppColors.primary.withValues(alpha: 0.1),
            blurRadius: 20,
            offset: const Offset(0, 8),
          ),
        ],
        border: Border.all(
          color: AppColors.primary.withValues(alpha: 0.1),
          width: 1,
        ),
      ),
      child: Padding(
        padding: const EdgeInsets.all(AppSizes.paddingL),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Row(
              children: [
                Container(
                  padding: const EdgeInsets.all(AppSizes.paddingS),
                  decoration: BoxDecoration(
                    gradient: LinearGradient(
                      colors: [AppColors.secondary, AppColors.secondaryLight],
                    ),
                    borderRadius: BorderRadius.circular(AppSizes.radiusS),
                  ),
                  child: const Icon(
                    Icons.calendar_today,
                    color: AppColors.white,
                    size: 20,
                  ),
                ),
                const SizedBox(width: AppSizes.spaceM),
                Text(
                  AppStrings.weatherForecast,
                  style: AppTextStyles.titleMedium.copyWith(
                    fontWeight: FontWeight.w600,
                  ),
                ),
              ],
            ),
            const SizedBox(height: AppSizes.spaceL),
            SizedBox(
              height: 180,
              child: ListView.separated(
                scrollDirection: Axis.horizontal,
                padding: const EdgeInsets.symmetric(horizontal: AppSizes.paddingXS),
                itemCount: forecast.length,
                separatorBuilder: (context, index) => const SizedBox(
                  width: AppSizes.spaceM,
                ),
                itemBuilder: (context, index) {
                  final item = forecast[index];
                  final isToday = index == 0;
                  return _buildForecastItem(item, isToday);
                },
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildForecastItem(WeatherForecast forecast, bool isToday) {
    final iconColor = _getWeatherColor(forecast.condition);
    
    return Container(
      width: 100,
      decoration: BoxDecoration(
        gradient: isToday 
            ? LinearGradient(
                begin: Alignment.topLeft,
                end: Alignment.bottomRight,
                colors: [
                  AppColors.primary.withValues(alpha: 0.8),
                  AppColors.primaryDark.withValues(alpha: 0.9),
                ],
              )
            : LinearGradient(
                begin: Alignment.topLeft,
                end: Alignment.bottomRight,
                colors: [
                  AppColors.white,
                  AppColors.grey50,
                ],
              ),
        borderRadius: BorderRadius.circular(AppSizes.radiusL),
        boxShadow: [
          BoxShadow(
            color: isToday 
                ? AppColors.primary.withValues(alpha: 0.3)
                : AppColors.grey300.withValues(alpha: 0.3),
            blurRadius: 12,
            offset: const Offset(0, 4),
          ),
        ],
        border: Border.all(
          color: isToday 
              ? AppColors.primaryLight.withValues(alpha: 0.3)
              : AppColors.grey200,
          width: 1,
        ),
      ),
      child: Padding(
        padding: const EdgeInsets.all(AppSizes.paddingM),
        child: Column(
          children: [
            // Date
            Expanded(
              flex: 1,
              child: Container(
                padding: const EdgeInsets.symmetric(
                  horizontal: 8,
                  vertical: 4,
                ),
                margin: const EdgeInsets.only(bottom: 4),
                decoration: BoxDecoration(
                  color: isToday 
                      ? AppColors.white.withValues(alpha: 0.2)
                      : AppColors.primary.withValues(alpha: 0.1),
                  borderRadius: BorderRadius.circular(6),
                ),
                child: Center(
                  child: Text(
                    _formatDate(forecast.date),
                    style: AppTextStyles.bodySmall.copyWith(
                      color: isToday 
                          ? AppColors.white
                          : AppColors.primary,
                      fontSize: 9,
                      fontWeight: FontWeight.w600,
                    ),
                    textAlign: TextAlign.center,
                    overflow: TextOverflow.ellipsis,
                    maxLines: 1,
                  ),
                ),
              ),
            ),
            // Weather Icon
            Expanded(
              flex: 2,
              child: Container(
                padding: const EdgeInsets.all(6),
                margin: const EdgeInsets.only(bottom: 4),
                decoration: BoxDecoration(
                  color: isToday 
                      ? AppColors.white.withValues(alpha: 0.2)
                      : iconColor.withValues(alpha: 0.1),
                  borderRadius: BorderRadius.circular(8),
                ),
                child: Center(
                  child: WeatherIcon(
                    condition: forecast.condition,
                    size: 28,
                    color: isToday ? AppColors.white : iconColor,
                  ),
                ),
              ),
            ),
            // Temperature
            Expanded(
              flex: 2,
              child: Column(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  Text(
                    '${forecast.maxTemperature.round()}°',
                    style: AppTextStyles.titleSmall.copyWith(
                      fontWeight: FontWeight.w700,
                      fontSize: 12,
                      color: isToday ? AppColors.white : AppColors.onSurface,
                    ),
                    overflow: TextOverflow.ellipsis,
                    maxLines: 1,
                  ),
                  Text(
                    '${forecast.minTemperature.round()}°',
                    style: AppTextStyles.bodySmall.copyWith(
                      color: isToday 
                          ? AppColors.white.withValues(alpha: 0.7)
                          : AppColors.onSurfaceVariant,
                      fontSize: 10,
                    ),
                    overflow: TextOverflow.ellipsis,
                    maxLines: 1,
                  ),
                ],
              ),
            ),
            // Description
            Expanded(
              flex: 1,
              child: Center(
                child: Text(
                  forecast.description,
                  style: AppTextStyles.bodySmall.copyWith(
                    color: isToday 
                        ? AppColors.white.withValues(alpha: 0.8)
                        : AppColors.onSurfaceVariant,
                    fontSize: 7,
                  ),
                  textAlign: TextAlign.center,
                  maxLines: 1,
                  overflow: TextOverflow.ellipsis,
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }

  Color _getWeatherColor(String condition) {
    switch (condition.toLowerCase()) {
      case 'sunny':
      case 'clear':
        return AppColors.sunny;
      case 'partly_cloudy':
      case 'partly_cloudy_day':
        return AppColors.cloudy;
      case 'cloudy':
      case 'overcast':
        return AppColors.cloudy;
      case 'rainy':
      case 'rain':
      case 'showers':
        return AppColors.rainy;
      case 'snowy':
      case 'snow':
        return AppColors.snowy;
      default:
        return AppColors.primary;
    }
  }

  String _formatDate(DateTime date) {
    final now = DateTime.now();
    final today = DateTime(now.year, now.month, now.day);
    final targetDate = DateTime(date.year, date.month, date.day);
    
    final difference = targetDate.difference(today).inDays;
    
    switch (difference) {
      case 0:
        return AppStrings.today;
      case 1:
        return AppStrings.tomorrow;
      default:
        return '${date.month}/${date.day}';
    }
  }
}