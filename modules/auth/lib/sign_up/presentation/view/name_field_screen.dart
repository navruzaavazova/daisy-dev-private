import 'dart:async';

import 'package:auth/auth.dart';
import 'package:flutter/material.dart';

class NameFieldScreen extends StatefulWidget {
  const NameFieldScreen({
    super.key,
    required this.router,
    this.onPetalSizeChanged,
  });

  final NameFieldRouter router;
  final ValueChanged<double>? onPetalSizeChanged;

  @override
  State<NameFieldScreen> createState() => _NameFieldScreenState();
}

enum _NameFieldPhase { intro, form }

class _NameFieldScreenState extends State<NameFieldScreen> {
  _NameFieldPhase _phase = _NameFieldPhase.intro;
  final _nameController = TextEditingController();
  bool _hasName = false;
  Timer? _introTimer;
  double _lastNotifiedPetalSize = 0;

  @override
  void initState() {
    super.initState();
    _nameController.addListener(_onNameChanged);
    _introTimer = Timer(const Duration(seconds: 3), _advanceToForm);
  }

  @override
  void didChangeDependencies() {
    super.didChangeDependencies();
    _scheduleNotifyPetalSize();
  }

  void _scheduleNotifyPetalSize() {
    final keyboardHeight = MediaQuery.of(context).viewInsets.bottom;
    final targetSize = _phase == _NameFieldPhase.intro
        ? 200.0
        : (keyboardHeight > 0 ? 130.0 : 200.0);
    if (targetSize == _lastNotifiedPetalSize) return;
    _lastNotifiedPetalSize = targetSize;
    WidgetsBinding.instance.addPostFrameCallback((_) {
      if (mounted) widget.onPetalSizeChanged?.call(targetSize);
    });
  }

  void _advanceToForm() {
    if (!mounted) return;
    setState(() => _phase = _NameFieldPhase.form);
    _scheduleNotifyPetalSize();
  }

  void _onNameChanged() {
    final hasText = _nameController.text.trim().isNotEmpty;
    if (hasText != _hasName) setState(() => _hasName = hasText);
  }

  @override
  void dispose() {
    _nameController.removeListener(_onNameChanged);
    _nameController.dispose();
    _introTimer?.cancel();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return AnimatedSwitcher(
      duration: const Duration(milliseconds: 500),
      transitionBuilder: (child, anim) =>
          FadeTransition(opacity: anim, child: child),
      child: SizedBox.expand(
        key: ValueKey(_phase),
        child: _phase == _NameFieldPhase.intro
            ? const NameFieldIntroContent()
            : NameFieldFormContent(
                controller: _nameController,
                hasName: _hasName,
                onContinue: () => widget.router.navigateToVoice(context),
              ),
      ),
    );
  }
}
