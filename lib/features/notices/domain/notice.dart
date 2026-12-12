import 'package:freezed_annotation/freezed_annotation.dart';

part 'notice.freezed.dart';

enum NoticeCategory { classes, exams, general }

@freezed
abstract class Notice with _$Notice {
  const factory Notice({
    required String id,
    required NoticeCategory category,
    required String titleEn,
    required String titleBn,
    required String bodyEn,
    required String bodyBn,
    required DateTime publishedAt,
    required bool isRead,
    String? link,
  }) = _Notice;

  const Notice._();

  String titleFor(String languageCode) =>
      languageCode == 'bn' ? titleBn : titleEn;

  String bodyFor(String languageCode) => languageCode == 'bn' ? bodyBn : bodyEn;

  bool get hasLink => link != null && link!.isNotEmpty;
}
