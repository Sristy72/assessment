import 'package:easy_localization/easy_localization.dart';
import 'package:flutter/widgets.dart';

import 'locale_keys.g.dart';

const _bengaliDigits = ['০', '১', '২', '৩', '৪', '৫', '৬', '৭', '৮', '৯'];

/// Writes numbers with Bengali digits when the locale is Bangla (৬, ৪:০০).
String localizeDigits(BuildContext context, String input) {
  if (context.locale.languageCode != 'bn') return input;
  return input.replaceAllMapped(
    RegExp(r'\d'),
    (m) => _bengaliDigits[int.parse(m[0]!)],
  );
}

/// "30 min ago" under an hour, otherwise a clock time:
/// "6:10 PM" in English, "সন্ধ্যা ৬:১০" in Bangla.
String noticeTimeLabel(
  BuildContext context,
  DateTime publishedAt,
  DateTime now,
) {
  final minutes = now.difference(publishedAt).inMinutes;
  if (minutes >= 0 && minutes < 60) {
    return localizeDigits(
      context,
      LocaleKeys.notices_time_minutesAgo.tr(args: ['$minutes']),
    );
  }
  final hour = publishedAt.hour;
  final hour12 = (hour + 11) % 12 + 1;
  final time = '$hour12:${publishedAt.minute.toString().padLeft(2, '0')}';
  final period = switch (hour) {
    < 5 => LocaleKeys.notices_time_period_lateNight,
    < 12 => LocaleKeys.notices_time_period_morning,
    < 15 => LocaleKeys.notices_time_period_noon,
    < 18 => LocaleKeys.notices_time_period_afternoon,
    < 20 => LocaleKeys.notices_time_period_evening,
    _ => LocaleKeys.notices_time_period_night,
  }.tr();
  return localizeDigits(
    context,
    LocaleKeys.notices_time_clock.tr(
      namedArgs: {'time': time, 'period': period},
    ),
  );
}
