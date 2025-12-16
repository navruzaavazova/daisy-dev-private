import 'package:account/account.dart';
import 'package:auto_route/auto_route.dart';
import 'package:common_base/common_base.dart';
import 'package:flutter/material.dart';
import 'package:navigation/navigation.dart';

@RoutePage()
class EditProfileScreenWrapper extends StatelessWidget {
  const EditProfileScreenWrapper(
      {super.key, this.module = const ProfileDiModule()});
  final ProfileDiModule module;

  @override
  Widget build(BuildContext context) {
    return DiScopeWidget(
      module: module,
      child: BlocDisposer<EditProfileBloc>(
        create: (context) => module.get<EditProfileBloc>(),
        builder: (_, bloc) {
          return BlocProvider<EditProfileBloc>(
            create: (_) => bloc,
            child: EditProfileScreen(
              router: EditProfileRouterImpl(),
            ),
          );
        },
      ),
    );
  }
}
