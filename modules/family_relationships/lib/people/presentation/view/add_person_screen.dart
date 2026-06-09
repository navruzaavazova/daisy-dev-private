import 'dart:io';

import 'package:common_base/common_base.dart';
import 'package:family_relationships/localization/localization.dart';
import 'package:family_relationships/people/di/people_di_module.dart';
import 'package:family_relationships/people/presentation/bloc/create_person_bloc.dart';
import 'package:family_relationships/people/presentation/router/add_person_router.dart';
import 'package:family_relationships/people/presentation/widgets/add_person_success_sheet.dart';
import 'package:flutter/material.dart';
import 'package:image_picker/image_picker.dart';
import 'package:intl/intl.dart';
import 'package:network/network.dart';

/// Add Member form — creates a person via `POST /relationships/people/`
/// (multipart, with an optional gallery avatar), then adds them to group
/// [groupId] via `POST /relationships/groups/{id}/members/add/`.
/// Owns its DI scope ([PeopleDiModule]) so it can be pushed standalone.
class AddPersonScreen extends StatelessWidget {
  const AddPersonScreen({
    required this.router,
    required this.categoryTitle,
    required this.groupId,
    this.module = const PeopleDiModule(),
    super.key,
  });

  final AddPersonRouter router;

  /// Group label shown in the title / success sheet (e.g. "Family").
  final String categoryTitle;

  /// Group the new member is added to.
  final int groupId;
  final PeopleDiModule module;

  @override
  Widget build(BuildContext context) {
    return DiScopeWidget(
      module: module,
      child: BlocDisposer<CreatePersonBloc>(
        create: (context) => module.get<CreatePersonBloc>(),
        builder: (_, bloc) => BlocProvider<CreatePersonBloc>(
          create: (_) => bloc,
          child: _AddPersonView(
            router: router,
            categoryTitle: categoryTitle,
            groupId: groupId,
          ),
        ),
      ),
    );
  }
}

class _AddPersonView extends StatefulWidget {
  const _AddPersonView({
    required this.router,
    required this.categoryTitle,
    required this.groupId,
  });

  final AddPersonRouter router;
  final String categoryTitle;
  final int groupId;

  @override
  State<_AddPersonView> createState() => _AddPersonViewState();
}

class _AddPersonViewState extends State<_AddPersonView> {
  final _formKey = GlobalKey<FormState>();
  final _firstNameController = TextEditingController();
  final _lastNameController = TextEditingController();
  final _emailController = TextEditingController();
  final _phoneController = TextEditingController();
  final _locationController = TextEditingController();
  final _notesController = TextEditingController();

  final _picker = ImagePicker();
  File? _avatarFile;
  DateTime? _birthday;

  @override
  void dispose() {
    _firstNameController.dispose();
    _lastNameController.dispose();
    _emailController.dispose();
    _phoneController.dispose();
    _locationController.dispose();
    _notesController.dispose();
    super.dispose();
  }

  String? _trimToNull(TextEditingController c) {
    final v = c.text.trim();
    return v.isEmpty ? null : v;
  }

  Future<void> _pickAvatar() async {
    final picked = await _picker.pickImage(
      source: ImageSource.gallery,
      imageQuality: 85,
    );
    if (picked == null || !mounted) return;
    setState(() => _avatarFile = File(picked.path));
  }

  Future<void> _pickBirthday() async {
    final picked = await showDateSheet(
      context,
      initialDate: _birthday,
      title: 'Birthday',
      subtitle: 'Select a date of birth',
    );
    if (picked == null || !mounted) return;
    setState(() => _birthday = picked);
  }

  void _submit() {
    if (!(_formKey.currentState?.validate() ?? false)) return;
    context.read<CreatePersonBloc>().add(
          SubmitCreatePersonEvent(
            groupId: widget.groupId,
            firstName: _firstNameController.text.trim(),
            lastName: _trimToNull(_lastNameController),
            email: _trimToNull(_emailController),
            phone: _trimToNull(_phoneController),
            avatarPath: _avatarFile?.path,
            birthday: _birthday == null
                ? null
                : DateFormat('yyyy-MM-dd').format(_birthday!),
            location: _trimToNull(_locationController),
            notes: _trimToNull(_notesController),
          ),
        );
  }

  Future<void> _onSuccess() async {
    await AddPersonSuccessSheet.show(context, categoryTitle: widget.categoryTitle);
    if (!mounted) return;
    widget.router.backWithSuccess(context);
  }

