import 'package:common_base/common_base.dart';
import 'package:family_relationships/localization/localization.dart';
import 'package:family_relationships/people/di/people_di_module.dart';
import 'package:family_relationships/people/domain/model/relationship_type.dart';
import 'package:family_relationships/people/presentation/bloc/create_person_bloc.dart';
import 'package:family_relationships/people/presentation/router/add_person_router.dart';
import 'package:family_relationships/people/presentation/widgets/add_person_success_sheet.dart';
import 'package:flutter/material.dart';
import 'package:network/network.dart';

/// Add Member form — creates a person via `POST /relationships/people/`, then
/// links them to [categoryTitle] via `POST /relationships/connections/`.
/// Owns its DI scope ([PeopleDiModule]) so it can be pushed standalone.
class AddPersonScreen extends StatelessWidget {
  const AddPersonScreen({
    required this.router,
    required this.categoryTitle,
    this.module = const PeopleDiModule(),
    super.key,
  });

  final AddPersonRouter router;

  /// Category the new member is added to (e.g. "Family"); maps to the
  /// connection `type`.
  final String categoryTitle;
  final PeopleDiModule module;

  @override
  Widget build(BuildContext context) {
    return DiScopeWidget(
      module: module,
      child: BlocDisposer<CreatePersonBloc>(
        create: (context) => module.get<CreatePersonBloc>(),
        builder: (_, bloc) => BlocProvider<CreatePersonBloc>(
          create: (_) => bloc,
          child: _AddPersonView(router: router, categoryTitle: categoryTitle),
        ),
      ),
    );
  }
}

class _AddPersonView extends StatefulWidget {
  const _AddPersonView({required this.router, required this.categoryTitle});

  final AddPersonRouter router;
  final String categoryTitle;

  @override
  State<_AddPersonView> createState() => _AddPersonViewState();
}

class _AddPersonViewState extends State<_AddPersonView> {
  final _formKey = GlobalKey<FormState>();
  final _nameController = TextEditingController();
  final _emailController = TextEditingController();
  final _phoneController = TextEditingController();
  final _avatarController = TextEditingController();

  @override
  void dispose() {
    _nameController.dispose();
    _emailController.dispose();
    _phoneController.dispose();
    _avatarController.dispose();
    super.dispose();
  }

  String? _trimToNull(TextEditingController c) {
    final v = c.text.trim();
    return v.isEmpty ? null : v;
  }

  void _submit() {
    if (!(_formKey.currentState?.validate() ?? false)) return;
    context.read<CreatePersonBloc>().add(
          SubmitCreatePersonEvent(
            name: _nameController.text.trim(),
            type: RelationshipType.fromLabel(widget.categoryTitle),
            email: _trimToNull(_emailController),
            phone: _trimToNull(_phoneController),
            avatar: _trimToNull(_avatarController),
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
                        _LabeledField(
                          label: locale.fullName,
                          hint: locale.fullNameHint,
                          icon: Icons.person_outline,
                          controller: _nameController,
                          textInputAction: TextInputAction.next,
                          validator: (v) => (v == null || v.trim().isEmpty)
                              ? locale.nameRequired
                              : null,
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
                        _LabeledField(
                          label: locale.avatarUrl,
                          hint: locale.avatarHint,
                          icon: Icons.image_outlined,
                          controller: _avatarController,
                          keyboardType: TextInputType.url,
                          textInputAction: TextInputAction.done,
                        ),
                      ],
                    ),
                  ),
                ),
              ),
              Padding(
                padding: EdgeInsets.fromLTRB(20.w, 8.h, 20.w, 16.h),
                child: PrimarySolidButton(
                  label: locale.save,
                  isLoading: state.isSubmitting,
                  onPressed: _submit,
                ),
              ),
            ],
          );
        },
      ),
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
  });

  final String label;
  final String hint;
  final IconData icon;
  final TextEditingController controller;
  final TextInputType? keyboardType;
  final TextInputAction? textInputAction;
  final String? Function(String?)? validator;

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
              Expanded(
                child: TextFormField(
                  controller: controller,
                  keyboardType: keyboardType,
                  textInputAction: textInputAction,
                  validator: validator,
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
