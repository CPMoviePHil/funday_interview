import 'package:sqflite/sqflite.dart';
import 'package:path/path.dart';

class AppDatabase {

  static final _databaseName = "myDatabase.db";
  static final _databaseVersion = 1;

  static final mediaTable = "media";

  static final columnMediaId = "id";
  static final columnMediaTitle = "title";
  static final columnMediaSummary = "summary";
  static final columnMediaUrl = "url";
  static final columnMediaFilePath = "filePath";
  static final columnMediaFileName = "fileName";

  static final columnMediaFileExt = "file_ext";
  static final columnMediaModifiedDate = "modified";
  static final columnMediaCreateAt = "createAt";

  final String _mediaCreateStmt = '''
    CREATE TABLE $mediaTable (
    $columnMediaId INTEGER PRIMARY KEY,
    $columnMediaTitle TEXT,
    $columnMediaSummary TEXT,
    $columnMediaUrl TEXT,
    $columnMediaFilePath TEXT,
    $columnMediaFileName TEXT,
    $columnMediaFileExt TEXT,
    $columnMediaModifiedDate TEXT,
    $columnMediaCreateAt INTEGER
  )
  ''';

  static final AppDatabase instance = AppDatabase._init();
  static Database? _database;

  AppDatabase._init();

  Future<Database> get database async {
    _database ??= await _initDatabase();
    return _database!;
  }

  Future<Database> _initDatabase() async {
    final String path = join(await getDatabasesPath(), _databaseName);
    return await openDatabase(
      path,
      version: _databaseVersion,
      onCreate: _createDB,
    );
  }

  Future<void> _createDB(Database db, int version) async {
    await db.execute(_mediaCreateStmt);
  }

  Future close() async {
    final db = await instance.database;
    db.close();
  }
}
