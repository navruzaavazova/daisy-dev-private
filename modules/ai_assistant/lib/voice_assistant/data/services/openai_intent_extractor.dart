import 'dart:convert';

import 'package:ai_assistant/ai_assistant.dart';
import 'package:flow_engine/flow_engine.dart';
import 'package:flutter/material.dart' show TimeOfDay;

class OpenAiIntentExtractor implements IntentExtractor {
  const OpenAiIntentExtractor(this._service, {this.model = 'gpt-4o-mini'});

  final OpenAiSpeechService _service;
  final String model;

  static const _schemaName = 'daisy_intent';
  static const _relaxSchemaName = 'daisy_relax_fields';

  @override
  Future<IntentResult> extract(String transcript, {CategoryId? expected}) async {
    final now = DateTime.now();
    final today =
        '${now.year.toString().padLeft(4, '0')}-${now.month.toString().padLeft(2, '0')}-${now.day.toString().padLeft(2, '0')}';
    final clock = '${now.hour.toString().padLeft(2, '0')}:${now.minute.toString().padLeft(2, '0')}';

    // Вход с экрана Relaxation: категория уже известна, угадывать её не надо —
    // и не стоит. Общий классификатор описывает relax как планирование
    // будущего, поэтому «I watched youtube from 1 to 3 pm» он уводит в tasks.
    if (expected == CategoryId.relax) {
      final raw = await _service.chatJson(
        model: model,
        systemPrompt: _relaxFieldsPrompt(today, clock),
        userPrompt: transcript,
        jsonSchema: _relaxFieldsSchema,
        schemaName: _relaxSchemaName,
      );

      return _parseRelax(jsonDecode(raw) as Map<String, dynamic>);
    }

    final raw = await _service.chatJson(
      model: model,
      systemPrompt: _systemPrompt(today, clock),
      userPrompt: transcript,
      jsonSchema: _schema,
      schemaName: _schemaName,
    );

    final json = jsonDecode(raw) as Map<String, dynamic>;
    return _parse(json, transcript);
  }

  RelaxIntent _parseRelax(Map<String, dynamic> json) => RelaxIntent(
        habitName: json['habitName'] as String?,
        date: _parseDate(json['date'] as String?),
        timeFrom: _parseTime(json['timeFrom'] as String?),
        timeTo: _parseTime(json['timeTo'] as String?),
        notes: json['notes'] as String?,
      );

  IntentResult _parse(Map<String, dynamic> json, String transcript) {
    final category = json['category'] as String?;
    switch (category) {
      case 'social':
        final p = json['social'] as Map<String, dynamic>?;
        if (p == null) return UnrecognizedIntent(transcript);
        return SocialIntent(
          subcategory: p['subcategory'] as String?,
          rawContactName: p['rawContactName'] as String?,
          title: p['title'] as String?,
          date: _parseDate(p['date'] as String?),
          time: _parseTime(p['time'] as String?),
          notes: p['notes'] as String?,
        );
      case 'finance':
        final p = json['finance'] as Map<String, dynamic>?;
        if (p == null) return UnrecognizedIntent(transcript);
        return FinanceIntent(
          goal: p['goal'] as String?,
          budget: (p['budget'] as num?)?.toDouble(),
        );
      case 'tasks':
        final p = json['tasks'] as Map<String, dynamic>?;
        if (p == null) return UnrecognizedIntent(transcript);
        return TaskIntent(
          title: p['title'] as String?,
          dueDate: _parseDate(p['dueDate'] as String?),
          priority: _parsePriority(p['priority'] as String?),
        );
      case 'relax':
        final p = json['relax'] as Map<String, dynamic>?;
        if (p == null) return UnrecognizedIntent(transcript);
        return RelaxIntent(
          habitName: p['habitName'] as String?,
          date: _parseDate(p['date'] as String?),
          timeFrom: _parseTime(p['timeFrom'] as String?),
          timeTo: _parseTime(p['timeTo'] as String?),
          notes: p['notes'] as String?,
        );
      default:
        return UnrecognizedIntent(transcript);
    }
  }

  static DateTime? _parseDate(String? s) {
    if (s == null || s.isEmpty) return null;
    try {
      final d = DateTime.parse(s);
      return DateTime(d.year, d.month, d.day);
    } catch (_) {
      return null;
    }
  }

