enum LocalStorageKey {
  profile,
  subscription,
  appleCalendarId,
  fcmToken,
  googleCalendarId,
  googleCalendarSync,
  isGoogleCalendarAuthorized,
  isAppleHealthSync,
  isGoogleFitSync,
  // Set the first time the finance category is opened, so its welcome screen
  // shows exactly once instead of on every visit.
  hasSeenFinanceWelcome,
  // Same one-time onboarding gate for the relaxation category.
  hasSeenRelaxWelcome,
  // And for health. Replaces the old `isHealthNewUser`, which was only ever
  // set on sign-up — anyone who signed in on a new device never saw the
  // welcome at all.
  hasSeenHealthWelcome,
  healthSyncSource,
  isGarminSynced,
  isWhoopSynced,
  garminProviderId,
  whoopProviderId,
  isGarminMain,
  isWhoopMain,
  workCalendarSyncEnabled,
  workCalendarSyncTargetId,
  workTaskEventMap,
  meetUpCalendarSyncEnabled,
  meetUpCalendarSyncTargetId,
  meetUpEventCalendarMap,
  // Shared destination calendar for all device-calendar mirroring (work tasks
  // and family meet-ups). The two *enabled* flags above stay independent so a
  // user can sync just one; the target calendar is a single shared choice.
  calendarSyncTargetId,

  // Cached projection of the user's current tasks/events, so the home summary
  // paints real content on the first frame instead of waiting on the network.
  homeSummarySnapshot,

  // Last AI-generated greeting/highlights, kept so an app launch reuses it
  // instead of paying for a regeneration on every cold start.
  homeSummaryResult,

  // Set when an account finishes sign-up, cleared the first time it has
  // anything to summarise. Distinguishes "your day is clear" from "you haven't
  // started yet" — which cannot be inferred from a cache, because an absent
  // cache also describes an established user who simply upgraded.
  //
  // Absent means "not a fresh sign-up", so every unknown falls to the
  // established-user copy. See HomeSummaryState.isFirstRun.
  homeSummaryFirstRunPending,

  // Bookkeeping for the Apple Health / Google Fit → backend import: the last
  // sync time plus, per already-uploaded time bucket, the activity id, its
  // owner and which measurements are attached. See HealthSyncStore.
  //
  // Local state is the fast path only — `custom_activity_id` is unique server
  // side, so a lost store can never produce duplicates, just an extra reseed.
  appleHealthSyncState,
  googleFitSyncState,

  // Daily step count above which a day counts toward the dashboard's Health
  // ring ("active days out of 7"). User-editable; defaults to 7,000. There is
  // no backend equivalent, so this is the only place the goal exists.
  healthDailyStepGoal,

  // Step totals for days that have already ended, keyed `yyyy-mm-dd`. The ring
  // needs seven days and the stats feed has no per-day series, so each day is a
  // separate request — but a finished day's total never changes, so only the
  // current day is ever re-fetched. See HealthDayStepsCache.
  healthDailyStepsCache,
}
