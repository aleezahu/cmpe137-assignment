class Book {
  final String title;
  final List<String> authors;
  final int? coverId;

  Book({
    required this.title,
    required this.authors,
    required this.coverId,
  });

  factory Book.fromJson(Map<String, dynamic> json) {
    return Book(
      title: json['title'] ?? 'Untitled',
      authors: json['author_name'] != null
          ? List<String>.from(json['author_name'])
          : ['Unknown Author'],
      coverId: json['cover_i'] is int ? json['cover_i'] : null,
    );
  }
}