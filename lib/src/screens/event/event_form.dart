import 'dart:io';

import 'package:flutter/material.dart';
import 'package:image_picker/image_picker.dart';
import 'package:image_cropper/image_cropper.dart';
import 'package:link/src/provider/category_provider.dart';
import 'package:link/src/provider/type_provider.dart';
import 'package:link/src/provider/user_provider.dart';
import 'package:link/src/widgets/event_preview_screen.dart';
import 'package:link/src/widgets/map_picker_screen.dart';
import 'package:permission_handler/permission_handler.dart';
import 'package:link/src/provider/event_provider.dart';
import 'package:link/src/widgets/glass_container.dart';
import 'package:link/src/models/event_model.dart';
import 'package:provider/provider.dart';

class EventForm extends StatefulWidget {
  const EventForm({super.key});

  @override
  State<EventForm> createState() => _EventFormState();
}

class _EventFormState extends State<EventForm> {
  final _formKey = GlobalKey<FormState>();

  // Controllers
  final TextEditingController _titleController = TextEditingController();
  final TextEditingController _descController = TextEditingController();
  final TextEditingController _priceController = TextEditingController();
  final TextEditingController _capacityController = TextEditingController();
  final TextEditingController _organizerController = TextEditingController();

  // Image
  File? _imageFile;
  final ImagePicker _picker = ImagePicker();

  // Selected IDs + Names
  String? _selectedCategoryId;
  String? _selectedCategoryName;

  String? _selectedTypeId;
  String? _selectedTypeName;

  // Dropdowns / selections
  String? _selectedCategory;
  String? _selectedOrganizer;
  String? _selectedType;
  String? _selectedLocation;
  String? _pickedAddress;
  double? _pickedLat;
  double? _pickedLng;

  // Date / Time
  DateTime? _startDate;
  TimeOfDay? _startTime;
  DateTime? _endDate;
  TimeOfDay? _endTime;

  @override
  void dispose() {
    _titleController.dispose();
    _descController.dispose();
    _priceController.dispose();
    _capacityController.dispose();
    _organizerController.dispose();
    super.dispose();
  }

  ///////////////////////////////////////////////////////////////////////////////////////////////////////////////
  Future<void> _pickAndCropImage() async {
    final granted = await requestGalleryPermission(context);
    if (!granted) return;
    try {
      final XFile? pickedFile = await _picker.pickImage(
        source: ImageSource.gallery,
        imageQuality: 85,
      );

      if (pickedFile == null) return;

      final croppedFile = await ImageCropper().cropImage(
        sourcePath: pickedFile.path,
        aspectRatio: const CropAspectRatio(ratioX: 16, ratioY: 9),
        uiSettings: [
          AndroidUiSettings(
            toolbarTitle: 'Crop Event Banner',
            lockAspectRatio: true,
          ),
          IOSUiSettings(title: 'Crop Event Banner'),
        ],
      );

      if (croppedFile != null) {
        setState(() {
          _imageFile = File(croppedFile.path);
        });
      }
    } catch (e) {
      _showSnack('Failed to pick image');
    }
  }

  ///////////////////////////////////////////////////////////////////////////////////////////////////////////////

  Future<File?> cropImage({required File file}) async {
    CroppedFile? croppedImage = await ImageCropper().cropImage(
      sourcePath: file.path,
    );
    if (croppedImage == null) return null;
    return File(croppedImage.path);
  }

  /////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////
  void _showSnack(String message) {
    if (!mounted) return;
    ScaffoldMessenger.of(
      context,
    ).showSnackBar(SnackBar(content: Text(message)));
  }

  // ---------------- MAP PICKER ----------------
  ////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////
  Future<void> _openMapPicker() async {
    final result = await Navigator.push(
      context,
      MaterialPageRoute(builder: (_) => const MapPickerScreen()),
    );

    if (result != null) {
      setState(() {
        _pickedLat = result['lat'];
        _pickedLng = result['lng'];
        _pickedAddress = result['address'];
      });
    }
  }

