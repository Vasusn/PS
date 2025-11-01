class ForumPost {
  final String id;
  final String authorId;
  final String authorName;
  final String authorAvatar;
  final String content;
  final List<String> attachments;
  final DateTime createdAt;
  final DateTime? updatedAt;
  final int likesCount;
  final List<ForumReply> replies;
  final List<String> tags;
  bool isLiked;

  ForumPost({
    required this.id,
    required this.authorId,
    required this.authorName,
    required this.authorAvatar,
    required this.content,
    this.attachments = const [],
    required this.createdAt,
    this.updatedAt,
    this.likesCount = 0,
    this.replies = const [],
    this.tags = const [],
    this.isLiked = false,
  });

  ForumPost copyWith({
    String? content,
    List<String>? attachments,
    DateTime? updatedAt,
    int? likesCount,
    List<ForumReply>? replies,
    bool? isLiked,
  }) {
    return ForumPost(
      id: id,
      authorId: authorId,
      authorName: authorName,
      authorAvatar: authorAvatar,
      content: content ?? this.content,
      attachments: attachments ?? this.attachments,
      createdAt: createdAt,
      updatedAt: updatedAt ?? this.updatedAt,
      likesCount: likesCount ?? this.likesCount,
      replies: replies ?? this.replies,
      tags: tags,
      isLiked: isLiked ?? this.isLiked,
    );
  }
}

class ForumReply {
  final String id;
  final String authorId;
  final String authorName;
  final String authorAvatar;
  final String content;
  final DateTime createdAt;
  final int likesCount;
  bool isLiked;

  ForumReply({
    required this.id,
    required this.authorId,
    required this.authorName,
    required this.authorAvatar,
    required this.content,
    required this.createdAt,
    this.likesCount = 0,
    this.isLiked = false,
  });

  ForumReply copyWith({
    int? likesCount,
    bool? isLiked,
  }) {
    return ForumReply(
      id: id,
      authorId: authorId,
      authorName: authorName,
      authorAvatar: authorAvatar,
      content: content,
      createdAt: createdAt,
      likesCount: likesCount ?? this.likesCount,
      isLiked: isLiked ?? this.isLiked,
    );
  }
}
