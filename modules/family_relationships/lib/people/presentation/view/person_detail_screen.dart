import 'package:common_base/common_base.dart';
import 'package:family_relationships/people/di/people_di_module.dart';
import 'package:family_relationships/people/domain/model/person_detail.dart';
import 'package:family_relationships/people/domain/model/person_interaction.dart';
import 'package:family_relationships/people/presentation/bloc/person_detail_bloc.dart';
import 'package:family_relationships/people/presentation/bloc/person_interactions_bloc.dart';
import 'package:family_relationships/people/presentation/router/person_detail_router.dart';
import 'package:flutter/material.dart';

/// Person (member) detail — profile, contact details, interaction history and
/// notes, loaded from `GET /relationships/people/{id}/`.
class PersonDetailScreen extends StatelessWidget {
  const PersonDetailScreen({
    required this.personId,
    required this.title,
    required this.router,
    this.relation,
    this.module = const PeopleDiModule(),
    super.key,
  });

  final int personId;

  /// Top-bar title (the group the member was opened from, e.g. "Parents").
  final String title;

  /// Optional relation label shown under the name (e.g. "Mother").
  final String? relation;

  final PersonDetailRouter router;
  final PeopleDiModule module;

  @override
  Widget build(BuildContext context) {
    return DiScopeWidget<PeopleDiModule>(
      module: module,
      builder: (context, module) => MultiBlocProvider(
        providers: [
          BlocProvider<PersonDetailBloc>(
            create: (_) => module.get<PersonDetailBloc>()
              ..add(FetchPersonDetailEvent(personId)),
          ),
          BlocProvider<PersonInteractionsBloc>(
            create: (_) => module.get<PersonInteractionsBloc>()
              ..add(FetchPersonInteractionsEvent(personId)),
          ),
        ],
        child: _PersonDetailView(
          personId: personId,
          title: title,
          relation: relation,
          router: router,
        ),
      ),
    );
  }
}

class _PersonDetailView extends StatefulWidget {
  const _PersonDetailView({
    required this.personId,
    required this.title,
    required this.relation,
    required this.router,
  });

  final int personId;
  final String title;
  final String? relation;
  final PersonDetailRouter router;

  @override
  State<_PersonDetailView> createState() => _PersonDetailViewState();
}

class _PersonDetailViewState extends State<_PersonDetailView> {
  final _notesController = TextEditingController();
  final _notesFocus = FocusNode();
  bool _notesSeeded = false;

  @override
  void dispose() {
    _notesController.dispose();
    _notesFocus.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final colors = context.themes.colors;

    return Scaffold(
      backgroundColor: colors.bgColors.bgWeak50,
      appBar: MainTopBar(
        title: widget.title,
        onBackPressed: () => widget.router.back(context),
        icon: Icon(
          Icons.more_horiz,
          size: 22.sp,
          color: colors.textColors.textStaticBlack,
        ),
      ),
      body: SafeArea(
        top: false,
        child: BlocBuilder<PersonDetailBloc, PersonDetailState>(
          builder: (context, state) {
            if (state.isLoading) {
              return const Center(
                child: ExcludeSemantics(child: CircularProgressIndicator()),
              );
            }
            if (state.status.isError || state.person == null) {
              return _ErrorState(
                onRetry: () => context
                    .read<PersonDetailBloc>()
                    .add(FetchPersonDetailEvent(widget.personId)),
              );
            }

            final person = state.person!;
            // Seed the notes field once from the loaded profile.
            if (!_notesSeeded) {
              _notesController.text = person.notes ?? '';
              _notesSeeded = true;
            }

            return SingleChildScrollView(
              padding: EdgeInsets.fromLTRB(20.w, 16.h, 20.w, 24.h),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  _ProfileCard(
                    person: person,
                    relation: widget.relation,
                    onNoteTap: () => _notesFocus.requestFocus(),
                  ),
                  SizedBox(height: 24.h),
                  _SectionTitle('Details'),
                  SizedBox(height: 14.h),
                  _DetailsList(person: person),
                  SizedBox(height: 24.h),
                  _SectionTitle('Interaction History'),
                  SizedBox(height: 14.h),
                  BlocBuilder<PersonInteractionsBloc,
                      PersonInteractionsState>(
                    builder: (context, state) => _InteractionHistory(
                      state: state,
                      onRetry: () => context
                          .read<PersonInteractionsBloc>()
                          .add(FetchPersonInteractionsEvent(widget.personId)),
                    ),
                  ),
                  SizedBox(height: 24.h),
                  _SectionTitle('Notes'),
                  SizedBox(height: 14.h),
                  _NotesField(
                    controller: _notesController,
                    focusNode: _notesFocus,
                  ),
                ],
              ),
            );
          },
        ),
      ),
    );
  }
}