  @override
  Widget build(BuildContext context) {
    final colors = context.themes.colors;
    final locale = context.familyLocale;

    return Scaffold(
      backgroundColor: colors.bgColors.bgWeak50,
      appBar: MainTopBar(
        title: locale.addMember,
        onBackPressed: () => widget.router.back(context),
      ),
      body: BlocConsumer<CreatePersonBloc, CreatePersonState>(
        listenWhen: (prev, curr) => prev.status != curr.status,
        listener: (context, state) {
          if (state.status.isSuccess) {
            _onSuccess();
          } else if (state.status.isError) {
            context.showFailureSnackBar(
              state.error ?? const CustomFailure(title: 'Something went wrong'),
            );
          }
        },
        builder: (context, state) {
          return Column(
            children: [
              Expanded(
                child: SingleChildScrollView(
                  padding: EdgeInsets.fromLTRB(20.w, 16.h, 20.w, 24.h),
                  child: Form(
                    key: _formKey,
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Center(
                          child: _AvatarPicker(
                            file: _avatarFile,
                            onTap: _pickAvatar,
                          ),
                        ),
                        SizedBox(height: 24.h),
                        // TODO(l10n): add first/last name + birthday/location/
                        // notes keys to the family locale.
                        _LabeledField(
                          label: 'First Name',
                          hint: 'Enter first name',
                          icon: Icons.person_outline,
                          controller: _firstNameController,
                          textInputAction: TextInputAction.next,
                          validator: (v) => (v == null || v.trim().isEmpty)
                              ? locale.nameRequired
                              : null,
                        ),
                        SizedBox(height: 20.h),
                        _LabeledField(
                          label: 'Last Name',
                          hint: 'Enter last name',
                          icon: Icons.person_outline,
                          controller: _lastNameController,
                          textInputAction: TextInputAction.next,
                        ),
                        SizedBox(height: 20.h),
                        _LabeledField(
                          label: locale.emailAddress,
                          hint: locale.emailHint,
                          icon: Icons.mail_outline,
                          controller: _emailController,
                          keyboardType: TextInputType.emailAddress,
                          textInputAction: TextInputAction.next,
                        ),
                        SizedBox(height: 20.h),
                        _LabeledField(
                          label: locale.phoneNumber,
                          hint: locale.phoneHint,
                          icon: Icons.phone_outlined,
                          controller: _phoneController,
                          keyboardType: TextInputType.phone,
                          textInputAction: TextInputAction.next,
                        ),
                        SizedBox(height: 20.h),
                        _TapField(
                          label: 'Birthday',
                          hint: 'Select a date',
                          icon: Icons.cake_outlined,
                          value: _birthday == null
                              ? null
                              : DateFormat('d MMM yyyy').format(_birthday!),
                          onTap: _pickBirthday,
                        ),
                        SizedBox(height: 20.h),
                        _LabeledField(
                          label: 'Location',
                          hint: 'Enter location',
                          icon: Icons.location_on_outlined,
                          controller: _locationController,
                          textInputAction: TextInputAction.next,
                        ),
                        SizedBox(height: 20.h),
                        _LabeledField(
                          label: 'Notes',
                          hint: 'Add notes',
                          icon: Icons.sticky_note_2_outlined,
                          controller: _notesController,
                          maxLines: 3,
                          textInputAction: TextInputAction.newline,
                        ),
                      ],
                    ),
                  ),
                ),
              ),
              Padding(
                padding: EdgeInsets.fromLTRB(20.w, 8.h, 20.w, 16.h),
                child: ListenableBuilder(
                  // Save stays disabled until first + last name are filled.
                  listenable: Listenable.merge(
                    [_firstNameController, _lastNameController],
                  ),
                  builder: (context, _) {
                    final canSubmit =
                        _firstNameController.text.trim().isNotEmpty &&
                            _lastNameController.text.trim().isNotEmpty;
                    return PrimarySolidButton(
                      label: locale.save,
                      isLoading: state.isSubmitting,
                      onPressed: canSubmit ? _submit : null,
                    );
                  },
                ),
              ),
            ],
          );
        },
      ),
    );
  }
}

/// Circular avatar with a camera badge — taps open the gallery.
class _AvatarPicker extends StatelessWidget {
  const _AvatarPicker({required this.file, required this.onTap});

