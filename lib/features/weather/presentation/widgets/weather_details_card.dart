import 'package:flutter/material.dart';

import '../../../../core/constants/app_colors.dart';
import '../../../../core/constants/app_sizes.dart';
import '../../../../core/constants/app_strings.dart';
import '../../../../core/theme/app_text_styles.dart';
import '../../domain/entities/weather.dart';

///     
/// 
/// :
/// - , , , , UV,  
/// - /   
/// -    
/// -     
class WeatherDetailsCard extends StatelessWidget {
  ///  
  final Weather weather;

  const WeatherDetailsCard({
    super.key,
    required this.weather,
  });

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        //  
        Container(
          margin: const EdgeInsets.symmetric(horizontal: AppSizes.paddingM),
          child: Column(
            children: [
              //    
              Row(
                children: [
                  Expanded(
                    child: _buildModernCard(
                      Icons.water_drop_outlined,
                      AppStrings.humidity,
                      '${weather.humidity}%',
                      AppColors.white,
                    ),
                  ),
                  const SizedBox(width: AppSizes.spaceM),
                  Expanded(
                    child: _buildModernCard(
                      Icons.air,
                      AppStrings.windSpeed,
                      '${weather.windSpeed.toStringAsFixed(1)} km/h',
                      AppColors.white,
                    ),
                  ),
                ],
              ),
              const SizedBox(height: AppSizes.spaceM),
              //    
              Row(
                children: [
                  Expanded(
                    child: _buildModernCard(
                      Icons.compress,
                      AppStrings.pressure,
                      '${weather.pressure.toStringAsFixed(0)} hPa',
                      AppColors.white,
                    ),
                  ),
                  const SizedBox(width: AppSizes.spaceM),
                  Expanded(
                    child: _buildModernCard(
                      Icons.visibility_outlined,
                      AppStrings.visibility,
                      '${weather.visibility.toStringAsFixed(1)} km',
                      AppColors.white,
                    ),
                  ),
                ],
              ),
              const SizedBox(height: AppSizes.spaceM),
              //    
              Row(
                children: [
                  Expanded(
                    child: _buildModernCard(
                      Icons.wb_sunny_outlined,
                      AppStrings.uvIndex,
                      weather.uvIndex.toString(),
                      AppColors.white,
                    ),
                  ),
                  const SizedBox(width: AppSizes.spaceM),
                  Expanded(
                    child: _buildModernCard(
                      Icons.thermostat_outlined,
                      '',
                      '${(weather.temperature + 2).round()}°C',
                      AppColors.white,
                    ),
                  ),
                ],
              ),
            ],
          ),
        ),
        const SizedBox(height: AppSizes.spaceL),
        //  &  
        Container(
          margin: const EdgeInsets.symmetric(horizontal: AppSizes.paddingM),
          decoration: BoxDecoration(
            color: const Color(0xFF2D3748).withValues(alpha: 0.7),
            borderRadius: BorderRadius.circular(16),
            border: Border.all(
              color: const Color(0xFF4A5568).withValues(alpha: 0.5),
              width: 1,
            ),
            boxShadow: [
              BoxShadow(
                color: Colors.black.withValues(alpha: 0.15),
                blurRadius: 12,
                offset: const Offset(0, 4),
              ),
              BoxShadow(
                color: Colors.white.withValues(alpha: 0.05),
                blurRadius: 1,
                offset: const Offset(0, -1),
              ),
            ],
          ),
          child: Padding(
            padding: const EdgeInsets.all(AppSizes.paddingL),
            child: Column(
              children: [
            Row(
              children: [
                Container(
                  padding: const EdgeInsets.all(8),
                  decoration: BoxDecoration(
                    color: AppColors.white.withValues(alpha: 0.2),
                    borderRadius: BorderRadius.circular(10),
                  ),
                  child: const Icon(
                    Icons.wb_twilight,
                    color: AppColors.white,
                    size: 18,
                  ),
                ),
                const SizedBox(width: AppSizes.spaceM),
                Text(
                  ' & ',
                  style: AppTextStyles.titleMedium.copyWith(
                    color: AppColors.white,
                    fontWeight: FontWeight.w600,
                    fontSize: 16,
                    letterSpacing: 0.3,
                  ),
                ),
              ],
            ),
            const SizedBox(height: AppSizes.spaceM),
            Row(
              children: [
                Expanded(
                  child: _buildSunTimeColumn(
                    Icons.wb_sunny,
                    AppStrings.sunrise,
                    _formatTime(weather.sunrise),
                    true,
                  ),
                ),
                Container(
                  width: 1,
                  height: 60,
                  color: const Color(0xFF4A5568),
                ),
                Expanded(
                  child: _buildSunTimeColumn(
                    Icons.brightness_3,
                    AppStrings.sunset,
                    _formatTime(weather.sunset),
                    true,
                  ),
                ),
              ],
            ),
              ],
            ),
          ),
        ),
      ],
    );
  }

  Widget _buildModernCard(IconData icon, String label, String value, Color accentColor) {
    return Container(
      height: 90,
      decoration: BoxDecoration(
        color: const Color.fromARGB(255, 91, 91, 91).withValues(alpha: 0.2), 
        borderRadius: BorderRadius.circular(16),  
        border: Border.all(
          color: const Color(0xFF4A5568).withValues(alpha: 0.2),  
          width: 1,
        ),
        boxShadow: [
          BoxShadow(
            color: Colors.black.withValues(alpha: 0.15),
            blurRadius: 12,
            offset: const Offset(0, 4),
          ),
          BoxShadow(
            color: Colors.white.withValues(alpha: 0.05),
            blurRadius: 1,
            offset: const Offset(0, -1),
          ),
        ],
      ),
      child: Padding(
        padding: const EdgeInsets.all(16),
        child: Column(
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            // :  + 
            Row(
              children: [
                //   (  )
                Container(
                  padding: const EdgeInsets.all(6),
                  decoration: BoxDecoration(
                    color: AppColors.white.withValues(alpha: 0.2),
                    borderRadius: BorderRadius.circular(8),
                  ),
                  child: Icon(
                    icon,
                    size: 16,
                    color: AppColors.white,
                  ),
                ),
                const SizedBox(width: 10),
                //   (,  )
                Expanded(
                  child: Text(
                    label,
                    style: AppTextStyles.bodySmall.copyWith(
                      color: AppColors.white,
                      fontSize: 13,
                      fontWeight: FontWeight.w500,
                      letterSpacing: 0.3,
                    ),
                    overflow: TextOverflow.ellipsis,
                    maxLines: 1,
                  ),
                ),
              ],
            ),
            // :   ( )
            Flexible(
              child: FittedBox(
                fit: BoxFit.scaleDown, //    
                alignment: Alignment.centerLeft,
                child: Text(
                  value, //   
                  style: AppTextStyles.titleLarge.copyWith(
                    color: AppColors.white,
                    fontWeight: FontWeight.w700,
                    fontSize: 22,
                    letterSpacing: -0.5,
                  ),
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildSunTimeColumn(IconData icon, String label, String time, bool isWhite) {
    final isRise = icon == Icons.wb_sunny;
    final iconColor = isRise ? const Color(0xFFF6AD55) : const Color(0xFF9F7AEA);
    
    return Column(
      children: [
        Container(
          padding: const EdgeInsets.all(10),
          decoration: BoxDecoration(
            color: iconColor.withValues(alpha: 0.2),
            borderRadius: BorderRadius.circular(12),
            border: Border.all(
              color: iconColor.withValues(alpha: 0.3),
              width: 1,
            ),
          ),
          child: Icon(
            icon,
            size: 22,
            color: iconColor,
          ),
        ),
        const SizedBox(height: AppSizes.spaceS),
        Text(
          label,
          style: AppTextStyles.bodySmall.copyWith(
            color: AppColors.white,
            fontSize: 12,
            fontWeight: FontWeight.w500,
            letterSpacing: 0.3,
          ),
          overflow: TextOverflow.ellipsis,
          maxLines: 1,
        ),
        const SizedBox(height: 4),
        Text(
          time,
          style: AppTextStyles.titleMedium.copyWith(
            color: AppColors.white,
            fontWeight: FontWeight.w700,
            fontSize: 16,
            letterSpacing: -0.3,
          ),
          overflow: TextOverflow.ellipsis,
          maxLines: 1,
        ),
      ],
    );
  }

  String _formatTime(DateTime dateTime) {
    final hour = dateTime.hour.toString().padLeft(2, '0');
    final minute = dateTime.minute.toString().padLeft(2, '0');
    return '$hour:$minute';
  }
}