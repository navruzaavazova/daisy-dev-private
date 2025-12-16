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
      });
    }
  }

  Future<void> _selectDate(BuildContext context) async {
    final DateTime? picked = await showDatePicker(
      context: context,
      initialDate: _selectedDate ?? DateTime.now(),
      firstDate: DateTime(1900),
      lastDate: DateTime.now(),
      builder: (context, child) {
        return Theme(
          data: Theme.of(context).copyWith(
            colorScheme: ColorScheme.light(
              primary: context.themes.colors.button.bgPrimary,
              onPrimary: Colors.white,
              onSurface: context.themes.colors.textColors.textWarmBlack,
            ),
            dialogBackgroundColor: context.themes.colors.bgColors.bgWarmBlack,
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

  @override
  Widget build(BuildContext context) {
    final color = context.themes.colors;
    final textStyle = context.themes.textStyles;
    final asset = Assets.icons;

    return MultiBlocListener(
      listeners: [
        BlocListener<EditProfileBloc, EditProfileState>(
          listener: (context, state) {
            if (state.status == Statuses.success) {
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
            appBar: AppBar(
              centerTitle: false,
              elevation: 0,
              automaticallyImplyLeading: false,
              backgroundColor: color.bgColors.bgWarmBlack,
              title: GestureDetector(
                onTap: () => widget.router.back(context),
                child: asset.backMain.svg(
                  width: 17.w,
                  height: 14.h,
                ),
              ),
              actions: [
                Builder(builder: (context) {
                  return TextButton(
                    onPressed: () {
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
                                isAppleCalendarEnabled:
                                    _currentProfile!.isAppleCalendarEnabled,
                                isGoogleCalendarEnabled:
                                    _currentProfile!.isGoogleCalendarEnabled,
                                timezone: timezone ??
                                    _currentProfile!.timezone, // Fallback
                                profilePicture: _imageFile?.path,
                                dateOfBirth: _dobController.text.isNotEmpty
                                    ? _dobController.text
                                    : _currentProfile!.dateOfBirth,
                              ),
                            ),
                          );
                    },
                    child: Text(
                      'Save',
                      style: textStyle.body.rBody16
                          ?.copyWith(color: color.button.bgPrimary),
                    ),
                  );
                }),
              ],
            ),
            backgroundColor: color.bgColors.bgWarmBlack,
            body: state.status == Statuses.loading && _currentProfile == null
                ? const Center(child: CircularProgressIndicator())
                : SingleChildScrollView(
                    padding: EdgeInsets.all(20.w),
                    child: Column(
                      children: [
                        GestureDetector(
                          onTap: _pickImage,
                          child: Stack(
                            alignment: Alignment.bottomRight,
                            children: [
                              CircleAvatar(
                                radius: 50.r,
                                backgroundColor: color.button.bgPrimary
                                    .withValues(alpha: 0.1),
                                backgroundImage: _imageFile != null
                                    ? FileImage(_imageFile!)
                                    : (_currentProfile?.profilePicture != null
                                        ? NetworkImage(_currentProfile!
                                            .profilePicture!) as ImageProvider
                                        : null),
                                child: (_imageFile == null &&
                                        _currentProfile?.profilePicture == null)
                                    ? Icon(Icons.person,
                                        size: 50.r, color: Colors.white)
                                    : null,
                              ),
                              Container(
                                padding: EdgeInsets.all(6.r),
                                decoration: BoxDecoration(
                                  color: color.button.bgPrimary,
                                  shape: BoxShape.circle,
                                ),
                                child: Icon(Icons.edit,
                                    size: 16.r, color: Colors.white),
                              ),
                            ],
                          ),
                        ),
                        SizedBox(height: 30.h),
                        TextField(
                          controller: _firstNameController,
                          decoration: InputDecoration(
                            labelText: 'First Name',
                            labelStyle: textStyle.body.rBody14,
                            focusColor: color.button.bgPrimary,
                            focusedBorder: OutlineInputBorder(
                              borderSide: BorderSide(
                                color: color.button.bgPrimary,
                              ),
                              borderRadius: BorderRadius.circular(12),
                            ),
                            enabledBorder: OutlineInputBorder(
                              borderSide: const BorderSide(
                                color: Colors.transparent,
                              ),
                              borderRadius: BorderRadius.circular(12),
                            ),
                            filled: true,
                            fillColor:
                                color.button.bgPrimary.withValues(alpha: 0.1),
                            border: OutlineInputBorder(
                              borderSide: BorderSide(
                                color: color.button.bgPrimary,
                              ),
                              borderRadius: BorderRadius.circular(12),
                            ),
                          ),
                          style: textStyle.body.rBody16
                              ?.copyWith(color: Colors.white),
                        ),
                        SizedBox(height: 16.h),
                        TextField(
                          controller: _lastNameController,
                          decoration: InputDecoration(
                            labelText: 'Last Name',
                            labelStyle: textStyle.body.rBody14,
                            focusColor: color.button.bgPrimary,
                            focusedBorder: OutlineInputBorder(
                              borderSide: BorderSide(
                                color: color.button.bgPrimary,
                              ),
                              borderRadius: BorderRadius.circular(12),
                            ),
                            enabledBorder: OutlineInputBorder(
                              borderSide: const BorderSide(
                                color: Colors.transparent,
                              ),
                              borderRadius: BorderRadius.circular(12),
                            ),
                            filled: true,
                            fillColor:
                                color.button.bgPrimary.withValues(alpha: 0.1),
                            border: OutlineInputBorder(
                              borderSide:
                                  BorderSide(color: color.button.bgPrimary),
                              borderRadius: BorderRadius.circular(12),
                            ),
                          ),
                          style: textStyle.body.rBody16
                              ?.copyWith(color: Colors.white),
                        ),
                        SizedBox(height: 16.h),
                        GestureDetector(
                          onTap: () => _selectDate(context),
                          child: AbsorbPointer(
                            child: TextField(
                              controller: _dobController,
                              decoration: InputDecoration(
                                labelText: 'Date of Birth',
                                labelStyle: textStyle.body.rBody14,
                                focusedBorder: OutlineInputBorder(
                                  borderSide: BorderSide(
                                    color: color.button.bgPrimary,
                                  ),
                                  borderRadius: BorderRadius.circular(12),
                                ),
                                enabledBorder: OutlineInputBorder(
                                  borderSide: const BorderSide(
                                    color: Colors.transparent,
                                  ),
                                  borderRadius: BorderRadius.circular(12),
                                ),
                                hoverColor: color.button.bgPrimary,
                                filled: true,
                                fillColor: color.button.bgPrimary
                                    .withValues(alpha: 0.1),
                                border: OutlineInputBorder(
                                  borderSide:
                                      BorderSide(color: color.button.bgPrimary),
                                  borderRadius: BorderRadius.circular(12),
                                ),
                              ),
                              style: textStyle.body.rBody16
                                  ?.copyWith(color: Colors.white),
                            ),
                          ),
                        ),
                        SizedBox(height: 16.h),
                        DropdownButtonFormField<String>(
                          value: _selectedCountry,
                          decoration: InputDecoration(
                            labelText: 'Timezone (Country)',
                            labelStyle: textStyle.body.rBody14,
                            focusedBorder: OutlineInputBorder(
                              borderSide: BorderSide(
                                color: color.button.bgPrimary,
                              ),
                              borderRadius: BorderRadius.circular(12),
                            ),
                            enabledBorder: OutlineInputBorder(
                              borderSide: const BorderSide(
                                color: Colors.transparent,
                              ),
                              borderRadius: BorderRadius.circular(12),
                            ),
                            filled: true,
                            fillColor: color.button.bgPrimary.withValues(
                              alpha: 0.1,
                            ),
                            border: OutlineInputBorder(
                              borderSide: BorderSide(
                                color: color.button.bgPrimary,
                              ),
                              borderRadius: BorderRadius.circular(12),
                            ),
                          ),
                          dropdownColor: color.bgColors.bgWarmBlack,
                          style: textStyle.body.rBody16
                              .copyWith(color: Colors.white),
                          items: countryTimezones.keys.map((String country) {
                            return DropdownMenuItem<String>(
                              value: country,
                              child: Text(
                                country,
                                style: textStyle.body.rBody16
                                    .copyWith(color: Colors.white),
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
                    ),
                  ),
          );
        },
      ),
    );
  }
}
