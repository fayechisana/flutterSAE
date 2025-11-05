import 'package:firstapp/Entities/game.dart';
import 'package:sqflite/sqflite.dart';
import 'package:path/path.dart';

class GameService {
  Future<void> saveGame(Game game) async {
    var databasePath = await getDatabasesPath();
    var path = join(databasePath, 'db');
    Database database = await openDatabase(
      path,
      version: 1,
      onCreate: (db, version) async {
        await db.execute(
          'CREATE TABLE game (name TEXT,image TEXT , price INTEGER)',
        );
      },
    );
    await database.transaction((tx) async {
      await tx.rawInsert(
        'INSERT INTO game(name,image,price) VALUES (${game.name},${game.image},${game.price})',
      );
    });
    database.close();
  }

  Future<List<Game>> getAllGame() async {
    List<Game> games = [];
    var databasePath = await getDatabasesPath();
    var path = join(databasePath, 'db');
    Database database = await openDatabase(path, version: 1);
    await database.transaction((tx) async {
      List<Map> list = await tx.rawQuery('SELECT * FROM game');
      for (var el in list) {
        games.add(Game(el["image"], el["name"], el["price"]));
      }
    });
    return games;
  }
}
