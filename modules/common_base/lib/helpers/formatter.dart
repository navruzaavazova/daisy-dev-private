// Flutter imports:
import 'package:flutter/services.dart';

// Package imports:
import 'package:intl/intl.dart';
import 'package:mask_text_input_formatter/mask_text_input_formatter.dart';

class Formatter {
  /// IIN format = 'xxx xxx xxx xxx'
  static MaskTextInputFormatter get iin =>
      MaskTextInputFormatter(mask: '############');

  // KPP
  static MaskTextInputFormatter get kpp =>
      MaskTextInputFormatter(mask: '#########');

  //INN
  static MaskTextInputFormatter get inn =>
      MaskTextInputFormatter(mask: '##########');

  static MaskTextInputFormatter get iinSplit =>
      MaskTextInputFormatter(mask: '#### #### ####');

  static MaskTextInputFormatter get date =>
      MaskTextInputFormatter(mask: '##.##.####');

  /// Phone number format = '+# (xxx) xxx-xx-xx
  static MaskTextInputFormatter get phoneNumber => MaskTextInputFormatter(
        mask: ' (&##) ###-##-##',
        filter: {
          '&': RegExp(r'[6-7]'),
          '#': RegExp(r'[0-9]'),
        },
        type: MaskAutoCompletionType.lazy,
      );

  static MaskTextInputFormatter dateWithInitialText(String initialText) =>
      MaskTextInputFormatter(mask: '##.##.####', initialText: initialText);

  static String iban(String ibanNumber) {
    return ibanNumber.length >= 20
        ? '${ibanNumber.substring(0, 4)} ••${ibanNumber.substring(ibanNumber.length - 4)}'
        : ibanNumber;
  }

  static String splitIban(String ibanNumber) {
    final reg = RegExp(r'\w{0,4}');
    final pieces = reg.allMatches(ibanNumber);
    return pieces.map((e) => e.group(0)).join(' ');
  }

  static String contractCode(String code) {
    return '••••••••${code.substring(code.length - 4)}';
  }

  /// Percentage format (0.123 => 12.3%).
  static NumberFormat percentage() => NumberFormat.decimalPercentPattern(
        locale: 'ru',
        decimalDigits: 2,
      );

  /// Currency format (1 300 678 860,02 ₸).
  static NumberFormat currency({
    String symbol = '₸',
    int decimalDigits = 2,
  }) =>
      NumberFormat.currency(
        locale: 'ru',
        decimalDigits: decimalDigits,
        symbol: symbol,
      );

  /// Currency format (1 300 678 860 ₸).
  static NumberFormat currencyWithoutDecimal({
    String? symbol = '₸',
    bool isShowSymbolBeforeAmount = false,
  }) =>
      NumberFormat.currency(
        locale: isShowSymbolBeforeAmount ? 'en' : 'ru',
        decimalDigits: 0,
        symbol: symbol,
      );

  /// Bank account 20 symbols
  static MaskTextInputFormatter bankAccount({String? initialValue}) =>
      MaskTextInputFormatter(
        initialText: initialValue,
        mask: '#### #### #### #### ####',
        filter: {'#': RegExp(r'[a-zA-Z0-9]')},
      );

  /// Bank account 35 symbols
  static MaskTextInputFormatter account([String? initialValue]) {
    return MaskTextInputFormatter(
      initialText: initialValue,
      mask: '#### #### #### #### #### #### #### #### ###',
      filter: {
        '#': RegExp(r'[a-zA-Z0-9]'),
      },
    );
  }

  /// UNVD contract 11 numbers
  static MaskTextInputFormatter unvdContract([String? initialValue]) {
    return MaskTextInputFormatter(
      initialText: initialValue,
      mask: '#/###/####/###',
      filter: {
        '#': RegExp(r'[0-9]'),
      },
    );
  }

  /// Date format.
  static DateFormat get defaultDateFormat =>
      DateFormat('dd MMMM yyyy, HH:mm', "ru");

  static DateFormat get hoursDateFormat => DateFormat('HH:mm');

  /// Date format.
  static DateFormat get shortDateFormat => DateFormat('dd.MM.yyyy');

  static DateFormat get eDateFormat => DateFormat('E', "en");

