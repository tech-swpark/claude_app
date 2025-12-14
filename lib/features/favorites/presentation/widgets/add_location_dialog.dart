import 'package:flutter/material.dart';
import '../../../../core/constants/app_colors.dart';
import '../../../../core/constants/app_sizes.dart';
import '../../../../core/theme/app_text_styles.dart';

class AddLocationDialog extends StatefulWidget {
  final Function(String name, String country, double latitude, double longitude) onAdd;

  const AddLocationDialog({
    super.key,
    required this.onAdd,
  });

  @override
  State<AddLocationDialog> createState() => _AddLocationDialogState();
}

class _AddLocationDialogState extends State<AddLocationDialog> {
  final _nameController = TextEditingController();
  final _countryController = TextEditingController();
  final _latitudeController = TextEditingController();
  final _longitudeController = TextEditingController();
  final _formKey = GlobalKey<FormState>();

  @override
  void dispose() {
    _nameController.dispose();
    _countryController.dispose();
    _latitudeController.dispose();
    _longitudeController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return AlertDialog(
      backgroundColor: AppColors.surface,
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.circular(20),
      ),
      title: Text(
        '  ',
        style: AppTextStyles.titleMedium.copyWith(
          fontWeight: FontWeight.w600,
        ),
      ),
      content: Form(
        key: _formKey,
        child: SingleChildScrollView(
          child: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              // 
              TextFormField(
                controller: _nameController,
                decoration: InputDecoration(
                  labelText: '',
                  hintText: ': ',
                  prefixIcon: const Icon(Icons.location_city),
                  border: OutlineInputBorder(
                    borderRadius: BorderRadius.circular(12),
                  ),
                ),
                validator: (value) {
                  if (value == null || value.trim().isEmpty) {
                    return ' ';
                  }
                  return null;
                },
              ),
              const SizedBox(height: AppSizes.spaceM),
              
              // 
              TextFormField(
                controller: _countryController,
                decoration: InputDecoration(
                  labelText: '',
                  hintText: ': ',
                  prefixIcon: const Icon(Icons.flag),
                  border: OutlineInputBorder(
                    borderRadius: BorderRadius.circular(12),
                  ),
                ),
                validator: (value) {
                  if (value == null || value.trim().isEmpty) {
                    return ' ';
                  }
                  return null;
                },
              ),
              const SizedBox(height: AppSizes.spaceM),
              
              // 
              TextFormField(
                controller: _latitudeController,
                decoration: InputDecoration(
                  labelText: '',
                  hintText: ': 37.5665',
                  prefixIcon: const Icon(Icons.place),
                  border: OutlineInputBorder(
                    borderRadius: BorderRadius.circular(12),
                  ),
                ),
                keyboardType: const TextInputType.numberWithOptions(decimal: true),
                validator: (value) {
                  if (value == null || value.trim().isEmpty) {
                    return ' ';
                  }
                  final latitude = double.tryParse(value);
                  if (latitude == null) {
                    return '  ';
                  }
                  if (latitude < -90 || latitude > 90) {
                    return ' -90 90  ';
                  }
                  return null;
                },
              ),
              const SizedBox(height: AppSizes.spaceM),
              
              // 
              TextFormField(
                controller: _longitudeController,
                decoration: InputDecoration(
                  labelText: '',
                  hintText: ': 126.9780',
                  prefixIcon: const Icon(Icons.place),
                  border: OutlineInputBorder(
                    borderRadius: BorderRadius.circular(12),
                  ),
                ),
                keyboardType: const TextInputType.numberWithOptions(decimal: true),
                validator: (value) {
                  if (value == null || value.trim().isEmpty) {
                    return ' ';
                  }
                  final longitude = double.tryParse(value);
                  if (longitude == null) {
                    return '  ';
                  }
                  if (longitude < -180 || longitude > 180) {
                    return ' -180 180  ';
                  }
                  return null;
                },
              ),
              const SizedBox(height: AppSizes.spaceM),
              
              // 
              Container(
                padding: const EdgeInsets.all(AppSizes.paddingM),
                decoration: BoxDecoration(
                  color: AppColors.primary.withValues(alpha: 0.1),
                  borderRadius: BorderRadius.circular(12),
                ),
                child: Row(
                  children: [
                    Icon(
                      Icons.info_outline,
                      color: AppColors.primary,
                      size: 20,
                    ),
                    const SizedBox(width: AppSizes.spaceS),
                    Expanded(
                      child: Text(
                        '   \\n    ',
                        style: AppTextStyles.bodySmall.copyWith(
                          color: AppColors.primary,
                          fontSize: 12,
                        ),
                      ),
                    ),
                  ],
                ),
              ),
            ],
          ),
        ),
      ),
      actions: [
        TextButton(
          onPressed: () => Navigator.of(context).pop(),
          child: Text(
            '',
            style: AppTextStyles.labelLarge.copyWith(
              color: AppColors.onSurfaceVariant,
            ),
          ),
        ),
        FilledButton(
          onPressed: _onAdd,
          child: const Text(''),
        ),
      ],
    );
  }

  void _onAdd() {
    if (_formKey.currentState!.validate()) {
      final name = _nameController.text.trim();
      final country = _countryController.text.trim();
      final latitude = double.parse(_latitudeController.text.trim());
      final longitude = double.parse(_longitudeController.text.trim());

      widget.onAdd(name, country, latitude, longitude);
      Navigator.of(context).pop();
    }
  }
}