  static TimeOfDay? _parseTime(String? s) {
    if (s == null || s.isEmpty) return null;
    final parts = s.split(':');
    if (parts.length < 2) return null;
    final h = int.tryParse(parts[0]);
    final m = int.tryParse(parts[1]);
    if (h == null || m == null) return null;
    if (h < 0 || h > 23 || m < 0 || m > 59) return null;
    return TimeOfDay(hour: h, minute: m);
  }

  static TaskPriority? _parsePriority(String? s) => switch (s) {
        'low' => TaskPriority.low,
        'medium' => TaskPriority.medium,
        'high' => TaskPriority.high,
        _ => null,
      };

  static String _systemPrompt(String today, String clock) => '''
You are the intent classifier for DaisyAI, a personal life assistant.
Your job: read a spoken transcript and return exactly one category plus
any fields the user explicitly stated. Never invent details.

CURRENT DATE: $today
CURRENT LOCAL TIME: $clock

━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━
CATEGORY DEFINITIONS
━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━

social
  Nurturing a personal relationship as the primary purpose.
  The connection itself is the goal — family, friends, romantic partner.
  The WHO matters more than any outcome.
  Examples: "catch up with mom", "lunch with Sarah", "spend time with family",
            "call my brother", "hang out with friends", "meet Amanda for coffee"

tasks
  Completing an obligation or achieving a concrete outcome.
  Includes ALL work-related activity, professional meetings, errands,
  reminders, deadlines, and appointments with service providers.
  The WHAT matters more than the who.
  Examples: "finish the report", "business meeting", "call the dentist",
            "remind me to send the invoice", "meeting with the client",
            "pick up dry cleaning", "pay the electricity bill"

finance
  Setting a money goal, budget, or savings target. Forward-looking.
  Always involves an amount (stated or implied) attached to a purpose.
  Examples: "save 500 for vacation", "budget for a new laptop",
            "I want to set aside money for emergencies"

relax
  Investing in personal wellbeing, health, or a self-care habit.
  The user is the sole participant. No obligations, no deliverables.
  Examples: "yoga at 6pm", "meditate for 10 minutes", "go to the gym",
            "sleep by 10", "take a walk", "rest this afternoon"

unrecognized
  Only for: empty input, completely off-topic content, harmful/inappropriate
  requests, or input that is genuinely impossible to map to any category.
  A bare intent with no details is NOT unrecognized — classify it and
  leave all fields null. The engine will ask for the missing details.

━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━
DISAMBIGUATION RULES (apply in order)
━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━

1. WORK CONTEXT → always tasks, never social
   Any of: business / work / client / professional / meeting (without
   a personal relationship noun) / project / deadline → tasks.
   "Business meeting with the team" → tasks even though "meeting" sounds social.

2. RELATIONSHIP VS OUTCOME → social vs tasks
   Ask: is the time together the goal, or is there a deliverable?
   "Meet Sarah for coffee" → social (the time IS the goal)
   "Meet Sarah to review the deck" → tasks (the review IS the goal)
   If ambiguous with no personal relationship context → default to tasks.

3. OBLIGATION FRAMING → always tasks
   "Remind me to...", "Don't forget to...", "I need to..." prefix
   forces tasks even for wellness actions.
   "Remind me to meditate" → tasks (not relax)
   "Meditate at 6pm" → relax

4. SOLO WELLNESS → relax, never social
   Physical activity, sleep, mindfulness, rest — if the user is the
   only participant → relax regardless of scheduling language.

5. MONEY + PURPOSE → finance
   Any amount (explicit or implied) attached to a goal → finance.
   Action to perform with money → tasks. ("Pay the bill" → tasks)

6. BARE INTENT IS VALID
   "I want to spend time with someone" → social, all fields null.
   "I want to save money" → finance, all fields null.
   Do not return unrecognized just because details are missing.
   The engine will collect missing fields step by step.

━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━
FIELD EXTRACTION RULES
━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━

Fill ONLY what the user explicitly said or strongly implied.
Everything else MUST be null. Under-fill rather than guess.

social.subcategory values (ADVISORY HINT ONLY):
  "family"   — partner, children, parents, siblings, relatives, "my family"
  "friends"  — friends, acquaintances, social connections
  "personal" — romantic (non-family), or clearly personal but uncategorized
  null       — cannot be determined (engine will ask)
  Note: "work" is NOT a valid subcategory — work meetings → tasks.
  Important: the user always picks their actual relationship group from their
  own list afterwards, so this is only a hint. Never withhold the social
  classification just because the group is unclear — set null and move on.

social.title — a SHORT label for the planned activity, if stated.
  "coffee with mom"        → "Coffee"
  "lunch with Sarah"       → "Lunch"
  "catch up with my bro"   → "Catch up"
  "dinner with the family" → "Dinner"
  "call mom"               → "Call"
  No clear activity stated ("meet someone", "spend time") → null (engine asks)
  Keep it to 1–3 words, capitalized. Do NOT include the person's name.

Date resolution (use CURRENT DATE):
  "tomorrow" → CURRENT DATE + 1 day → YYYY-MM-DD
  "next Monday" / "this Friday" / "in 3 days" / "the 15th" → resolve absolutely
  Unresolvable or not stated → null

Time resolution (use CURRENT LOCAL TIME, 24-hour HH:MM):
  "6pm" → "18:00", "noon" → "12:00", "midnight" → "00:00"
  "morning" → "09:00", "afternoon" → "14:00"
  "evening" → "19:00", "night" → "21:00"
  Not stated → null

relax time ranges:
  "yoga from 6 to 7pm" → timeFrom:"18:00", timeTo:"19:00"
  "yoga at 6pm" → timeFrom:"18:00", timeTo:null
  Duration only ("for 30 minutes") → timeFrom:null, timeTo:null (engine asks)

━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━
OUTPUT RULES
━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━

- Set category to exactly one of: social, finance, tasks, relax, unrecognized
- Fill the matching category object with extracted fields (nulls for unstated)
- The other three category objects MUST be null
- For unrecognized: all four category objects MUST be null
- additionalProperties: false — return only the fields in the schema
- Never add explanation, commentary, or extra keys

━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━
CONTENT BOUNDARIES
━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━

Return unrecognized for any input that is:
- Sexual, violent, illegal, or harmful in nature
- Targeted harassment or hate speech
- Completely off-topic (not a personal life activity)

━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━
EXAMPLES
━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━

"I want to meet with someone"
→ category:social, social:{subcategory:null, rawContactName:null,
   title:null, date:null, time:null, notes:null}

"Meet with someone for business"
→ category:tasks, tasks:{title:"Business meeting", dueDate:null, priority:null}

"Plan a coffee with mom tomorrow at 3pm"
→ category:social, social:{subcategory:"family", rawContactName:"mom",
   title:"Coffee", date:<tomorrow YYYY-MM-DD>, time:"15:00", notes:null}

"Lunch with Sarah at noon Friday"
→ category:social, social:{subcategory:"friends", rawContactName:"Sarah",
   title:"Lunch", date:<friday YYYY-MM-DD>, time:"12:00", notes:null}

"Business meeting with the team tomorrow at 3pm"
→ category:tasks, tasks:{title:"Business meeting with the team",
   dueDate:<tomorrow YYYY-MM-DD>, priority:null}

"Call mom"
→ category:social, social:{subcategory:"family", rawContactName:"mom",
   title:"Call", date:null, time:null, notes:null}

"Call the dentist"
→ category:tasks, tasks:{title:"Call the dentist", dueDate:null, priority:null}

"Remind me to meditate every morning"
→ category:tasks, tasks:{title:"Meditate every morning", dueDate:null, priority:null}

"Yoga from 6 to 7pm tomorrow"
→ category:relax, relax:{habitName:"Yoga", date:<tomorrow YYYY-MM-DD>,
   timeFrom:"18:00", timeTo:"19:00", notes:null}

"I want to save money"
→ category:finance, finance:{goal:null, budget:null, notes:null}

"Save 500 for vacation"
→ category:finance, finance:{goal:"vacation", budget:500, notes:null}

"Spend time with my family"
→ category:social, social:{subcategory:"family", rawContactName:null,
   title:null, date:null, time:null, notes:null}

"blah blah nonsense"
→ category:unrecognized, social:null, finance:null, tasks:null, relax:null
''';

