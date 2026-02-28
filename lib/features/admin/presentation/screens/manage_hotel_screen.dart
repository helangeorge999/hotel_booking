import 'package:flutter/material.dart';
import '../../../../core/constants/app_colors.dart';
import '../../../../core/constants/app_constants.dart';
import '../../../../core/widgets/custom_button.dart';
import '../../../../core/widgets/custom_text_field.dart';
import '../../../data/models/hotel_model.dart';

class ManageHotelScreen extends StatefulWidget {
  final HotelModel? hotel;

  const ManageHotelScreen({super.key, this.hotel});

  @override
  State<ManageHotelScreen> createState() => _ManageHotelScreenState();
}

class _ManageHotelScreenState extends State<ManageHotelScreen> {
  final _formKey = GlobalKey<FormState>();
  late TextEditingController _nameController;
  late TextEditingController _descriptionController;
  late TextEditingController _locationController;
  late TextEditingController _addressController;
  late TextEditingController _priceController;
  String _selectedCategory = 'Luxury';
  final List<String> _selectedAmenities = [];
  bool _isLoading = false;

  bool get _isEditing => widget.hotel != null;

  final List<String> _allAmenities = [
    'WiFi', 'Pool', 'Spa', 'Restaurant', 'Gym', 'Bar',
    'Parking', 'Room Service', 'Laundry', 'AC',
    'Conference Room', 'Garden', 'Beach Access',
  ];

  @override
  void initState() {
    super.initState();
    _nameController = TextEditingController(text: widget.hotel?.name ?? '');
    _descriptionController = TextEditingController(text: widget.hotel?.description ?? '');
    _locationController = TextEditingController(text: widget.hotel?.location ?? '');
    _addressController = TextEditingController(text: widget.hotel?.address ?? '');
    _priceController = TextEditingController(
      text: widget.hotel?.pricePerNight.toStringAsFixed(0) ?? '',
    );
    if (widget.hotel != null) {
      _selectedCategory = widget.hotel!.category;
      _selectedAmenities.addAll(widget.hotel!.amenities);
    }
  }

  @override
  void dispose() {
    _nameController.dispose();
    _descriptionController.dispose();
    _locationController.dispose();
    _addressController.dispose();
    _priceController.dispose();
    super.dispose();
  }

  void _save() {
    if (_formKey.currentState!.validate()) {
      setState(() => _isLoading = true);

      Future.delayed(const Duration(seconds: 1), () {
        if (mounted) {
          setState(() => _isLoading = false);
          ScaffoldMessenger.of(context).showSnackBar(
            SnackBar(
              content: Text(_isEditing ? 'Hotel updated successfully!' : 'Hotel added successfully!'),
              backgroundColor: AppColors.success,
            ),
          );
          Navigator.pop(context);
        }
      });
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.background,
      appBar: AppBar(
        title: Text(_isEditing ? 'Edit Hotel' : 'Add New Hotel'),
      ),
      body: SingleChildScrollView(
        child: Form(
          key: _formKey,
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              // Basic Info
              Container(
                padding: const EdgeInsets.all(AppConstants.defaultPadding),
                color: Colors.white,
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    const Text(
                      'Basic Information',
                      style: TextStyle(
                        fontSize: 16,
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                    const SizedBox(height: 16),
                    CustomTextField(
                      controller: _nameController,
                      hintText: 'Hotel Name',
                      labelText: 'Hotel Name',
                      prefixIcon: Icons.hotel_outlined,
                      validator: (v) => (v == null || v.isEmpty) ? 'Required' : null,
                    ),
                    const SizedBox(height: 12),
                    CustomTextField(
                      controller: _descriptionController,
                      hintText: 'Description',
                      labelText: 'Description',
                      prefixIcon: Icons.description_outlined,
                      maxLines: 4,
                      validator: (v) => (v == null || v.isEmpty) ? 'Required' : null,
                    ),
                    const SizedBox(height: 12),
                    CustomTextField(
                      controller: _locationController,
                      hintText: 'City, State',
                      labelText: 'Location',
                      prefixIcon: Icons.location_on_outlined,
                      validator: (v) => (v == null || v.isEmpty) ? 'Required' : null,
                    ),
                    const SizedBox(height: 12),
                    CustomTextField(
                      controller: _addressController,
                      hintText: 'Full Address',
                      labelText: 'Address',
                      prefixIcon: Icons.map_outlined,
                      validator: (v) => (v == null || v.isEmpty) ? 'Required' : null,
                    ),
                    const SizedBox(height: 12),
                    CustomTextField(
                      controller: _priceController,
                      hintText: 'Price per night',
                      labelText: 'Price (₹)',
                      prefixIcon: Icons.currency_rupee,
                      keyboardType: TextInputType.number,
                      validator: (v) {
                        if (v == null || v.isEmpty) return 'Required';
                        if (double.tryParse(v) == null) return 'Invalid price';
                        return null;
                      },
                    ),
                  ],
                ),
              ),
              const SizedBox(height: 8),
              // Category
              Container(
                padding: const EdgeInsets.all(AppConstants.defaultPadding),
                color: Colors.white,
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    const Text(
                      'Category',
                      style: TextStyle(
                        fontSize: 16,
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                    const SizedBox(height: 12),
                    Wrap(
                      spacing: 8,
                      runSpacing: 8,
                      children: AppConstants.hotelCategories
                          .where((c) => c != 'All')
                          .map((category) {
                        final isSelected = _selectedCategory == category;
                        return ChoiceChip(
                          label: Text(category),
                          selected: isSelected,
                          onSelected: (_) {
                            setState(() => _selectedCategory = category);
                          },
                          selectedColor: AppColors.primary,
                          labelStyle: TextStyle(
                            color: isSelected ? Colors.white : AppColors.textSecondary,
                          ),
                          showCheckmark: false,
                        );
                      }).toList(),
                    ),
                  ],
                ),
              ),
              const SizedBox(height: 8),
              // Amenities
              Container(
                padding: const EdgeInsets.all(AppConstants.defaultPadding),
                color: Colors.white,
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    const Text(
                      'Amenities',
                      style: TextStyle(
                        fontSize: 16,
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                    const SizedBox(height: 12),
                    Wrap(
                      spacing: 8,
                      runSpacing: 8,
                      children: _allAmenities.map((amenity) {
                        final isSelected = _selectedAmenities.contains(amenity);
                        return FilterChip(
                          label: Text(amenity),
                          selected: isSelected,
                          onSelected: (selected) {
                            setState(() {
                              if (selected) {
                                _selectedAmenities.add(amenity);
                              } else {
                                _selectedAmenities.remove(amenity);
                              }
                            });
                          },
                          selectedColor: AppColors.primary.withValues(alpha: 0.2),
                          checkmarkColor: AppColors.primary,
                          labelStyle: TextStyle(
                            color: isSelected ? AppColors.primary : AppColors.textSecondary,
                            fontWeight: isSelected ? FontWeight.w600 : FontWeight.normal,
                          ),
                        );
                      }).toList(),
                    ),
                  ],
                ),
              ),
              const SizedBox(height: 24),
              // Save button
              Padding(
                padding: const EdgeInsets.all(AppConstants.defaultPadding),
                child: CustomButton(
                  text: _isEditing ? 'Update Hotel' : 'Add Hotel',
                  onPressed: _save,
                  isLoading: _isLoading,
                  icon: _isEditing ? Icons.save_rounded : Icons.add_rounded,
                ),
              ),
              const SizedBox(height: 24),
            ],
          ),
        ),
      ),
    );
  }
}
