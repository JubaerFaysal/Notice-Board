import 'package:easy_localization/easy_localization.dart';
import 'package:flutter/material.dart';
import 'package:ten_minute_school/core/l10n/app_text_keys.dart';
import 'package:ten_minute_school/features/notices/domain/notice.dart';

extension NoticeCategoryUi on NoticeCategory {
  String get label => switch (this) {
    NoticeCategory.classes => AppTextKeys.categoryClasses.tr(),
    NoticeCategory.exams => AppTextKeys.categoryExams.tr(),
    NoticeCategory.general => AppTextKeys.categoryGeneral.tr(),
  };

  IconData get icon => switch (this) {
    NoticeCategory.classes => Icons.school_outlined,
    NoticeCategory.exams => Icons.edit_outlined,
    NoticeCategory.general => Icons.campaign_outlined,
  };
}
