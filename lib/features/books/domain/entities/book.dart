enum BookStatus {
  toRead,
  reading,
  completed,
}

class Book {
  final int? id;
  final String title;
  final String author;
  final BookStatus status;
  final int? rating;
  final String? notes;
  final DateTime? startDate;
  final DateTime? endDate;

  Book({
    this.id,
    required this.title,
    required this.author,
    required this.status,
    this.rating,
    this.notes,
    this.startDate,
    this.endDate,
  });

  Book copyWith({
    int? id,
    String? title,
    String? author,
    BookStatus? status,
    int? rating,
    String? notes,
    DateTime? startDate,
    DateTime? endDate,
  }) {
    return Book(
      id: id ?? this.id,
      title: title ?? this.title,
      author: author ?? this.author,
      status: status ?? this.status,
      rating: rating ?? this.rating,
      notes: notes ?? this.notes,
      startDate: startDate ?? this.startDate,
      endDate: endDate ?? this.endDate,
    );
  }
}