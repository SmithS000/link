import 'package:flutter/material.dart';
import 'package:link/src/models/bookmark_model.dart';
import 'package:link/src/repository/bookmark_repository.dart';
import 'package:link/src/services/bookmark_service.dart';


class BookmarkProvider extends ChangeNotifier {
  final BookmarkRepository _bookmarkRepository = BookmarkRepository();

  List<Bookmark> _bookmarks = [];
  Set<int> bookmarkedEventIds = {};
  bool _loading = false;
  String? _error;

  List<Bookmark> get bookmarks => _bookmarks;
  bool get loading => _loading;
  String? get error => _error;

  Future loadBookmarks(int userId) async {
    _loading = true;
    _error = null;
    notifyListeners();

    try {
      _bookmarks = await _bookmarkRepository.fetchBookmarks(userId);

        bookmarkedEventIds = bookmarks.map((b) => b.eventId).toSet();
    } catch (e) {
      if (e is AppException) {
        _error = e.message;
      } else {
        _error = "Something went wrong";
      }
    }

    _loading = false;
    notifyListeners();
  }



  Future addBookmark(int userId, int eventId) async {
    try {
      await _bookmarkRepository.addBookmark(userId, eventId);
      await loadBookmarks(userId);
    } catch (e) {
      _error = e.toString();
      notifyListeners();
    }
  }

  Future deleteBookmark(int id, int userId) async {
    try {
      await _bookmarkRepository.removeBookmark(id);
      await loadBookmarks(userId);
    } catch (e) {
      _error = e.toString();
      notifyListeners();
    }
  }
}

class AppException implements Exception {
  final String message;
  final int? statusCode;

  AppException(this.message, [this.statusCode]);

  @override
  String toString() => message;
}