  /////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////
  Future<bool> requestGalleryPermission(BuildContext context) async {
    PermissionStatus status = await Permission.photos.status;

    if (status.isGranted) {
      // Already granted
      return true;
    } else if (status.isDenied) {
      // Ask for permission
      PermissionStatus newStatus = await Permission.photos.request();
      if (newStatus.isGranted) {
        return true;
      } else {
        // Show message if still denied
        _showPermissionDialog(context);
        return false;
      }
    } else if (status.isPermanentlyDenied) {
      // User permanently denied permission, direct to app settings
      _showPermissionDialog(context);
      return false;
    }

    return false;
  }

  ///////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////
  void _showPermissionDialog(BuildContext context) {
    showDialog(
      context: context,
      builder: (context) => AlertDialog(
        title: Text('Permission Required'),
        content: Text(
          'This app needs access to your photo gallery to select images. Please grant permission in app settings.',
        ),
        actions: [
          TextButton(
            onPressed: () => Navigator.of(context).pop(),
            child: Text('Cancel'),
          ),
          TextButton(
            onPressed: () {
              openAppSettings(); // From permission_handler
              Navigator.of(context).pop();
            },
            child: Text('Open Settings'),
          ),
        ],
      ),
    );
  }

  /////////////////////////////////////////////////////////////////////////////////
  Future<void> _pickDate(bool isStart) async {
    final DateTime? picked = await showDatePicker(
      context: context,
      initialDate: DateTime.now(),
      firstDate: DateTime.now(),
      lastDate: DateTime(2101),
    );
    if (picked != null) {
      setState(() {
        if (isStart) {
          _startDate = picked;
        } else {
          _endDate = picked;
        }
      });
    }
  }

  ////////////////////////////////////////////////////////////////////////////////
  Future<void> _pickTime(bool isStart) async {
    final TimeOfDay? picked = await showTimePicker(
      context: context,
      initialTime: TimeOfDay.now(),
    );
    if (picked != null) {
      setState(() {
        if (isStart) {
          _startTime = picked;
        } else {
          _endTime = picked;
        }
      });
    }
  }

  //////////////////////////////////////////////////////////////////////////////
  Future<void> _openPreview() async {
    final confirmed = await Navigator.push(
      context,
      MaterialPageRoute(
        builder: (_) => EventPreviewScreen(
          title: _titleController.text.trim(),
          description: _descController.text.trim(),
          image: _imageFile,
          date: _startDate,
          time: _startTime,
          location: _pickedAddress,
        ),
      ),
    );

    if (confirmed == true) {
      _handleCreateEvent();
    }
  }

  // ---------------- CREATE EVENT ----------------
  ////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////
  Future<void> _handleCreateEvent() async {
    if (!_formKey.currentState!.validate()) return;

    if (_selectedCategoryId == null || _selectedTypeId == null) {
      _showSnack("Select category and type");
      return;
    }

    if (_startDate == null || _startTime == null) {
      _showSnack("Select start date/time");
      return;
    }

    final startDateTime = DateTime(
      _startDate!.year,
      _startDate!.month,
      _startDate!.day,
      _startTime!.hour,
      _startTime!.minute,
    );

    DateTime? endDateTime;
    if (_endDate != null && _endTime != null) {
      endDateTime = DateTime(
        _endDate!.year,
        _endDate!.month,
        _endDate!.day,
        _endTime!.hour,
        _endTime!.minute,
      );
    }
    final user = context.read<ProfileProvider>().userProfile;


    final event = EventModel(
      title: _titleController.text.trim(),
      description: _descController.text.trim(),

      category: _selectedCategoryId,
      type: _selectedTypeId,

      organizer: user?.id.toString(),
      startDateTime: startDateTime.toIso8601String(),
      endDateTime: endDateTime!.toIso8601String(),

      price: double.tryParse(_priceController.text) ?? 0,
      capacity: int.tryParse(_capacityController.text),

      imageUrl: _imageFile?.path,
      location: _pickedAddress ?? "",
      latitude: _pickedLat,
      longitude: _pickedLng,
    );


    await context.read<EventProvider>().addEvent(event);
    

    if (mounted) {
      Navigator.pop(context);
      _showSnack("Event Created!");
    }
  }
  ////////////////////////////////////////////////////////////////////////////////

  @override
  void initState() {
    super.initState();
    WidgetsBinding.instance.addPostFrameCallback((_) {
      context.read<CategoryProvider>().fetchCategories();
      context.read<TypeProvider>().fetchTypes();

      final profile = context.read<ProfileProvider>().userProfile;

      if (profile != null) {
        final fullName = "${profile.firstname} ${profile.lastname}";

        setState(() {
          _selectedOrganizer = fullName;
          _organizerController.text = fullName;
        });
      }
    });
  }

