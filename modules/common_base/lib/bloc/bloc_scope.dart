import 'package:common_base/common_base.dart';
import 'package:flutter/material.dart';

class BlocScope extends StatelessWidget {
  const BlocScope({
    required this.child,
    super.key,
    required this.diModule,
  });
  final Widget child;
  final CoreDiModule diModule;

  @override
  Widget build(BuildContext context) {
    return MultiBlocProvider(
      providers: [
        // BlocProvider(
        //   create: (context) => ProfileBloc(
        //     diModule.get<UserCase>(),
        //   ),
        // )
      ],
      child: child,
    );
  }
}