class _SectionTitle extends StatelessWidget {
  const _SectionTitle(this.text);

  final String text;

  @override
  Widget build(BuildContext context) {
    final colors = context.themes.colors;
    return Text(
      text,
      style: context.themes.textStyles.heading.sfBHead48.copyWith(
        fontSize: 24.sp,
        color: colors.textColors.textStaticBlack,
      ),
    );
  }
}

class _ProfileCard extends StatelessWidget {
  const _ProfileCard({
    required this.person,
    required this.relation,
    required this.onNoteTap,
  });

  final PersonDetail person;
  final String? relation;
  final VoidCallback onNoteTap;

  @override
  Widget build(BuildContext context) {
    final colors = context.themes.colors;
    final textStyles = context.themes.textStyles;

    return Container(
      width: double.infinity,
      padding: EdgeInsets.all(18.r),
      decoration: BoxDecoration(
        color: colors.bgColors.bgWhite,
        borderRadius: BorderRadius.circular(20.r),
        border: Border.all(color: colors.containerColors.strokeSoftBorder),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            children: [
              _Avatar(person: person, size: 64.r),
              SizedBox(width: 16.w),
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  mainAxisSize: MainAxisSize.min,
                  children: [
                    Text(
                      person.displayName.isEmpty
                          ? 'Unnamed'
                          : person.displayName,
                      maxLines: 2,
                      overflow: TextOverflow.ellipsis,
                      style: textStyles.heading.sfBHead48.copyWith(
                        fontSize: 24.sp,
                        color: colors.textColors.textStaticBlack,
                      ),
                    ),
                    if (relation != null && relation!.isNotEmpty) ...[
                      SizedBox(height: 2.h),
                      Text(
                        relation!,
                        style: textStyles.body.rBody16.copyWith(
                          color: colors.textColors.textGrey700,
                        ),
                      ),
                    ],
                  ],
                ),
              ),
            ],
          ),
          SizedBox(height: 20.h),
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              _ProfileAction(
                icon: Icons.call,
                label: 'Call',
                color: colors.containerColors.sage,
                onTap: () {/* TODO(wire): launch tel:${person.phone} */},
              ),
              _ProfileAction(
                icon: Icons.chat_bubble_outline,
                label: 'Message',
                color: colors.containerColors.sky,
                onTap: () {/* TODO(wire): launch sms:${person.phone} */},
              ),
              _ProfileAction(
                icon: Icons.checklist_rounded,
                label: 'Plan',
                color: colors.containerColors.lavender,
                onTap: () {/* TODO(wire): open plan meet-up for this person */},
              ),
              _ProfileAction(
                icon: Icons.sticky_note_2_outlined,
                label: 'Note',
                color: colors.containerColors.olive,
                onTap: onNoteTap,
              ),
            ],
          ),
        ],
      ),
    );
  }
}

class _ProfileAction extends StatelessWidget {
  const _ProfileAction({
    required this.icon,
    required this.label,
    required this.color,
    required this.onTap,
  });

  final IconData icon;
  final String label;
  final Color color;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    final colors = context.themes.colors;
    return GestureDetector(
      behavior: HitTestBehavior.opaque,
      onTap: onTap,
      child: Column(
        mainAxisSize: MainAxisSize.min,
        children: [
          Container(
            width: 46.r,
            height: 46.r,
            alignment: Alignment.center,
            decoration: BoxDecoration(
              color: color.withValues(alpha: 0.45),
              borderRadius: BorderRadius.circular(14.r),
            ),
            child: Icon(
              icon,
              size: 22.sp,
              color: colors.textColors.textStaticBlack,
            ),
          ),
          SizedBox(height: 6.h),
          Text(
            label,
            style: context.themes.textStyles.body.rBody12
                .copyWith(color: colors.textColors.textGrey700),
          ),
        ],
      ),
    );
  }
}

class _DetailsList extends StatelessWidget {
  const _DetailsList({required this.person});

  final PersonDetail person;

