class VibraVideo {
  VibraVideo({
    required this.id,
    required this.username,
    required this.caption,
    required this.url,
    this.likes = 0,
    this.comments = 0,
    this.liked = false,
    this.local = false,
  });

  final String id;
  final String username;
  final String caption;
  final String url;
  int likes;
  int comments;
  bool liked;
  final bool local;
}
