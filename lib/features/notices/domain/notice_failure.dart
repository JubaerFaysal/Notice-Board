enum NoticeFailureType { offline, server }

class NoticeFailure implements Exception {
  const NoticeFailure(this.type);

  final NoticeFailureType type;
}