  @override
  Widget build(BuildContext context) {
    final rows = <Widget>[
      if (person.email != null && person.email!.isNotEmpty)
        _DetailRow(icon: Icons.mail_outline, text: person.email!),
      if (person.location != null && person.location!.isNotEmpty)
        _DetailRow(icon: Icons.location_on_outlined, text: person.location!),
      if (_formatBirthday(person.birthday) != null)
        _DetailRow(
          icon: Icons.cake_outlined,
          text: _formatBirthday(person.birthday)!,
        ),
    ];

    if (rows.isEmpty) {
      return _InfoCard(text: 'No contact details yet.');
    }

    return Column(
      children: [
        for (var i = 0; i < rows.length; i++) ...[
          if (i > 0) SizedBox(height: 12.h),
          rows[i],
        ],
      ],
    );
  }
}

class _DetailRow extends StatelessWidget {
  const _DetailRow({required this.icon, required this.text});

  final IconData icon;
  final String text;

  @override
  Widget build(BuildContext context) {
    final colors = context.themes.colors;
    final textStyles = context.themes.textStyles;
    return Container(
      width: double.infinity,
      padding: EdgeInsets.symmetric(horizontal: 16.w, vertical: 16.h),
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
            alignment: Alignment.center,
            decoration: BoxDecoration(
              color: colors.containerColors.sage.withValues(alpha: 0.5),
              shape: BoxShape.circle,
            ),
            child: Icon(icon, size: 18.sp, color: colors.textColors.textGrey800),
          ),
          SizedBox(width: 12.w),
          Expanded(
            child: Text(
              text,
              maxLines: 1,
              overflow: TextOverflow.ellipsis,
              style: textStyles.body.mBody20.copyWith(
                fontSize: 16.sp,
                color: colors.textColors.textStaticBlack,
              ),
            ),
          ),
        ],
      ),
    );
  }
}

/// Vertical timeline of the person's recent interactions (from
/// `GET /relationships/interactions/`). The first dot is highlighted, the rest
/// muted; an "Upcoming" badge marks future-dated interactions.
class _InteractionHistory extends StatelessWidget {
  const _InteractionHistory({required this.state, required this.onRetry});

  final PersonInteractionsState state;
  final VoidCallback onRetry;

  @override
  Widget build(BuildContext context) {
    if (state.isLoading) {
      return Padding(
        padding: EdgeInsets.symmetric(vertical: 24.h),
        child: const Center(
          child: ExcludeSemantics(child: CircularProgressIndicator()),
        ),
      );
    }
    if (state.status.isError) {
      return _RetryCard(
        text: 'Could not load interactions.',
        onRetry: onRetry,
      );
    }
    if (state.isEmpty) {
      return _InfoCard(text: 'No interactions yet.');
    }

    final items = state.interactions;
    return Column(
      children: [
        for (var i = 0; i < items.length; i++)
          _TimelineRow(
            interaction: items[i],
            isFirst: i == 0,
            isLast: i == items.length - 1,
          ),
      ],
    );
  }
}

class _TimelineRow extends StatelessWidget {
  const _TimelineRow({
    required this.interaction,
    required this.isFirst,
    required this.isLast,
  });

  final PersonInteraction interaction;
  final bool isFirst;
  final bool isLast;

  @override
  Widget build(BuildContext context) {
    final colors = context.themes.colors;
    final dotColor = interaction.isUpcoming
        ? colors.containerColors.pastelBgColor
        : colors.textColors.textGrey300;

    return IntrinsicHeight(
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          Column(
            children: [
              Container(
                width: 44.r,
                height: 44.r,
                alignment: Alignment.center,
                decoration:
                    BoxDecoration(color: dotColor, shape: BoxShape.circle),
                child: Icon(
                  Icons.calendar_today,
                  size: 18.sp,
                  color: colors.bgColors.bgWhite,
                ),
              ),
              if (!isLast)
                Expanded(
                  child: _DashedVLine(color: colors.textColors.textGrey300),
                ),
            ],
          ),
          SizedBox(width: 14.w),
          Expanded(
            child: Padding(
              padding: EdgeInsets.only(bottom: isLast ? 0 : 14.h),
              child: _InteractionCard(interaction: interaction),
            ),
          ),
        ],
      ),
    );
  }
}

class _InteractionCard extends StatelessWidget {
  const _InteractionCard({required this.interaction});

  final PersonInteraction interaction;

