import 'package:link/src/models/bookmark_model.dart';
import 'package:link/src/services/bookmark_service.dart';


class BookmarkRepository {
  final BookmarkService _bookmarkService = BookmarkService();

  Future<List<Bookmark>> fetchBookmarks(int userId) async {
    final data = await _bookmarkService.fetchBookmarks(userId);
    return data.map((e) => Bookmark.fromJson(e)).toList();
  }

  Future<void> addBookmark(int userId, int eventId) async {
    await _bookmarkService.createBookmark(userId, eventId);
  }

  Future<void> removeBookmark(int id) async {
    await _bookmarkService.deleteBookmark(id);
  }
}
