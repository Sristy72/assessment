import 'package:flutter/widgets.dart';

/// Notice category from the mock JSON (`classes`, `exams`, `general`).
/// Moves to `domain/notice.dart` in commit 3.
enum NoticeCategory { classes, exams, general }

/// What the notice card needs to draw one notice.
/// Replaced by the freezed `Notice` in `domain/` in commit 3.
@immutable
class NoticeItem {
  const NoticeItem({
    required this.id,
    required this.category,
    required this.titleEn,
    required this.titleBn,
    required this.bodyEn,
    required this.bodyBn,
    required this.publishedAt,
    required this.isRead,
    this.link,
  });

  final String id;
  final NoticeCategory category;
  final String titleEn;
  final String titleBn;
  final String bodyEn;
  final String bodyBn;
  final DateTime publishedAt;
  final bool isRead;
  final String? link;

  bool get hasLink => link != null;

  String title(Locale locale) =>
      locale.languageCode == 'bn' ? titleBn : titleEn;
  String body(Locale locale) => locale.languageCode == 'bn' ? bodyBn : bodyEn;

  NoticeItem copyWith({bool? isRead}) => NoticeItem(
    id: id,
    category: category,
    titleEn: titleEn,
    titleBn: titleBn,
    bodyEn: bodyEn,
    bodyBn: bodyBn,
    publishedAt: publishedAt,
    isRead: isRead ?? this.isRead,
    link: link,
  );
}

/// The All / Unread status filter.
enum StatusFilter { all, unread }
