// Stable identifier for the four flow categories. Replaces the stringly-typed
// `String categoryId` that used to flow through `FlowDefinition`,
// `IntentRouter`, and `CategoryRegistry`. Adding a new category is one new
// enum value plus a switch-arm — the analyzer surfaces every place that
// needs to handle it.
enum CategoryId {
  social,
  finance,
  tasks,
  relax;

  // Stable wire/serialization form. Used as the registry key and is what the
  // OpenAI intent classifier returns. Keep in sync with the schema enum in
  // `OpenAiIntentExtractor._schema`.
  String get id => switch (this) {
        CategoryId.social => 'social',
        CategoryId.finance => 'finance',
        CategoryId.tasks => 'tasks',
        CategoryId.relax => 'relax',
      };

  static CategoryId? tryFromId(String id) => switch (id) {
        'social' => CategoryId.social,
        'finance' => CategoryId.finance,
        'tasks' => CategoryId.tasks,
        'relax' => CategoryId.relax,
        _ => null,
      };
}
