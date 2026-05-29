import 'package:common_base/common_base.dart';
import 'package:flutter/material.dart';
import 'package:health_sports/health_sports.dart';

class WhoopSync extends StatefulWidget {
  const WhoopSync({
    required this.router,
    super.key,
  });

  final WhoopSyncRouter router;

  @override
  State<WhoopSync> createState() => _WhoopSyncState();
}

class _WhoopSyncState extends State<WhoopSync> {
  final TextEditingController _emailController = TextEditingController();
  ValidationState _emailValidationState = ValidationState.normal;
  bool _showAccountAdded = false;

  static final _emailRegex = RegExp(
    r'^[a-zA-Z0-9._%+-]+@[a-zA-Z0-9.-]+\.[a-zA-Z]{2,}$',
  );

  bool _isValidEmail(String email) => _emailRegex.hasMatch(email.trim());

  void _onEmailChanged(String _) {
    if (_emailValidationState != ValidationState.normal) {
      setState(() => _emailValidationState = ValidationState.normal);
    }
  }

  void _onProceed(BuildContext context) {
    final email = _emailController.text.trim();
    if (email.isEmpty || !_isValidEmail(email)) {
      setState(() => _emailValidationState = ValidationState.invalid);
      return;
    }

    context.read<WhoopUrlBloc>().add(
          const SetWhoopUrlEvent(),
        );
  }

  @override
  void dispose() {
    _emailController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final colors = context.themes.colors;
    final textStyle = context.themes.textStyles;
    final image = Assets.images;
    final locale = context.healthLocale;
    return DiScopeWidget(
      module: const WhoopDiModule(),
      child: BlocDisposer<WhoopUrlBloc>(
        create: (_) => const WhoopDiModule().get<WhoopUrlBloc>(),
        builder: (_, bloc) {
          return BlocProvider<WhoopUrlBloc>(
            create: (_) => bloc,
            child: BlocConsumer<WhoopUrlBloc, WhoopUrlState>(
              listenWhen: (prev, curr) =>
                  prev.error != curr.error || prev.status != curr.status,
              listener: (context, state) async {
                if (state.status.isSuccess) {
                  final url = state.url?.url;
                  if (url != null && context.mounted) {
                    await widget.router.navigateToWhoopWebView(context, url);
                    if (context.mounted) {
                      setState(() => _showAccountAdded = true);
                    }
                  }
                } else if (state.status.isError) {
                  ScaffoldMessenger.of(context).showSnackBar(
                    SnackBar(
                      content: const Text(
                        'An unknown error occurred with server',
                      ),
                      backgroundColor: colors.button.bgPrimary,
                      duration: const Duration(seconds: 3),
                    ),
                  );
                }
              },
              builder: (context, state) {
                if (_showAccountAdded) {
                  return Expanded(
                    child: AccountAdded(
                      isSuccess: true,
                      title: locale.connectionPending,
                      goDashboard: () => widget.router.back(context),
                    ),
                  );
                }
                return Expanded(
                  child: LayoutBuilder(
                    builder: (context, constraints) {
                      return SingleChildScrollView(
                        child: ConstrainedBox(
                          constraints: BoxConstraints(
                            minHeight: constraints.maxHeight,
                          ),
                          child: IntrinsicHeight(
                            child: Column(
                              crossAxisAlignment: CrossAxisAlignment.start,
                              spacing: 22.h,
                              children: [
                                Padding(
                                  padding: EdgeInsets.only(
                                    bottom: 16.h,
                                  ),
                                  child: image.whoopExpandd.image(
                                    width: 152.w,
                                    height: 41.h,
                                  ),
                                ),
                                Text(
                                  locale.linkToService,
                                  style: textStyle.heading.cDRHead36,
                                ),
                                SingleLine(
                                  width: double.infinity,
                                  height: 1,
                                  color: colors.daisyWareframeColors.lightGrey,
                                ),
                                Text(
                                  locale.linkToWhoopDescription,
                                  style: textStyle.body.sfMBody16,
                                ),
                                CustomInputField(
                                  controller: _emailController,
                                  label: locale.email,
                                  hintText: 'Liam@gmail.com',
                                  hintTextStyle:
                                      textStyle.body.oRBody14.copyWith(
                                    color: colors.inputField.hintTextColor,
                                  ),
                                  textStyle: textStyle.body.oRBody14.copyWith(
                                    color: colors.inputField.activeColor,
                                  ),
                                  bgColor: colors.inputField.bgActive,
                                  defaultBorderColor:
                                      colors.inputField.greyBorder,
                                  cursorColor: colors.inputField.cursorColor,
                                  validationState: _emailValidationState,
                                  errorText:
                                      'Please enter a valid email address',
                                  height: 52.h,
                                  onChanged: _onEmailChanged,
                                ),
                                const Spacer(),
                                CustomButton(
                                  onPressed: () => _onProceed(context),
                                  isLoading: state.status.isLoading,
                                  borderRadius: 40.r,
                                  buttonColor: colors.button.bgDark200,
                                  height: 71.h,
                                  width: double.infinity,
                                  child: Center(
                                    child: Text(
                                      'Connect',
                                      style: textStyle.body.sfMBody20.copyWith(
                                        color: colors.textColors.textWhite,
                                      ),
                                    ),
                                  ),
                                ),
                              ],
                            ),
                          ),
                        ),
                      );
                    },
                  ),
                );
              },
            ),
          );
        },
      ),
    );
  }
}
