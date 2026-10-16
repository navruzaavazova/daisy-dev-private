// =============================================================================
// ВРЕМЕННАЯ ЗАГЛУШКА. Бэкенда под Help & Support (Endpoints.supportFaq /
// Endpoints.supportRequests) пока нет, поэтому экран работает на шаблонных
// данных из этого файла.
//
// Как убрать, когда появится API:
//   1. удалить этот файл и `export 'mock/mock.dart';` из data/data.dart;
//   2. в HelpSupportDiModule убрать тернарник вокруг HelpSupportRepository
//      (оставить только HelpSupportRepositoryImpl).
// Больше нигде на мок ссылок нет.
// =============================================================================

import 'package:account/account.dart';

/// Пока true — репозиторий подменяется моком. Единственный переключатель.
const bool kHelpSupportMockEnabled = true;

/// Имитация сетевой задержки, чтобы лоадеры на экране были видны.
const Duration _kMockDelay = Duration(milliseconds: 400);

class HelpSupportMockRepository implements HelpSupportRepository {
  const HelpSupportMockRepository();

  @override
  Future<List<FaqItemModel>> getFaq() async {
    await Future<void>.delayed(_kMockDelay);
    return _mockFaq;
  }

  @override
  Future<void> sendSupportRequest(SendSupportRequestParams params) async {
    await Future<void>.delayed(_kMockDelay);
  }
}

const List<FaqItemModel> _mockFaq = [
  FaqItemModel(
    id: 1,
    category: 'General question',
    question: 'What is Daisy and what can it do for me?',
    answer: 'Daisy is a personal AI assistant that keeps your work, family, health, finance and leisure in one '
        'place. It collects what you log, syncs your calendars and devices, and turns all of it into short daily '
        'summaries and suggestions.',
  ),
  FaqItemModel(
    id: 2,
    category: 'General question',
    question: 'How do I talk to Daisy?',
    answer: 'Tap the microphone on the dashboard and just say what happened or what you plan to do. Daisy turns '
        'your words into tasks, events, health records or notes and asks for confirmation before saving anything.',
  ),
  FaqItemModel(
    id: 3,
    category: 'Account & profile',
    question: 'How do I change my name, email or photo?',
    answer: 'Open Account → Edit profile. Change the fields you need and tap Save. Your email is also used for '
        'sign-in, so after changing it use the new address next time you log in.',
  ),
  FaqItemModel(
    id: 4,
    category: 'Account & profile',
    question: 'How do I delete my account?',
    answer: 'Send us a request from the form below with the topic "Account & profile". We delete the account and '
        'all related data within 30 days and confirm it by email.',
  ),
  FaqItemModel(
    id: 5,
    category: 'Billing & subscription',
    question: 'What do I get with Daisy Pro?',
    answer: 'Pro removes the limits on AI requests, unlocks full reports and data export, and gives you calendar '
        'and health-device sync without restrictions.',
  ),
  FaqItemModel(
    id: 6,
    category: 'Billing & subscription',
    question: 'How do I cancel my subscription?',
    answer: 'The subscription is billed by the App Store or Google Play, so cancel it in your store account '
        'settings. Pro stays active until the end of the paid period.',
  ),
  FaqItemModel(
    id: 7,
    category: 'Technical issue',
    question: 'My calendar or fitness tracker is not syncing. What should I do?',
    answer: 'Open Settings → Calendar Sync (or Health → Connections) and check that the permission is still '
        'granted. Reconnecting the account usually fixes it. If the data is still missing after a reconnect, '
        'write to us with the device model and the provider name.',
  ),
  FaqItemModel(
    id: 8,
    category: 'Technical issue',
    question: 'I am not getting notifications.',
    answer: 'Make sure notifications are allowed for Daisy in your system settings and that battery saving is not '
        'restricting the app in the background. After that reopen the app once so it can refresh its push token.',
  ),
  FaqItemModel(
    id: 9,
    category: 'General question',
    question: 'Is my data private?',
    answer: 'Your entries are stored on your account and are never sold. Read the details in Settings → Privacy '
        'Policy.',
  ),
  FaqItemModel(
    id: 10,
    category: 'General question',
    question: 'How fast will support answer me?',
    answer: 'We reply to the email you leave in the form below, usually within one business day.',
  ),
];
