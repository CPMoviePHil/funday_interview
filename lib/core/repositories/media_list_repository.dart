import 'dart:async';
import 'dart:convert';
import 'dart:developer';

import 'package:http/http.dart' as http;
import 'package:sqflite/sqflite.dart';

import '../model/media_audio_model.dart';
import '../model/media_data_response.dart';
import '../storage/db_provider.dart';

import 'base_repository.dart';

class MediaListRepository with RepositoryMixin<MediaAudioModel> implements BaseRepository<MediaAudioModel> {

  @override
  Future<void> delete(int id) async {
    final db = await dbProvider.database;
    await db.delete(
      AppDatabase.mediaTable,
      where: "${AppDatabase.columnMediaId} = ?",
      whereArgs: [id],
    );
  }

  @override
  Future<void> insert(Map<String, dynamic> value) async {
    log("insert value: $value");
    final db = await dbProvider.database;
    await db.insert(
      AppDatabase.mediaTable,
      value,
      conflictAlgorithm: ConflictAlgorithm.replace,
    );
  }

  @override
  Future<MediaAudioModel?> query(int id) async {
    final db = await dbProvider.database;

    final List<Map<String, dynamic>> maps = await db.query(
      AppDatabase.mediaTable,
      where: "${AppDatabase.columnMediaId} = ?",
      whereArgs: [id],
    );

    if (maps.isNotEmpty) {
      return MediaAudioModel((b) => b
        ..id = maps.first[AppDatabase.columnMediaId]
        ..title = maps.first[AppDatabase.columnMediaTitle]
        ..summary = maps.first[AppDatabase.columnMediaSummary]
        ..url = maps.first[AppDatabase.columnMediaUrl]
        ..filePath = maps.first[AppDatabase.columnMediaFilePath]
        ..fileName = maps.first[AppDatabase.columnMediaFileName]
        ..fileExt = maps.first[AppDatabase.columnMediaFileExt]
        ..modifiedDate = maps.first[AppDatabase.columnMediaModifiedDate]
        ..createAt = maps.first[AppDatabase.columnMediaCreateAt],
      );
    }
    return null;
  }

  @override
  Future<void> update(MediaAudioModel model) async {
    final db = await dbProvider.database;
    final jsonMap = model.toJsonMap();

    if (jsonMap != null) {
      log("[update] $jsonMap");
      await db.update(
        AppDatabase.mediaTable,
        jsonMap,
        where: "${AppDatabase.columnMediaId} = ?",
        whereArgs: [model.id],
      );
      final updatedModel = await query(model.id);

      if (updatedModel != null) {
        streamController.add(updatedModel);
      }
    }
  }

  Future<List<MediaAudioModel>> getPageData(int page) async {
    final db = await dbProvider.database;

    final offset = (page - 1) * 30;
    log("offset $offset");
    final List<Map<String, dynamic>> maps = await db.query(
      AppDatabase.mediaTable,
      orderBy: "${AppDatabase.columnMediaCreateAt} ASC",
      limit: 30,
      offset: offset,
    );

    log("[getPageData] $page, maps $maps");
    List<MediaAudioModel> data = [];
    if (maps.isEmpty) {
      final MediaDataResponse? response = await _getAPI(page);
      if (response != null) {
        for (final MediaAudioModel item in response.data) {
          final jsonMap = item.toJsonMap();
          if (jsonMap != null) {
            final int createAt = DateTime.now().millisecondsSinceEpoch;
            jsonMap[AppDatabase.columnMediaCreateAt] = createAt;
            await insert(jsonMap);
          }
        }
        data = response.data.toList();
      }
    } else {
      data = List<MediaAudioModel>.generate(
          maps.length, (index) => MediaAudioModel((b) => b
        ..id = maps[index][AppDatabase.columnMediaId]
        ..title = maps[index][AppDatabase.columnMediaTitle]
        ..summary = maps[index][AppDatabase.columnMediaSummary]
        ..url = maps[index][AppDatabase.columnMediaUrl]
        ..filePath = maps[index][AppDatabase.columnMediaFilePath]
        ..fileName = maps[index][AppDatabase.columnMediaFileName]
        ..fileExt = maps[index][AppDatabase.columnMediaFileExt]
        ..modifiedDate = maps[index][AppDatabase.columnMediaModifiedDate]
        ..createAt = maps[index][AppDatabase.columnMediaCreateAt]
      ));
    }
    return data;
  }

  Future<MediaDataResponse?> _getAPI(int page) async {
    final url = "https://www.travel.taipei/open-api/zh-tw/Media/Audio?page=$page";

    final response = await http.get(
      Uri.parse(url),
      headers: {
        "accept": "application/json",
      },
    );

    log("api call!");

    if (response.statusCode == 200) {
      return MediaDataResponse.fromJsonMap(json.decode(response.body));
    } else {
      throw Exception("failed to get http response");
    }
  }
}