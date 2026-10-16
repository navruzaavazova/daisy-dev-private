import 'dart:io';

import 'package:account/account.dart';
import 'package:account/profile_info/presentation/view/timezone_constants.dart';
import 'package:common_base/common_base.dart' hide Builder;
import 'package:flutter/material.dart';

import 'package:image_picker/image_picker.dart';

class EditProfileScreen extends StatefulWidget {
  const EditProfileScreen({super.key, required this.router});
  final EditProfileRouter router;

  @override
  State<EditProfileScreen> createState() => _EditProfileScreenState();
}

class _EditProfileScreenState extends State<EditProfileScreen> {
  final _firstNameController = TextEditingController();
  final _lastNameController = TextEditingController();
  final _emailController = TextEditingController();
  final _dobController = TextEditingController();
  File? _imageFile;
  final _picker = ImagePicker();
  ProfileModel? _currentProfile;
  String? _selectedCountry;
  DateTime? _selectedDate;

  /// Server photo is removed locally and gets cleared on save.
  bool _isPhotoRemoved = false;

  bool get _hasRemotePhoto =>
      _currentProfile?.profilePicture?.isNotEmpty ?? false;

  bool get _hasPhoto =>
      _imageFile != null || (_hasRemotePhoto && !_isPhotoRemoved);

  @override
  void initState() {
    super.initState();
    context.read<GetProfileInfoBloc>().add(SetGetProfileInfoEvent());
  }

  @override
  void dispose() {
    _firstNameController.dispose();
    _lastNameController.dispose();
    _emailController.dispose();
    _dobController.dispose();
    super.dispose();
  }

  Future<void> _pickImage() async {
    final pickedFile = await _picker.pickImage(source: ImageSource.gallery);
    if (pickedFile != null) {
      setState(() {
        _imageFile = File(pickedFile.path);
        _isPhotoRemoved = false;
      });
    }
  }

  void _removeImage() {
    setState(() {
      _imageFile = null;
      _isPhotoRemoved = true;
    });
  }

  Future<void> _onAvatarTap() async {
    if (!_hasPhoto) return _pickImage();

    final action = await showAvatarActionSheet(context);
    switch (action) {
      case AvatarAction.pickFromGallery:
        await _pickImage();
      case AvatarAction.remove:
        _removeImage();
      case null:
        break;
    }
  }

  Future<void> _selectDate(BuildContext context) async {
    final color = context.themes.colors;
    final DateTime? picked = await showDatePicker(
      context: context,
      initialDate: _selectedDate ?? DateTime.now(),
      firstDate: DateTime(1900),
      lastDate: DateTime.now(),
      builder: (context, child) {
        return Theme(
          data: Theme.of(context).copyWith(
            colorScheme: ColorScheme.light(
              primary: color.button.bgPrimary,
              onPrimary: color.textColors.textWarmBlack,
              onSurface: color.textColors.textWarmBlack,
            ),
            dialogBackgroundColor: color.bgColors.bgWhite,
          ),
          child: child!,
        );
      },
    );
    if (picked != null && picked != _selectedDate) {
      setState(() {
        _selectedDate = picked;
        _dobController.text = Formatter.yyMMDateFormat.format(picked);
      });
    }
  }

  /// Finds the country name for a given timezone ID
  String? _getCountryFromTimezone(String? timezone) {
    if (timezone == null) return null;
    for (final entry in countryTimezones.entries) {
      if (entry.value == timezone) {
        return entry.key;
      }
    }
    return null;
  }

  void _onSave() {
    if (_currentProfile == null) return;

    // Resolve timezone from selected country
    final timezone = _selectedCountry != null
        ? countryTimezones[_selectedCountry]
        : _currentProfile!.timezone;

    context.read<EditProfileBloc>().add(
          SetEditProfileEvent(
            profile: ProfileModelUseCaseParams(
              firstName: _firstNameController.text,
              lastName: _lastNameController.text,
              email: _currentProfile!.email,
              isAppleCalendarEnabled: _currentProfile!.isAppleCalendarEnabled,
              isGoogleCalendarEnabled: _currentProfile!.isGoogleCalendarEnabled,
              timezone: timezone ?? _currentProfile!.timezone, // Fallback
              profilePicture: _imageFile?.path,
              removeProfilePicture: _isPhotoRemoved && _hasRemotePhoto,
              dateOfBirth: _dobController.text.isNotEmpty
                  ? _dobController.text
                  : _currentProfile!.dateOfBirth,
            ),
          ),
        );
  }