  final File? file;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    final colors = context.themes.colors;
    final size = 96.r;
    return GestureDetector(
      behavior: HitTestBehavior.opaque,
      onTap: onTap,
      child: SizedBox(
        width: size,
        height: size,
        child: Stack(
          children: [
            Container(
              width: size,
              height: size,
              clipBehavior: Clip.antiAlias,
              alignment: Alignment.center,
              decoration: BoxDecoration(
                color: colors.bgColors.bgWhite,
                shape: BoxShape.circle,
                border:
                    Border.all(color: colors.containerColors.strokeSoftBorder),
              ),
              child: file != null
                  ? Image.file(file!,
                      width: size, height: size, fit: BoxFit.cover)
                  : Icon(
                      Icons.person_outline,
                      size: 40.sp,
                      color: colors.textColors.textGrey700,
                    ),
            ),
            Positioned(
              right: 0,
              bottom: 0,
              child: Container(
                width: 30.r,
                height: 30.r,
                alignment: Alignment.center,
                decoration: BoxDecoration(
                  color: colors.textColors.textBrand700,
                  shape: BoxShape.circle,
                  border: Border.all(color: colors.bgColors.bgWeak50, width: 2),
                ),
                child: Icon(
                  Icons.photo_camera_outlined,
                  size: 16.sp,
                  color: colors.bgColors.bgWhite,
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}

/// Read-only field that opens a picker on tap (used for the birthday).
class _TapField extends StatelessWidget {
  const _TapField({
    required this.label,
    required this.hint,
    required this.icon,
    required this.value,
    required this.onTap,
  });

  final String label;
  final String hint;
  final IconData icon;
  final String? value;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    final colors = context.themes.colors;
    final textStyles = context.themes.textStyles;
    final hasValue = value != null && value!.isNotEmpty;

    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          label,
          style: textStyles.body.mBody20
              .copyWith(color: colors.textColors.textStaticBlack),
        ),
        SizedBox(height: 10.h),
        GestureDetector(
          behavior: HitTestBehavior.opaque,
          onTap: onTap,
          child: Container(
            height: 58.h,
            padding: EdgeInsets.symmetric(horizontal: 16.w),
            decoration: BoxDecoration(
              color: colors.bgColors.bgWhite,
              borderRadius: BorderRadius.circular(16.r),
              border:
                  Border.all(color: colors.containerColors.strokeSoftBorder),
            ),
            child: Row(
              children: [
                Container(
                  width: 34.r,
                  height: 34.r,
                  decoration: BoxDecoration(
                    color: colors.bgColors.bgWeak50,
                    shape: BoxShape.circle,
                  ),
                  child: Icon(icon,
                      size: 18.sp, color: colors.textColors.textGrey800),
                ),
                SizedBox(width: 12.w),
                Text(
                  hasValue ? value! : hint,
                  style: textStyles.body.mBody20.copyWith(
                    color: hasValue
                        ? colors.textColors.textStaticBlack
                        : colors.textColors.textGrey700,
                  ),
                ),
              ],
            ),
          ),
        ),
      ],
    );
  }
}

class _LabeledField extends StatelessWidget {
  const _LabeledField({
    required this.label,
    required this.hint,
    required this.icon,
    required this.controller,
    this.keyboardType,
    this.textInputAction,
    this.validator,
    this.maxLines = 1,
  });

  final String label;
  final String hint;
  final IconData icon;
  final TextEditingController controller;
  final TextInputType? keyboardType;
  final TextInputAction? textInputAction;
  final String? Function(String?)? validator;
  final int maxLines;

  @override
  Widget build(BuildContext context) {
    final colors = context.themes.colors;
    final textStyles = context.themes.textStyles;

    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          label,
          style: textStyles.body.mBody20
              .copyWith(color: colors.textColors.textStaticBlack),
        ),
        SizedBox(height: 10.h),
        Container(
          padding: EdgeInsets.symmetric(horizontal: 16.w),
          decoration: BoxDecoration(
            color: colors.bgColors.bgWhite,
            borderRadius: BorderRadius.circular(16.r),
            border: Border.all(color: colors.containerColors.strokeSoftBorder),
          ),
          child: Row(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Padding(
                padding: EdgeInsets.only(top: 12.h),
                child: Container(
                  width: 34.r,
                  height: 34.r,
                  decoration: BoxDecoration(
                    color: colors.bgColors.bgWeak50,
                    shape: BoxShape.circle,
                  ),
                  child: Icon(icon,
                      size: 18.sp, color: colors.textColors.textGrey800),
                ),
              ),
              SizedBox(width: 12.w),
              Expanded(
                child: TextFormField(
                  controller: controller,
                  keyboardType: keyboardType,
                  textInputAction: textInputAction,
                  validator: validator,
                  maxLines: maxLines,
                  style: textStyles.body.mBody20
                      .copyWith(color: colors.textColors.textStaticBlack),
                  decoration: InputDecoration(
                    isCollapsed: true,
                    contentPadding: EdgeInsets.symmetric(vertical: 18.h),
                    border: InputBorder.none,
                    hintText: hint,
                    hintStyle: textStyles.body.rBody16
                        .copyWith(color: colors.textColors.textGrey700),
                  ),
                ),
              ),
            ],
          ),
        ),
      ],
    );
  }
}
