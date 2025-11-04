import '../../domain/entities/book.dart';

class BookModel extends Book {
  BookModel({
    super.id,
    required super.title,
    required super.author,
    required super.status,
    super.rating,
    super.notes,
    super.startDate,
    super.endDate,
  });

  factory BookModel.fromMap(Map<String, dynamic> map) {
    return BookModel(
      id: map['id'] as int?,
      title: map['title'] as String,
      author: map['author'] as String,
      status: BookStatus.values[map['status'] as int],
      rating: map['rating'] as int?,
      notes: map['notes'] as String?,
      startDate: map['startDate'] != null
          ? DateTime.parse(map['startDate'] as String)
          : null,
      endDate: map['endDate'] != null
          ? DateTime.parse(map['endDate'] as String)
          : null,
    );
  }

  Map<String, dynamic> toMap() {
    return {
      'id': id,
      'title': title,
      'author': author,
      'status': status.index,
      'rating': rating,
      'notes': notes,
      'startDate': startDate?.toIso8601String(),
      'endDate': endDate?.toIso8601String(),
    };
  }

  factory BookModel.fromEntity(Book book) {
    return BookModel(
      id: book.id,
      title: book.title,
      author: book.author,
      status: book.status,
      rating: book.rating,
      notes: book.notes,
      startDate: book.startDate,
      endDate: book.endDate,
    );
  }
}