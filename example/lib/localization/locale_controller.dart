import 'package:calendar_view/calendar_view.dart';
import 'package:flutter/widgets.dart';

class LocaleController extends InheritedNotifier<ValueNotifier<String>> {
  LocaleController({
    required super.child,
    required String initialLocale,
    super.key,
  }) : super(notifier: ValueNotifier<String>(initialLocale));

  static LocaleController of(BuildContext context) {
    final result = context
        .dependOnInheritedWidgetOfExactType<LocaleController>();
    assert(result != null, 'No LocaleController found in context');
    return result!;
  }

  String get currentLocale => notifier!.value;

  void setLocale(String locale) {
    PackageStrings.setLocale(locale);
    notifier!.value = locale;
  }
}
