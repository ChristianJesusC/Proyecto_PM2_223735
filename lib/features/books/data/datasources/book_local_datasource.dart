import 'package:sqflite/sqflite.dart';
import 'package:path/path.dart';
import '../models/book_model.dart';

class BookLocalDatasource {
  static Database? _database;

  Future<Database> get database async {
    if (_database != null) return _database!;
    _database = await _initDatabase();
    return _database!;
  }

  Future<Database> _initDatabase() async {
    final dbPath = await getDatabasesPath();
    final path = join(dbPath, 'books.db');

    return await openDatabase(
      path,
      version: 1,
      onCreate: (db, version) async {
        await db.execute('''
          CREATE TABLE books(
            id INTEGER PRIMARY KEY AUTOINCREMENT,
            title TEXT NOT NULL,
            author TEXT NOT NULL,
            status INTEGER NOT NULL,
            rating INTEGER,
            notes TEXT,
            startDate TEXT,
            endDate TEXT
          )
        ''');
      },
    );
  }

  Future<void> init() async {
    await database;
  }

  Future<List<BookModel>> getAllBooks() async {
    final db = await database;
    final maps = await db.query('books', orderBy: 'id DESC');
    return maps.map((map) => BookModel.fromMap(map)).toList();
  }

  Future<BookModel?> getBookById(int id) async {
    final db = await database;
    final maps = await db.query(
      'books',
      where: 'id = ?',
      whereArgs: [id],
      limit: 1,
    );
    if (maps.isEmpty) return null;
    return BookModel.fromMap(maps.first);
  }

  Future<int> insertBook(BookModel book) async {
    final db = await database;
    return await db.insert('books', book.toMap());
  }

  Future<void> updateBook(BookModel book) async {
    final db = await database;
    await db.update(
      'books',
      book.toMap(),
      where: 'id = ?',
      whereArgs: [book.id],
    );
  }

  Future<void> deleteBook(int id) async {
    final db = await database;
    await db.delete(
      'books',
      where: 'id = ?',
      whereArgs: [id],
    );
  }

  Future<List<BookModel>> getBooksByStatus(int status) async {
    final db = await database;
    final maps = await db.query(
      'books',
      where: 'status = ?',
      whereArgs: [status],
      orderBy: 'id DESC',
    );
    return maps.map((map) => BookModel.fromMap(map)).toList();
  }
}