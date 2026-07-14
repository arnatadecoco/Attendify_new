import 'package:attendance_tracker/app/data/local/database_helper.dart';
import 'package:attendance_tracker/app/data/models/lecturer.dart';

class LecturersRepository {
  final DatabaseHelper _databaseHelper = DatabaseHelper();

  Future<int> insertLecturer(Lecturer lecturer) async {
    final db = await _databaseHelper.database;

    return await db.insert(
      'Lecturers',
      lecturer.toMap(),
    );
  }

  Future<List<Lecturer>> getAllLecturers() async {
    final db = await _databaseHelper.database;

    final result = await db.query(
      'Lecturers',
      where: 'deleted = ?',
      whereArgs: [0],
    );

    return result
        .map((e) => Lecturer.fromMap(e))
        .toList();
  }

  Future<Lecturer?> getByUsername(
      String username,
  ) async {
    final db = await _databaseHelper.database;

    final result = await db.query(
      'Lecturers',
      where:
          'username = ? AND deleted = ?',
      whereArgs: [
        username,
        0,
      ],
    );

    if (result.isEmpty) {
      return null;
    }

    return Lecturer.fromMap(
      result.first,
    );
  }

  Future<Lecturer?> login(
    String username,
    String password,
  ) async {
    final db = await _databaseHelper.database;

    final result = await db.query(
      'Lecturers',
      where:
          'username = ? AND password = ? AND deleted = ?',
      whereArgs: [
        username,
        password,
        0,
      ],
    );

    if (result.isEmpty) {
      return null;
    }

    return Lecturer.fromMap(
      result.first,
    );
  }

  Future<int> deleteLecturer(
      String id) async {
    final db = await _databaseHelper.database;

    return await db.update(
      'Lecturers',
      {
        'deleted': 1,
        'deletedAt':
            DateTime.now()
                .toIso8601String(),
      },
      where: 'id = ?',
      whereArgs: [id],
    );
  }
}