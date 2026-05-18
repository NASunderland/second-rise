import 'package:freezed_annotation/freezed_annotation.dart';

part 'session_review.freezed.dart';

@freezed
sealed class SessionReview with _$SessionReview {
  factory SessionReview({
    required int overallRating,
    required Map<String, int> aspectRating,
    required List<String> tags,
    required String? notes,
    required DateTime createdAt,
    required DateTime? updatedAt,
  }) = _SessionReview;
}
