import 'package:freezed_annotation/freezed_annotation.dart';
import 'package:ten_minute_school/features/notices/domain/notice.dart';

part 'notice_dto.freezed.dart';
part 'notice_dto.g.dart';

@freezed
abstract class NoticeDto with _$NoticeDto {
  const factory NoticeDto({
    required String id,
    required String category,
    required String titleEn,
    required String titleBn,
    required String bodyEn,
    required String bodyBn,
    required String publishedAt,
    required bool isRead,
    String? link,
  }) = _NoticeDto;

  factory NoticeDto.fromJson(Map<String, dynamic> json) =>
      _$NoticeDtoFromJson(json);

  const NoticeDto._();

  Notice toDomain(DateTime serverTime) {
    final parts = publishedAt.split(':').map(int.parse).toList();
    return Notice(
      id: id,
      category: NoticeCategory.values.firstWhere(
        (c) => c.name == category,
        orElse: () => NoticeCategory.general,
      ),
      titleEn: titleEn,
      titleBn: titleBn,
      bodyEn: bodyEn,
      bodyBn: bodyBn,
      publishedAt: DateTime(
        serverTime.year,
        serverTime.month,
        serverTime.day,
        parts[0],
        parts[1],
        parts.length > 2 ? parts[2] : 0,
      ),
      isRead: isRead,
      link: link,
    );
  }
}

@freezed
abstract class NoticesResponseDto with _$NoticesResponseDto {
  const factory NoticesResponseDto({
    required String serverTime,
    required List<NoticeDto> notices,
  }) = _NoticesResponseDto;

  factory NoticesResponseDto.fromJson(Map<String, dynamic> json) =>
      _$NoticesResponseDtoFromJson(json);
}