  @override
  Widget build(BuildContext context) {
    final colors = context.themes.colors;
    final textStyles = context.themes.textStyles;
    final hasNote = interaction.note != null && interaction.note!.isNotEmpty;
    final hasLocation =
        interaction.location != null && interaction.location!.isNotEmpty;
    final dateText = _formatInteractionDate(interaction.dateTime);

    return Container(
      padding: EdgeInsets.symmetric(horizontal: 16.w, vertical: 16.h),
      decoration: BoxDecoration(
        color: colors.bgColors.bgWhite,
        borderRadius: BorderRadius.circular(16.r),
        border: Border.all(color: colors.containerColors.strokeSoftBorder),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Expanded(
                child: Text(
                  interaction.title,
                  style: textStyles.body.mBody24.copyWith(
                    fontSize: 17.sp,
                    fontWeight: FontWeight.w700,
                    color: colors.textColors.textStaticBlack,
                  ),
                ),
              ),
              if (interaction.isUpcoming) ...[
                SizedBox(width: 8.w),
                Text(
                  'Upcoming',
                  style: textStyles.body.sbBody12.copyWith(
                    color: colors.textColors.textTertiary600,
                  ),
                ),
              ],
            ],
          ),
          if (dateText != null) ...[
            SizedBox(height: 6.h),
            Text(
              dateText,
              style: textStyles.body.rBody14
                  .copyWith(color: colors.textColors.textGrey700),
            ),
          ],
          if (hasLocation) ...[
            SizedBox(height: 6.h),
            Text(
              interaction.location!,
              style: textStyles.body.rBody12
                  .copyWith(color: colors.textColors.textGrey700),
            ),
          ],
          if (hasNote) ...[
            SizedBox(height: 12.h),
            Divider(height: 1, color: colors.containerColors.strokeSoftBorder),
            SizedBox(height: 12.h),
            Text(
              interaction.note!,
              style: textStyles.body.rBody14
                  .copyWith(color: colors.textColors.textGrey700),
            ),
          ],
        ],
      ),
    );
  }
}

class _RetryCard extends StatelessWidget {
  const _RetryCard({required this.text, required this.onRetry});

  final String text;
  final VoidCallback onRetry;

  @override
  Widget build(BuildContext context) {
    final colors = context.themes.colors;
    final textStyles = context.themes.textStyles;
    return Container(
      width: double.infinity,
      padding: EdgeInsets.symmetric(vertical: 24.h, horizontal: 16.w),
      decoration: BoxDecoration(
        color: colors.bgColors.bgWhite,
        borderRadius: BorderRadius.circular(16.r),
        border: Border.all(color: colors.containerColors.strokeSoftBorder),
      ),
      child: Column(
        children: [
          Text(
            text,
            textAlign: TextAlign.center,
            style: textStyles.body.rBody14
                .copyWith(color: colors.textColors.textGrey700),
          ),
          SizedBox(height: 10.h),
          GestureDetector(
            behavior: HitTestBehavior.opaque,
            onTap: onRetry,
            child: Text(
              'Retry',
              style: textStyles.body.sbBody14
                  .copyWith(color: colors.textColors.textTertiary600),
            ),
          ),
        ],
      ),
    );
  }
}

class _DashedVLine extends StatelessWidget {
  const _DashedVLine({required this.color});

  final Color color;

  @override
  Widget build(BuildContext context) {
    return LayoutBuilder(
      builder: (context, constraints) {
        const dashH = 4.0;
        const gapH = 4.0;
        final count = (constraints.maxHeight / (dashH + gapH)).floor();
        return Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: List.generate(
            count < 0 ? 0 : count,
            (_) => Container(
              width: 1.4.w,
              height: dashH,
              margin: const EdgeInsets.symmetric(vertical: gapH / 2),
              color: color,
            ),
          ),
        );
      },
    );
  }
}

class _NotesField extends StatelessWidget {
  const _NotesField({required this.controller, required this.focusNode});

  final TextEditingController controller;
  final FocusNode focusNode;