  static DateFormat get ddMMDateFormat => DateFormat('dd MMMM', "en");

  static DateFormat get mMDateFormat => DateFormat('MMMM', "en");

  static DateFormat get ddMMyyyyDateFormat => DateFormat('dd MMMM yyyy', "en");

  static DateFormat get mmmmYYDateFormat => DateFormat('MMMM yyyy', "en");

  static DateFormat get yyMMDateFormat => DateFormat('yyyy-MM-dd');

  static DateFormat get yyyyMMDateFormat => DateFormat('yyyy-MM');

  static DateFormat get mmmYyyyDateFormat => DateFormat('MMM yyyy', "en");

  static DateFormat get mmmDateFormat => DateFormat('MMM', "en");

  static DateFormat get yyyyMMddDateFormat => DateFormat('yyyy.MM.dd');

  static DateFormat get llllYYYYDateFormat => DateFormat('LLLL yyyy', "en");

  static DateFormat get hM => DateFormat.Hm();

  /// 12-hour clock, e.g. "2:30 PM".
  static DateFormat get hMmA => DateFormat('h:mm a', 'en');

  static DateFormat llll(String locale) => DateFormat('LLLL', locale);

  static DateFormat dMMMMyyyy(String locale) =>
      DateFormat('d MMMM yyyy', locale);

  ///Date parse

  static DateTime shortDateFormatParse(String date) {
    final DateFormat format = shortDateFormat;
    return format.parse(date);
  }

  /// Digits only
  static TextInputFormatter get digitsOnly =>
      FilteringTextInputFormatter.digitsOnly;

  ///Digits only but first is not 0
  static TextInputFormatter get digitsOnlyStartWithNonZero =>
      FilteringTextInputFormatter.allow(
        RegExp('[1-9]{1}[0-9]*'),
      );

  static RegExp get ruRegExp => RegExp(
        r'[а-яЁ]',
        unicode: true,
        caseSensitive: false,
      );

  static final purposeWrongFirstCharacterList = ' |-|;|'.split('|').toList();
  static final purposeWrongCharacterList =
      '| ^ = ! ~ % * [ ] { } & ; \\ ` > < “ ” \$ № # _ @ < > _'
          .split(' ')
          .toList();

  static RegExp get recipientNameLatin => RegExp('[a-zA-Z ]');

  static RegExp get addressRegExp => RegExp(
        '[а-яА-ЯёЁәӘғҒқҚңҢөӨұҰүҮҺіІ0-9 .()/-]',
        unicode: true,
        caseSensitive: false,
      );

  static RegExp get phoneExp => RegExp(r'(^(?:[+\d]\d)?[0-9]{10,12}$)');

  static DateFormat llllYYDateFormat(String locale) =>
      DateFormat('LLLL yyyy', locale);

  static DateFormat dllllYYDateFormat(String locale) =>
      DateFormat('d LLLL, yyyy', locale);

  static DateFormat dllllDateFormat(String locale) =>
      DateFormat('d LLLL', locale);

  static RegExp get ibanRegExp =>
      RegExp(r'KZ[a-zA-Z0-9]{2}\d{3}((?!.*(?:q|i|o|Q|I|O))[a-zA-Z0-9]{13})$');

  static RegExp get onlineSalesroomWebUrlValidator => RegExp(
        r'(^(https?://(?! ))?(www\.(?! ))?[^.wW]([a-zA-Z0-9-]+\.)*[a-zA-Z0-9-]+\.[a-zA-Z]+(/\S*)?$)',
      );

  static double unmaskAmount(String text) =>
      double.tryParse(text.replaceAll(' ', '').replaceAll(',', '.')) ?? 0;

  static String cutAfterDot(String value) {
    if (value.contains('.')) {
      return value.split('.').first;
    }
    return value;
  }

  static DateTime startOfTodayUtc() {
    final nowUtc = DateTime.now().toUtc();
    return DateTime.utc(nowUtc.year, nowUtc.month, nowUtc.day);
  }

  static String formatNumber(double value) {
    if (value % 1 == 0) {
      return value.toStringAsFixed(0);
    }
    return value.toStringAsFixed(1);
  }

  static String formatDistance(double value) {
    return value.toStringAsFixed(2);
  }
}
