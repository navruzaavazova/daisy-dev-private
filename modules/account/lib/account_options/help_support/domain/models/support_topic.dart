/// Тема обращения в поддержку. [slug] уходит на бэкенд, [label] показывается
/// в дропдауне формы.
enum SupportTopic {
  general('general', 'General question'),
  account('account', 'Account & profile'),
  billing('billing', 'Billing & subscription'),
  technical('technical', 'Technical issue'),
  feedback('feedback', 'Feedback & ideas');

  const SupportTopic(this.slug, this.label);

  final String slug;
  final String label;
}
