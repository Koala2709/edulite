class MaterialItem {
  final int id;
  final String title;
  final String content;
  final String thumbnail;

  MaterialItem({
    required this.id,
    required this.title,
    required this.content,
    required this.thumbnail,
  });

  factory MaterialItem.fromJson(Map<String, dynamic> json) => MaterialItem(
        id: json['id'],
        title: json['title'],
        content: json['content'],
        thumbnail: json['thumbnail'] ?? 'assets/images/placeholder.png',
      );
}