  @override
  Widget build(BuildContext context) {
    final color = context.themes.colors;
    final textStyle = context.themes.textStyles;
    final image = Assets.images;

    return MultiBlocListener(
      listeners: [
        BlocListener<EditProfileBloc, EditProfileState>(
          listener: (context, state) {
            if (state.status == Statuses.success) {
              // Refetch the (global) profile so account options and home reflect
              // the saved changes and the cache is updated.
              context
                  .read<GetProfileInfoBloc>()
                  .add(SetGetProfileInfoEvent());
              widget.router.back(context);
            }
            if (state.status == Statuses.error) {
              ScaffoldMessenger.of(context).showSnackBar(
                SnackBar(
                    content:
                        Text(state.error?.message ?? 'Error saving profile')),
              );
            }
          },
        ),
        BlocListener<GetProfileInfoBloc, GetProfileInfoState>(
          listener: (context, state) {
            if (state.status == Statuses.success && state.profile != null) {
              setState(() {
                _currentProfile = state.profile;
                _firstNameController.text = state.profile!.firstName;
                _lastNameController.text = state.profile!.lastName;
                _emailController.text = state.profile!.email;
                if (state.profile!.dateOfBirth != null) {
                  _dobController.text = state.profile!.dateOfBirth!;
                  try {
                    _selectedDate = Formatter.yyMMDateFormat
                        .parse(state.profile!.dateOfBirth!);
                  } catch (_) {}
                }
                _selectedCountry =
                    _getCountryFromTimezone(state.profile!.timezone);
              });
            }
          },
        ),
      ],
      child: BlocBuilder<GetProfileInfoBloc, GetProfileInfoState>(
        builder: (context, state) {
          return Scaffold(
            appBar: MainTopBar(
              title: 'Edit Profile',
              onBackPressed: () => widget.router.back(context),
            ),
            backgroundColor: color.bgColors.bgWhite,
            body: Stack(
              children: [
                Positioned(
                  top: 0,
                  right: -5,
                  left: 0,
                  child: image.bgLeftEllipse.image(
                    fit: BoxFit.cover,
                  ),
                ),
                SafeArea(
                  child: state.status == Statuses.loading &&
                          _currentProfile == null
                      ? const Center(child: CircularProgressIndicator())
                      : SingleChildScrollView(
                          padding: EdgeInsets.symmetric(
                            horizontal: 20.w,
                            vertical: 24.h,
                          ),
                          child: Column(
                            crossAxisAlignment: CrossAxisAlignment.stretch,
                            children: [
                              Center(child: _buildAvatar(color)),
                              SizedBox(height: 30.h),
                              _buildInput(
                                color: color,
                                textStyle: textStyle,
                                label: 'First Name',
                                controller: _firstNameController,
                              ),
                              _buildInput(
                                color: color,
                                textStyle: textStyle,
                                label: 'Last Name',
                                controller: _lastNameController,
                              ),
                              GestureDetector(
                                onTap: () => _selectDate(context),
                                child: AbsorbPointer(
                                  child: _buildInput(
                                    color: color,
                                    textStyle: textStyle,
                                    label: 'Date of Birth',
                                    controller: _dobController,
                                  ),
                                ),
                              ),
                              _buildCountryDropdown(
                                color: color,
                                textStyle: textStyle,
                              ),
                              SizedBox(height: 30.h),
                              PrimarySolidButton(
                                label: 'Save',
                                backgroundColor: color.button.bgSub300,
                                textColor: color.textColors.textWhite,
                                onPressed: _onSave,
                              ),
                            ],
                          ),
                        ),
                ),
              ],
            ),
          );
        },
      ),
    );
  }

  Widget _buildAvatar(AppThemeColors color) {
    final avatar = _imageFile != null
        ? ClipOval(
            child: Image.file(
              _imageFile!,
              width: 100.w,
              height: 100.h,
              fit: BoxFit.cover,
            ),
          )
        : ProfileAvatar(
            imageUrl: _isPhotoRemoved ? null : _currentProfile?.profilePicture,
          );

    return GestureDetector(
      onTap: _onAvatarTap,
      child: Stack(
        alignment: Alignment.bottomRight,
        children: [
          avatar,
          Container(
            padding: EdgeInsets.all(6.r),
            decoration: BoxDecoration(
              color: color.textColors.textBrand900,
              shape: BoxShape.circle,
              border: Border.all(color: color.button.bgSecondary),
            ),
            child: Icon(
              Icons.edit,
              size: 16.r,
              color: color.textColors.textWhite,
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildInput({
    required AppThemeColors color,
    required AppThemeTextStyles textStyle,
    required String label,
    required TextEditingController controller,
  }) {
    return CustomInputField(
      label: label,
      hintText: label,
      controller: controller,
      bgColor: color.button.bgSub300,
      defaultBorderColor: color.button.bgSecondary,
      cursorColor: color.button.bgPrimary,
      borderRadius: 20.r,
      textStyle: textStyle.body.cDMBody14.copyWith(
        color: color.textColors.textWarmBlack,
      ),
      hintTextStyle: textStyle.body.sfMBody14.copyWith(
        color: color.textColors.textGray600,
      ),
    );
  }

  Widget _buildCountryDropdown({
    required AppThemeColors color,
    required AppThemeTextStyles textStyle,
  }) {
    final border = OutlineInputBorder(
      borderRadius: BorderRadius.circular(20.r),
      borderSide: BorderSide(color: color.button.bgSecondary),
    );

    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          'Timezone (Country)',
          style: textStyle.body.cDMBody16.copyWith(
            color: color.textColors.textWarmBlack,
          ),
        ),
        SizedBox(height: 8.h),
        DropdownButtonFormField<String>(
          value: _selectedCountry,
          isExpanded: true,
          icon: Icon(
            Icons.keyboard_arrow_down,
            color: color.textColors.textWarmBlack,
          ),
          decoration: InputDecoration(
            filled: true,
            fillColor: color.button.bgSub300,
            contentPadding: EdgeInsets.symmetric(
              horizontal: 16.w,
              vertical: 14.h,
            ),
            border: border,
            enabledBorder: border,
            focusedBorder: OutlineInputBorder(
              borderRadius: BorderRadius.circular(20.r),
              borderSide: BorderSide(color: color.button.bgSecondary, width: 1.5),
            ),
          ),
          dropdownColor: color.bgColors.bgWhite,
          style: textStyle.body.cDMBody14.copyWith(
            color: color.textColors.textWarmBlack,
          ),
          items: countryTimezones.keys.map((String country) {
            return DropdownMenuItem<String>(
              value: country,
              child: Text(
                country,
                style: textStyle.body.cDMBody14.copyWith(
                  color: color.textColors.textWarmBlack,
                ),
              ),
            );
          }).toList(),
          onChanged: (String? newValue) {
            setState(() {
              _selectedCountry = newValue;
            });
          },
        ),
      ],
    );
  }
}
