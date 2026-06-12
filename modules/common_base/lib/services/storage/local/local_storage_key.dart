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
  isHealthNewUser,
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
}
