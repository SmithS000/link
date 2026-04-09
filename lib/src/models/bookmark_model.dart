class Bookmark {
  final int id;
  final int userId;
  final int eventId;

  Bookmark({
    required this.id,
    required this.userId,
    required this.eventId,
  });

  factory Bookmark.fromJson(Map<String, dynamic> json) {
    return Bookmark(
      id: json["id"],
      userId: json["user_id"],
      eventId: json["event_id"],
    );
  }
}