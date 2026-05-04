import 'package:flutter/material.dart';
import 'package:umkm_academy/model/comment_model.dart';
import 'package:umkm_academy/services/comment_service.dart';

class CommentViewModel extends ChangeNotifier {
  List<CommentModel> _comments = [];
  bool _isFetching = false; // for GET
  bool _isPosting = false; // for POST
  String? _error;

  List<CommentModel> get comments => _comments;
  bool get isFetching => _isFetching;
  bool get isPosting => _isPosting;
  String? get error => _error;

  Future<void> fetchComments(
    String courseId,
    String moduleId,
    String materialId,
  ) async {
    _isFetching = true;
    _error = null;
    notifyListeners();
    try {
      _comments = await CommentService.fetchComments(
        courseId,
        moduleId,
        materialId,
      );
    } catch (e) {
      _error = e.toString();
    }
    _isFetching = false;
    notifyListeners();
  }

  Future<void> postComment({
    required String courseId,
    required String moduleId,
    required String materialId,
    required String text,
  }) async {
    if (text.trim().isEmpty) return;
    _isPosting = true;
    _error = null;
    notifyListeners();
    try {
      final success = await CommentService.postComment(
        courseId: courseId,
        moduleId: moduleId,
        materialId: materialId,
        text: text,
      );
      if (success) {
        await fetchComments(courseId, moduleId, materialId);
      }
    } catch (e) {
      _error = e.toString();
      //debugPrint("Error: $e");
    } finally {
      _isPosting = false;
      notifyListeners();
    }
  }

  Future<void> postReply({
    required String parentCommentId,
    required String courseId,
    required String moduleId,
    required String materialId,
    required String text,
  }) async {
    if (text.trim().isEmpty) return;

    _isPosting = true;
    _error = null;
    notifyListeners();

    try {
      final success = await CommentService.postReply(
        parentCommentId: parentCommentId,
        text: text,
      );

      if (success) {
        // Refresh the specific material's comments to show the new nested reply
        await fetchComments(courseId, moduleId, materialId);
      } else {
        _error = "Failed to post reply";
      }
    } catch (e) {
      _error = e.toString();
    } finally {
      _isPosting = false;
      notifyListeners();
    }
  }

  Future<void> fetchMoreReplies(String parentCommentId) async {
  int index = _comments.indexWhere((c) => c.id == parentCommentId);
  if (index == -1) return;
  final parent = _comments[index];

  if (parent.replies.length >= parent.replyCount) return;

  final lastDocId = parent.replies.isNotEmpty
      ? parent.replies.last.id  // ← document ID of last reply
      : null;

  try {
    final result = await CommentService.fetchReplies(
      commentId: parentCommentId,
      limit: 2,
      lastDocId: lastDocId,  // ← pass it here
    );
    final List<ReplyModel> newReplies = result['replies'];
    final int total = result['total'];
    parent.replies.addAll(newReplies);
    parent.replyCount = total;
    notifyListeners();
  } catch (e) {
    _error = e.toString();
    notifyListeners();
  }
}
}
