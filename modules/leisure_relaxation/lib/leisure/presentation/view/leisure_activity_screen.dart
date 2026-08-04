import 'package:common_base/common_base.dart';
import 'package:flutter/material.dart';
import 'package:leisure_relaxation/leisure_relaxation.dart';

/// История сессий отдыха: серверный фильтр по типу, пагинация и
/// редактирование по тапу.
class LeisureActivityScreen extends StatefulWidget {
  const LeisureActivityScreen({
    super.key,
    required this.router,
  });
  final LeisureActivityRouter router;

  @override
  State<LeisureActivityScreen> createState() => _LeisureActivityScreenState();
}

class _LeisureActivityScreenState extends State<LeisureActivityScreen> {
  RelaxationFilter _filter = RelaxationFilter.all;

  void _onFilterChanged(RelaxationFilter filter) {
    if (_filter == filter) return;
    setState(() => _filter = filter);
    _reload();
  }

  void _reload() => context.read<RelaxationSessionsBloc>().add(RelaxationSessionsQuery.event(filter: _filter));

  Future<void> _openSession(RelaxationSessionModel session) async {
    final isUpdated = await showEditSessionSheet(context, session);
    if (isUpdated != true || !mounted) return;
    _reload();
  }

  @override
  Widget build(BuildContext context) {
    final color = context.themes.colors;
    final locale = context.appLocale;

    return Scaffold(
      backgroundColor: color.bgColors.bgWeak50,
      appBar: MainTopBar(
        title: locale.relaxation,
        isNotificationEnabled: true,
        onNotificationTap: () => widget.router.navigateToNotifications(context),
        onBackPressed: () => widget.router.navigateToBack(context),
      ),
      body: SafeArea(
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            SizedBox(height: 16.h),
            RelaxationFilterBar(
              selected: _filter,
              onChanged: _onFilterChanged,
              padding: EdgeInsets.symmetric(horizontal: 20.w),
            ),
            SizedBox(height: 16.h),
            Expanded(
              child: SingleChildScrollView(
                padding: EdgeInsets.only(
                  left: 20.w,
                  right: 20.w,
                  bottom: 22.h,
                ),
                child: RelaxationSessionsList(
                  filter: _filter,
                  onSessionTap: _openSession,
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