  @override
  Widget build(BuildContext context) {
    final colors = context.themes.colors;
    final textStyles = context.themes.textStyles;
    return Container(
      padding: EdgeInsets.fromLTRB(16.w, 14.h, 12.w, 12.h),
      decoration: BoxDecoration(
        color: colors.bgColors.bgWhite,
        borderRadius: BorderRadius.circular(16.r),
        border: Border.all(color: colors.containerColors.strokeSoftBorder),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.end,
        children: [
          TextField(
            controller: controller,
            focusNode: focusNode,
            maxLines: 4,
            minLines: 3,
            style: textStyles.body.rBody16
                .copyWith(color: colors.textColors.textStaticBlack),
            decoration: InputDecoration(
              isCollapsed: true,
              border: InputBorder.none,
              hintText: 'Write or say here ...',
              hintStyle: textStyles.body.rBody16
                  .copyWith(color: colors.textColors.textGrey700),
            ),
          ),
          SizedBox(height: 8.h),
          // TODO(wire): persist notes (PATCH) + voice input.
          Container(
            width: 44.r,
            height: 44.r,
            alignment: Alignment.center,
            decoration: BoxDecoration(
              color: colors.containerColors.pastelBgColor,
              shape: BoxShape.circle,
            ),
            child: Icon(Icons.mic, size: 22.sp, color: colors.bgColors.bgWhite),
          ),
        ],
      ),
    );
  }
}

class _InfoCard extends StatelessWidget {
  const _InfoCard({required this.text});

  final String text;

  @override
  Widget build(BuildContext context) {
    final colors = context.themes.colors;
    final textStyles = context.themes.textStyles;
    return Container(
      width: double.infinity,
      padding: EdgeInsets.symmetric(vertical: 24.h, horizontal: 16.w),
      decoration: BoxDecoration(
        color: colors.bgColors.bgWhite,
        borderRadius: BorderRadius.circular(16.r),
        border: Border.all(color: colors.containerColors.strokeSoftBorder),
      ),
      child: Text(
        text,
        textAlign: TextAlign.center,
        style: textStyles.body.rBody14
            .copyWith(color: colors.textColors.textGrey700),
      ),
    );
  }
}

class _ErrorState extends StatelessWidget {
  const _ErrorState({required this.onRetry});

  final VoidCallback onRetry;

  @override
  Widget build(BuildContext context) {
    final colors = context.themes.colors;
    final textStyles = context.themes.textStyles;
    return Center(
      child: Column(
        mainAxisSize: MainAxisSize.min,
        children: [
          Text(
            'Could not load this member.',
            style: textStyles.body.rBody16
                .copyWith(color: colors.textColors.textGrey700),
          ),
          SizedBox(height: 12.h),
          GestureDetector(
            behavior: HitTestBehavior.opaque,
            onTap: onRetry,
            child: Text(
              'Retry',
              style: textStyles.body.sbBody14
                  .copyWith(color: colors.textColors.textTertiary600),
            ),
          ),
        ],
      ),
    );
  }
}

class _Avatar extends StatelessWidget {
  const _Avatar({required this.person, required this.size});

  final PersonDetail person;
  final double size;

  @override
  Widget build(BuildContext context) {
    final colors = context.themes.colors;
    final fallback = Container(
      width: size,
      height: size,
      alignment: Alignment.center,
      color: colors.containerColors.sage,
      child: Text(
        person.initials,
        style: context.themes.textStyles.body.mBody24.copyWith(
          fontSize: 20.sp,
          fontWeight: FontWeight.w600,
          color: colors.textColors.textStaticBlack,
        ),
      ),
    );

    return ClipOval(
      child: SizedBox(
        width: size,
        height: size,
        child: person.hasAvatar
            ? Image.network(
                person.avatarUrl!,
                width: size,
                height: size,
                fit: BoxFit.cover,
                errorBuilder: (_, __, ___) => fallback,
                loadingBuilder: (context, child, progress) =>
                    progress == null ? child : fallback,
              )
            : fallback,
      ),
    );
  }
}

const _fullMonths = [
  'January', 'February', 'March', 'April', 'May', 'June', //
  'July', 'August', 'September', 'October', 'November', 'December',
];

/// Formats an ISO birthday string ("2026-06-23") as "June 23"; null if absent
/// or unparseable.
String? _formatBirthday(String? iso) {
  if (iso == null || iso.isEmpty) return null;
  final date = DateTime.tryParse(iso);
  if (date == null) return null;
  return '${_fullMonths[date.month - 1]} ${date.day}';
}

String _two(int n) => n.toString().padLeft(2, '0');

/// Formats an interaction date as "January 04, 2026 at 12:00"; null if absent.
String? _formatInteractionDate(DateTime? date) {
  if (date == null) return null;
  final local = date.toLocal();
  return '${_fullMonths[local.month - 1]} ${_two(local.day)}, '
      '${local.year} at ${_two(local.hour)}:${_two(local.minute)}';
}