  ////////////////////////////////////////////////////////////////////////////////
  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final isDark = theme.brightness == Brightness.dark;
    final isLoading = context.watch<EventProvider>().isLoading;
    final categoryProvider = context.watch<CategoryProvider>();
    final cat = categoryProvider.categories;
    final typeProvider = context.watch<TypeProvider>();
    final types = typeProvider.types;

    return Scaffold(
      extendBodyBehindAppBar: true,
      appBar: AppBar(
        title: const Text('Create New Event'),
        leading: IconButton(
          icon: const Icon(Icons.arrow_back_ios_new_rounded),
          onPressed: () => Navigator.pop(context),
        ),
      ),
      body: Stack(
        children: [
          // Background gradient
          Container(
            decoration: BoxDecoration(
              gradient: LinearGradient(
                begin: Alignment.topLeft,
                end: Alignment.bottomRight,
                colors: isDark
                    ? [
                        const Color(0xFF1A1A2E),
                        const Color(0xFF0D0B1A),
                        const Color(0xFF16213E),
                      ]
                    : [
                        const Color(0xFFF3E5F5),
                        const Color(0xFFE1BEE7),
                        const Color(0xFFD1C4E9),
                      ],
              ),
            ),
          ),
          SafeArea(
            child: SingleChildScrollView(
              padding: const EdgeInsets.all(16),
              child: Form(
                key: _formKey,
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    const Text(
                      'Event Media',
                      style: TextStyle(
                        fontSize: 18,
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                    const SizedBox(height: 12),
                    GlassContainer(
                      borderRadius: BorderRadius.circular(20),
                      padding: const EdgeInsets.all(15),
                      opacity: isDark ? 0.08 : 0.3,
                      border: Border.all(color: theme.colorScheme.outline),
                      child: GestureDetector(
                        onTap: () {
                          _pickAndCropImage();
                        },
                        child: Container(
                          height: 180,
                          width: double.infinity,
                          decoration: BoxDecoration(
                            color: isDark
                                ? Colors.white.withOpacity(0.05)
                                : Colors.black.withOpacity(0.05),
                            borderRadius: BorderRadius.circular(15),
                            image: _imageFile != null
                                ? DecorationImage(
                                    image: FileImage(_imageFile!),
                                    fit: BoxFit.cover,
                                  )
                                : null,
                            border: Border.all(
                              color: theme.colorScheme.outline.withOpacity(0.5),
                              width: 2,
                            ),
                          ),
                          child: _imageFile == null
                              ? Column(
                                  mainAxisAlignment: MainAxisAlignment.center,
                                  children: [
                                    Icon(
                                      Icons.image_search_rounded,
                                      size: 50,
                                      color: theme.colorScheme.primary
                                          .withOpacity(0.5),
                                    ),
                                    const SizedBox(height: 10),
                                    const Text(
                                      'Upload Event Banner',
                                      style: TextStyle(
                                        fontWeight: FontWeight.w600,
                                      ),
                                    ),
                                    const Text(
                                      '(Tap to pick & crop)',
                                      style: TextStyle(fontSize: 12),
                                    ),
                                  ],
                                )
                              : null,
                        ),
                      ),
                    ),
                    const SizedBox(height: 25),
                    const Text(
                      'Event Details',
                      style: TextStyle(
                        fontSize: 18,
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                    const SizedBox(height: 15),

                    Row(
                      children: [
                        Expanded(
                          child: _buildTextField(
                            controller: _titleController,
                            label: 'Event Title',
                            hint: 'Catchy name...',
                            icon: Icons.title_rounded,
                            validator: (v) => v!.isEmpty ? 'Required' : null,
                          ),
                        ),
                        IconButton(
                          icon: const Icon(Icons.auto_awesome),
                          onPressed: () {},
                        ),
                      ],
                    ),
                    const SizedBox(height: 15),
                    Row(
                      children: [
                        Expanded(
                          child: _buildTextField(
                            controller: _descController,
                            label: 'Description',
                            hint: 'What makes this special?',
                            icon: Icons.description_rounded,
                            maxLines: 4,
                            validator: (v) =>
                                v!.isEmpty ? 'Description is required' : null,
                          ),
                        ),
                      ],
                    ),
                    const SizedBox(height: 15),

                    Row(
                      children: [
                        Expanded(
                          child: DropdownButtonFormField<String>(
                            value:
                                cat.any(
                                  (c) => c.id.toString() == _selectedCategoryId,
                                )
                                ? _selectedCategoryId
                                : null,

                            items: cat.map((c) {
                              return DropdownMenuItem<String>(
                                value: c.id.toString(),
                                child: Text(c.categoryName),
                              );
                            }).toList(),

                            onChanged: (val) {
                              if (val == null) return;

                              final selected = cat.firstWhere(
                                (c) => c.id.toString() == val,
                              );

                              setState(() {
                                _selectedCategoryId = selected.id.toString();
                                _selectedCategoryName = selected.categoryName;
                              });
                            },

                            decoration: const InputDecoration(
                              labelText: "Category",
                            ),
                          ),
                        ),
                      ],
                    ),
                    const SizedBox(height: 15),

                    Row(
                      children: [
                        Expanded(
                          child: DropdownButtonFormField<String>(
                            value:
                                types.any(
                                  (t) => t.id.toString() == _selectedTypeId,
                                )
                                ? _selectedTypeId
                                : null,

                            items: types.map((t) {
                              return DropdownMenuItem<String>(
                                value: t.id.toString(),
                                child: Text(t.name),
                              );
                            }).toList(),

                            onChanged: (val) {
                              if (val == null) return;

                              final selected = types.firstWhere(
                                (t) => t.id.toString() == val,
                              );

                              setState(() {
                                _selectedTypeId = selected.id.toString();
                                _selectedTypeName = selected.name;
                              });
                            },

                            decoration: const InputDecoration(
                              labelText: "Type",
                            ),
                          ),
                        ),
                      ],
                    ),
                    const SizedBox(height: 15),

                    Row(
                      children: [
                        Expanded(
                          child: _buildTextField(
                            controller: _organizerController,
                            label: 'Organizer',
                            hint: 'Organizer name',
                            icon: Icons.person_rounded,
                            interaction: false,
                          ),
                        ),
                      ],
                    ),
                    const SizedBox(height: 15),
                    Row(
                      children: [
                        Expanded(
                          child: ListTile(
                            shape: RoundedRectangleBorder(
                              borderRadius: BorderRadius.circular(12),
                            ),
                            leading: const Icon(Icons.location_on),
                            title: Text(_pickedAddress ?? 'Pick Location'),
                            trailing: const Icon(Icons.map),
                            onTap: _openMapPicker,
                          ),
                        ),
                      ],
                    ),

                    const SizedBox(height: 25),
                    const Text(
                      'Date & Time',
                      style: TextStyle(
                        fontSize: 18,
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                    const SizedBox(height: 15),
                    Row(
                      children: [
                        Expanded(
                          child: _buildDateTimePicker(
                            'Start Date',
                            Icons.calendar_month_rounded,
                            _startDate,
                            () => _pickDate(true),
                          ),
                        ),
                        const SizedBox(width: 15),
                        Expanded(
                          child: _buildDateTimePicker(
                            'Start Time',
                            Icons.access_time_filled_rounded,
                            _startTime,
                            () => _pickTime(true),
                          ),
                        ),
                      ],
                    ),
                    const SizedBox(height: 15),
                    Row(
                      children: [
                        Expanded(
                          child: _buildDateTimePicker(
                            'End Date',
                            Icons.calendar_month_rounded,
                            _endDate,
                            () => _pickDate(false),
                          ),
                        ),
                        const SizedBox(width: 15),
                        Expanded(
                          child: _buildDateTimePicker(
                            'End Time',
                            Icons.access_time_filled_rounded,
                            _endTime,
                            () => _pickTime(false),
                          ),
                        ),
                      ],
                    ),
                    const SizedBox(height: 25),
                    const Text(
                      'Registration',
                      style: TextStyle(
                        fontSize: 18,
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                    const SizedBox(height: 15),
                    Row(
                      children: [
                        Expanded(
                          child: _buildTextField(
                            controller: _priceController,
                            label: 'Price',
                            hint: '0 for Free',
                            icon: Icons.attach_money_rounded,
                            keyboardType: TextInputType.number,
                            prefixText: '\$ ',
                          ),
                        ),
                        const SizedBox(width: 15),
                        Expanded(
                          child: _buildTextField(
                            controller: _capacityController,
                            label: 'Capacity',
                            hint: 'Unlimited',
                            icon: Icons.people_alt_rounded,
                            keyboardType: TextInputType.number,
                          ),
                        ),
                      ],
                    ),
                    const SizedBox(height: 40),

                    SizedBox(
                      width: double.infinity,
                      child: ElevatedButton.icon(
                        onPressed: isLoading ? null : _openPreview,
                        icon: isLoading
                            ? const SizedBox(
                                height: 20,
                                width: 20,
                                child: CircularProgressIndicator(
                                  strokeWidth: 2,
                                  color: Colors.black,
                                ),
                              )
                            : const Icon(Icons.preview_rounded),
                        label: Text(isLoading ? 'LOADING...' : 'PREVIEW EVENT'),
                      ),
                    ),
                  ],
                ),
              ),
            ),
          ),
        ],
      ),
    );
  }

  //////////////////////////////////////////////////////////////////////////////
  Widget _buildTextField({
    required TextEditingController controller,
    required String label,
    required String hint,
    required IconData icon,
    int maxLines = 1,
    TextInputType keyboardType = TextInputType.text,
    String? prefixText,
    String? Function(String?)? validator,
    bool? interaction = true,
  }) {
    return TextFormField(
      controller: controller,
      maxLines: maxLines,
      keyboardType: keyboardType,
      decoration: InputDecoration(
        labelText: label,
        hintText: hint,
        prefixIcon: Icon(icon),
        prefixText: prefixText,
        alignLabelWithHint: maxLines > 1,
      ),
      validator: validator,
      enabled: interaction,
    );
  }

  ////////////////////////////////////////////////////////////////////////////////
  Widget _buildDropdownField(
    String label,
    IconData icon,
    List<String> items,
    String? selectedItem,
    ValueChanged<String?> onChanged,
  ) {
    return DropdownButtonFormField<String>(
      value: selectedItem,
      decoration: InputDecoration(
        labelText: label,
        prefixIcon: Icon(icon),
        contentPadding: const EdgeInsets.symmetric(
          horizontal: 10,
          vertical: 15,
        ),
      ),
      icon: const Icon(Icons.arrow_drop_down_circle_outlined),
      items: items
          .map((item) => DropdownMenuItem(value: item, child: Text(item)))
          .toList(),
      onChanged: onChanged,
      validator: (value) => value == null ? 'Required' : null,
    );
  }

  ////////////////////////////////////////////////////////////////////////////////
  Widget _buildDateTimePicker(
    String label,
    IconData icon,
    dynamic value,
    VoidCallback onTap,
  ) {
    String textToShow = 'Select';
    if (value != null) {
      if (value is DateTime)
        textToShow = "${value.day}/${value.month}/${value.year}";
      if (value is TimeOfDay) textToShow = value.format(context);
    }
    return InkWell(
      onTap: onTap,
      child: InputDecorator(
        decoration: InputDecoration(
          labelText: label,
          prefixIcon: Icon(icon),
          contentPadding: const EdgeInsets.symmetric(
            horizontal: 10,
            vertical: 15,
          ),
        ),
        child: Row(
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          children: [
            Text(textToShow, style: const TextStyle(fontSize: 16)),
            Icon(
              Icons.edit_calendar_rounded,
              size: 20,
              color: Theme.of(context).colorScheme.primary.withOpacity(0.7),
            ),
          ],
        ),
      ),
    );
  }
}

Future<bool?> showConfirmationDialog({
  required BuildContext context,
  required String title,
  required String message,
  String confirmText = "Yes",
  String cancelText = "Cancel",
}) {
  return showDialog<bool>(
    context: context,
    barrierDismissible: false, // user must choose
    builder: (context) {
      return AlertDialog(
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(16),
        ),
        title: Text(title),
        content: Text(message),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(context, false),
            child: Text(cancelText),
          ),
          ElevatedButton(
            onPressed: () => Navigator.pop(context, true),
            child: Text(confirmText),
          ),
        ],
      );
    },
  );
}