// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'favorite_movie.dart';

// **************************************************************************
// RealmObjectGenerator
// **************************************************************************

// ignore_for_file: type=lint
class FavoriteMovie extends _FavoriteMovie
    with RealmEntity, RealmObjectBase, RealmObject {
  FavoriteMovie(
    String id,
    String poster_path,
    String title,
  ) {
    RealmObjectBase.set(this, 'id', id);
    RealmObjectBase.set(this, 'poster_path', poster_path);
    RealmObjectBase.set(this, 'title', title);
  }

  FavoriteMovie._();

  @override
  String get id => RealmObjectBase.get<String>(this, 'id') as String;
  @override
  set id(String value) => RealmObjectBase.set(this, 'id', value);

  @override
  String get poster_path =>
      RealmObjectBase.get<String>(this, 'poster_path') as String;
  @override
  set poster_path(String value) =>
      RealmObjectBase.set(this, 'poster_path', value);

  @override
  String get title => RealmObjectBase.get<String>(this, 'title') as String;
  @override
  set title(String value) => RealmObjectBase.set(this, 'title', value);

  @override
  Stream<RealmObjectChanges<FavoriteMovie>> get changes =>
      RealmObjectBase.getChanges<FavoriteMovie>(this);

  @override
  Stream<RealmObjectChanges<FavoriteMovie>> changesFor(
          [List<String>? keyPaths]) =>
      RealmObjectBase.getChangesFor<FavoriteMovie>(this, keyPaths);

  @override
  FavoriteMovie freeze() => RealmObjectBase.freezeObject<FavoriteMovie>(this);

  EJsonValue toEJson() {
    return <String, dynamic>{
      'id': id.toEJson(),
      'poster_path': poster_path.toEJson(),
      'title': title.toEJson(),
    };
  }

  static EJsonValue _toEJson(FavoriteMovie value) => value.toEJson();
  static FavoriteMovie _fromEJson(EJsonValue ejson) {
    if (ejson is! Map<String, dynamic>) return raiseInvalidEJson(ejson);
    return switch (ejson) {
      {
        'id': EJsonValue id,
        'poster_path': EJsonValue poster_path,
        'title': EJsonValue title,
      } =>
        FavoriteMovie(
          fromEJson(id),
          fromEJson(poster_path),
          fromEJson(title),
        ),
      _ => raiseInvalidEJson(ejson),
    };
  }

  static final schema = () {
    RealmObjectBase.registerFactory(FavoriteMovie._);
    register(_toEJson, _fromEJson);
    return const SchemaObject(
        ObjectType.realmObject, FavoriteMovie, 'FavoriteMovie', [
      SchemaProperty('id', RealmPropertyType.string, primaryKey: true),
      SchemaProperty('poster_path', RealmPropertyType.string),
      SchemaProperty('title', RealmPropertyType.string),
    ]);
  }();

  @override
  SchemaObject get objectSchema => RealmObjectBase.getSchema(this) ?? schema;
}
