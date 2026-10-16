class Endpoints {
  const Endpoints._();

  //Base Url
  static const prodBaseUrl = 'https://backend.aidaisy.ai';

  static const testBaseUrl = 'https://daisyai.jprq.site/';

  /// JWT Authentication
  static const refreshToken = '/api/v1/accounts/token/refresh/';
  static const verifyToken = '/api/v1/accounts/token/verify/';

  /// Manual Registration
  static const signUp = '/api/v1/accounts/register/';
  static const signIn = '/api/v1/accounts/token/';
  static const resendActivationLink = '/api/v1/accounts/resend-activation/';
  static const verifyEmailOtp = '/api/v1/accounts/email/verify-otp/';
  static const resendEmailOtp = '/api/v1/accounts/email/resend-otp/';

  /// Documentation
  static const documents = '/api/v1/legal/documents/';
  static String documentCurrent(String slug) => '/api/v1/legal/documents/$slug/current/';
  static const submitDocument = '/api/v1/onboarding/submit/';

  /// Auth with Apple and Google
  static const authApple = '/api/v1/accounts/auth/apple/';
  static const authGoogle = '/api/v1/accounts/auth/google/';

  /// Forgot Password
  static const requestResetPasswordOtp = '/api/v1/accounts/password/reset/request/';
  static const requestResetPasswordOtpResend = '/api/v1/accounts/password/reset/resend-otp/';
  static const verifyResetPasswordOtp = '/api/v1/accounts/password/reset/verify-otp/';
  static const resetPasswordConfirm = '/api/v1/accounts/password/reset/confirm/';

  ///Log out
  static const logOut = '/api/v1/accounts/logout/';

  ///Delete account
  static const accountsDelete = '/api/v1/accounts/delete/';

  ///Profile
  static const profileInfo = '/api/v1/accounts/profile/';
  static const profileUpdate = '/api/v1/accounts/profile/update/';

  ///Subscription
  static const subscriptionInfo = '/api/v1/billing/stripe/subscription/';
  static const stripePrice = '/api/v1/billing/stripe/prices/';
  static const stripeSecrets = '/api/v1/billing/stripe/secrets/';
  static const subscriptionCreate = '/api/v1/billing/stripe/subscription/';
  static const subscriptionResume = '/api/v1/billing/stripe/subscription/resume/';
  static const subscriptionCancel = '/api/v1/billing/stripe/subscription/cancel/';
  static const paymentMethodUpdate = '/api/v1/billing/stripe/payment-method/update/';
  static const invoiceUpcoming = '/api/v1/billing/stripe/invoice/upcoming/';
  static const stripeWebhook = '/api/v1/billing/stripe/subscription/webhook/';

  /// Права доступа: активна ли подписка и сколько ИИ-запросов осталось.
  /// Считает бэк — клиент только читает, репортить расход не нужно.
  static const aiEntitlements = '/api/v1/billing/revenuecat/entitlements/';

  //Google calendar
  static const calendarAuthCode = '/api/v1/accounts/auth/google/authorization-token/';
  static const calendarList = '/api/v1/calendars/google/';
  static const importGoogleCalendarEvents = '/api/v1/calendars/google/{calendar_id}/import-events/';
  static const googleCalendarSync = '/api/v1/calendars/google/{calendar_id}/sync/';
  static const googleCalendarUnSync = '/api/v1/calendars/google/{calendar_id}/unsync/';

  //Goals
  static const goals = '/api/v1/goals/';
  //Finance goals
  static const financeGoals = '/api/v1/finance/goals/';
  //Single finance goal (GET detail / PUT / PATCH / DELETE).
  static String financeGoalById(int id) => '/api/v1/finance/goals/$id/';
  //Adjust a goal's saved amount by a delta (PATCH { amount_change }).
  static String financeGoalProgress(int id) =>
      '/api/v1/finance/goals/$id/progress/';
  //Tasks
  static const tasks = '/api/v1/tasks/';
  //Events
  static const events = '/api/v1/events/';
  //Activities
  static const activities = '/api/v1/activities/';

  //Relaxation
  static const relaxationSessions = '/api/v1/relaxation/sessions/';
  static const relaxationGoals = '/api/v1/relaxation/goals/';
  static const relaxationStatistics = '/api/v1/relaxation/statistics/';
  static const relaxationDashboard = '/api/v1/relaxation/dashboard/';

  //Categories
  static const categories = '/api/v1/categories/';

  //Sub-categories
  static const subCategories = '/api/v1/sub-categories/';

  //Relationships
  static const connectionsList = '/api/v1/relationships/connections/';
  static const people = '/api/v1/relationships/people/';
  static const groups = '/api/v1/relationships/groups/';
  static const relationshipInteractions = '/api/v1/relationships/interactions/';
  static const relationshipsDashboard = '/api/v1/relationships/dashboard/';

  //Contacts
  static const contacts = '/api/v1/contacts/';
  static const contactsBulkCreate = '/api/v1/contacts/bulk-create/';
  static const contactsBulkDelete = '/api/v1/contacts/bulk-delete/';

  //Statistics
  static const dailyStats = '/api/v1/stats/';

  static const tasksStats = '/api/v1/stats/tasks/';

  static const commonStats = '/api/v1/stats/events/summary/';

  static const balanceStats = '/api/v1/stats/time-balance/';

  static const categoryStats = '/api/v1/stats/events/categories/';

  //Interaction Logs
  static const interactionLogs = '/api/v1/interaction-logs/';

  static const interactionLogsBulkDelete = '/api/v1/interaction-logs/bulk-delete/';

  //Voice Assistant
  static const voiceCrud = '/api/v1/assistant/voice-crud/';

  //Text Assistant
  static const textCrud = '/api/v1/assistant/text-crud/';

  //AI command jobs (async: submit -> poll status). See ai-endpoints guide.
  static const aiTextJobs = '/api/v1/assistant/text-jobs/';
  static const aiVoiceJobs = '/api/v1/assistant/voice-jobs/';
  // Shared status endpoint; append '{job_id}/'.
  static const aiJobs = '/api/v1/assistant/jobs/';

  //AI bridge (sync proxy to OpenAI; backend owns prompts).
  //See docs/ai-backend-migration-guide.md. Verify trailing-slash with backend.
  static const aiTranscribe = '/api/v1/ai/transcribe/';
  static const aiComplete = '/api/v1/ai/complete/';

  //AI Insights
  static const aiInsights = '/api/v1/ai-insights/';

  //Health Records
  static const healthRecords = '/api/v1/health/records/';

  //Push Notifications
  static const pushNotification = '/api/v1/push-notifications/devices/';

  //Notifications
  static const notifications = '/api/v1/notifications/';

  static String notificationRead(String notificationId) => '/api/v1/notifications/$notificationId/read';

  static const notificationsReadAll = '/api/v1/notifications/read-all';

  static const notificationsUnreadCount = '/api/v1/notifications/unread-count';

  //Reports
  /// Агрегат для экрана Reports: read-only GET с `?period=weekly|monthly|overall`.
  static const reports = '/api/v1/reports/';

  /// Старый эндпоинт с сохранением отчётов в БД. Переехал сюда, когда `/reports/`
  /// стал read-only агрегатом.
  static const reportsLegacy = '/api/v1/reports-legacy/';

  static const healthStats = '/api/v1/stats/health-sports/';

  static const subCategoryStats = '/api/v1/stats/sub-category/';

  //Garmin

  static const garminAuthUrl = '/api/v1/health/garmin/auth-url/';
  static const garminImportActivities = '/api/v1/health/garmin/import-activities/';
  static const garminSync = '/api/v1/health/garmin/sync/';
  static const garminUnsync = '/api/v1/health/garmin/unsync/';
  static const garminDisconnect = '/api/v1/health/garmin/disconnect/';

  //Whoop
  static const whoopAuthUrl = '/api/v1/health/whoop/auth-url/';
  static const whoopImportWorkouts = '/api/v1/health/whoop/import-workouts/';
  static const whoopSync = '/api/v1/health/whoop/sync/';
  static const whoopUnsync = '/api/v1/health/whoop/unsync/';
  static const whoopDisconnect = '/api/v1/health/whoop/disconnect/';

  //Health providers
  static const healthProvider = '/api/v1/health/health-data-providers/';

  //AI COMMAND DRAFTS
  //Example with draft id: /api/v1/assistant/drafts/{draft_id}/
  static const aiCommandDrafts = '/api/v1/assistant/drafts/';

  //CONFIRM
  //Example with confirm:  /api/v1/assistant/drafts/{draft_id}/confirm/
  static const confirm = 'confirm/';

  //OPERATIONS
  //Example with operations: /api/v1/assistant/drafts/{draft_id}/operations/
  //Example with operation index: /api/v1/assistant/drafts/{draft_id}/operations/{op_index}/
  static const operations = 'operations/';

  //Help & Support
  static const supportFaq = '/api/v1/support/faq/';
  static const supportRequests = '/api/v1/support/requests/';
}