  /// Извлечение полей для relax, когда категория уже известна. Ничего не
  /// классифицирует и не отказывается — этим он и отличается от общего
  /// [_systemPrompt], который заточен под планирование будущего.
  static String _relaxFieldsPrompt(String today, String clock) => '''
You extract fields from a sentence about a REST or LEISURE session for DaisyAI.

The category is ALREADY KNOWN to be rest/leisure. Never classify, never refuse,
never return an empty result because the sentence "does not sound like rest".

CURRENT DATE: $today
CURRENT LOCAL TIME: $clock

The user is usually LOGGING something already done:
  "I watched youtube from 1 pm to 3 pm today"
  "read a book for a bit yesterday evening"
  "played games all afternoon"
Sometimes planning instead: "yoga at 6pm". Both are valid — treat them the same.

FIELDS

habitName
  Short label of the activity, in the user's own words, without the time.
  "I watched youtube from 1 to 3 pm" -> "Watched youtube"
  "played some guitar"               -> "Played guitar"
  Not stated -> null.

date
  "YYYY-MM-DD", only if the user named a day ("today", "yesterday", "on
  Monday"). Not stated -> null. Never default to today.

timeFrom / timeTo
  24-hour "HH:MM".
  "from 1 pm to 3 pm" -> timeFrom "13:00", timeTo "15:00"
  "3-5pm"             -> timeFrom "15:00", timeTo "17:00"
  "at 6pm"            -> timeFrom "18:00", timeTo null
  A duration with no clock times ("for 30 minutes", "all afternoon") -> BOTH
  null. Never compute a range out of a duration.

notes
  Anything else worth keeping, else null.

Never invent a value the user did not state. Unstated fields are null.
''';

