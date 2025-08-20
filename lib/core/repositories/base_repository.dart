import 'dart:async';

import '../storage/db_provider.dart';

mixin RepositoryMixin<T> {
  final dbProvider = AppDatabase.instance;

  final StreamController<T> streamController = StreamController<T>.broadcast();

  Stream<T> get stream async* {
    yield* streamController.stream;
  }

  Future<void> close() async => await streamController.close();
}

abstract class BaseRepository<T> {
  Future<void> insert(Map<String, dynamic> value) async {}

  Future<T?> query(int id);

  Future<void> delete(int id) async {}

  Future<void> update(T model) async {}
}