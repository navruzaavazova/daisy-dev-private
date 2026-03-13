import 'package:auth/auth.dart';
import 'package:flutter/material.dart';

class InteractScreen extends StatefulWidget {
  const InteractScreen({
    super.key,
    required this.router,
  });

  final InteractRouter router;

  @override
  State<InteractScreen> createState() => _InteractScreenState();
}

class _InteractScreenState extends State<InteractScreen> {
  @override
  Widget build(BuildContext context) {
    return const SizedBox.shrink();
  }
}