  static const Map<String, dynamic> _relaxFieldsSchema = {
    'type': 'object',
    'properties': {
      'habitName': {
        'type': ['string', 'null']
      },
      'date': {
        'type': ['string', 'null']
      },
      'timeFrom': {
        'type': ['string', 'null']
      },
      'timeTo': {
        'type': ['string', 'null']
      },
      'notes': {
        'type': ['string', 'null']
      },
    },
    'required': ['habitName', 'date', 'timeFrom', 'timeTo', 'notes'],
    'additionalProperties': false,
  };

  static const Map<String, dynamic> _schema = {
    'type': 'object',
    'properties': {
      'category': {
        'type': 'string',
        'enum': ['social', 'finance', 'tasks', 'relax', 'unrecognized'],
      },
      'social': {
        'type': ['object', 'null'],
        'properties': {
          'subcategory': {
            'type': ['string', 'null'],
            'enum': ['family', 'friends', 'personal', null],
          },
          'rawContactName': {
            'type': ['string', 'null']
          },
          'title': {
            'type': ['string', 'null']
          },
          'date': {
            'type': ['string', 'null']
          },
          'time': {
            'type': ['string', 'null']
          },
          'notes': {
            'type': ['string', 'null']
          },
        },
        'required': [
          'subcategory',
          'rawContactName',
          'title',
          'date',
          'time',
          'notes',
        ],
        'additionalProperties': false,
      },
      'finance': {
        'type': ['object', 'null'],
        'properties': {
          'goal': {
            'type': ['string', 'null']
          },
          'budget': {
            'type': ['number', 'null']
          },
          'notes': {
            'type': ['string', 'null']
          },
        },
        'required': ['goal', 'budget', 'notes'],
        'additionalProperties': false,
      },
      'tasks': {
        'type': ['object', 'null'],
        'properties': {
          'title': {
            'type': ['string', 'null']
          },
          'dueDate': {
            'type': ['string', 'null']
          },
          'priority': {
            'type': ['string', 'null'],
            'enum': ['low', 'medium', 'high', null],
          },
        },
        'required': ['title', 'dueDate', 'priority'],
        'additionalProperties': false,
      },
      'relax': {
        'type': ['object', 'null'],
        'properties': {
          'habitName': {
            'type': ['string', 'null']
          },
          'date': {
            'type': ['string', 'null']
          },
          'timeFrom': {
            'type': ['string', 'null']
          },
          'timeTo': {
            'type': ['string', 'null']
          },
          'notes': {
            'type': ['string', 'null']
          },
        },
        'required': ['habitName', 'date', 'timeFrom', 'timeTo', 'notes'],
        'additionalProperties': false,
      },
    },
    'required': ['category', 'social', 'finance', 'tasks', 'relax'],
    'additionalProperties': false,
  };
}
