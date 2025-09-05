// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'app_db.dart';

// ignore_for_file: type=lint
class $TilesTable extends Tiles with TableInfo<$TilesTable, Tile> {
  @override
  final GeneratedDatabase attachedDatabase;
  final String? _alias;
  $TilesTable(this.attachedDatabase, [this._alias]);
  static const VerificationMeta _idMeta = const VerificationMeta('id');

  late final GeneratedColumn<int> id = GeneratedColumn<int>(
      'id', aliasedName, false,
      hasAutoIncrement: true,
      type: DriftSqlType.int,
      requiredDuringInsert: false,
      defaultConstraints:
          GeneratedColumn.constraintIsAlways('PRIMARY KEY AUTOINCREMENT'));
  static const VerificationMeta _sourceMeta = const VerificationMeta('source');
  @override
  late final GeneratedColumn<String> source = GeneratedColumn<String>(
      'source', aliasedName, false,
      type: DriftSqlType.string, requiredDuringInsert: true);
  static const VerificationMeta _zMeta = const VerificationMeta('z');
  @override
  late final GeneratedColumn<int> z = GeneratedColumn<int>(
      'z', aliasedName, false,
      type: DriftSqlType.int, requiredDuringInsert: true);
  static const VerificationMeta _xMeta = const VerificationMeta('x');
  @override
  late final GeneratedColumn<int> x = GeneratedColumn<int>(
      'x', aliasedName, false,
      type: DriftSqlType.int, requiredDuringInsert: true);
  static const VerificationMeta _yMeta = const VerificationMeta('y');
  @override
  late final GeneratedColumn<int> y = GeneratedColumn<int>(
      'y', aliasedName, false,
      type: DriftSqlType.int, requiredDuringInsert: true);
  static const VerificationMeta _bytesMeta = const VerificationMeta('bytes');
  @override
  late final GeneratedColumn<Uint8List> bytes = GeneratedColumn<Uint8List>(
      'bytes', aliasedName, false,
      type: DriftSqlType.blob, requiredDuringInsert: true);
  static const VerificationMeta _etagMeta = const VerificationMeta('etag');
  @override
  late final GeneratedColumn<String> etag = GeneratedColumn<String>(
      'etag', aliasedName, true,
      type: DriftSqlType.string, requiredDuringInsert: false);
  static const VerificationMeta _updatedAtMeta =
      const VerificationMeta('updatedAt');

  late final GeneratedColumn<DateTime> updatedAt = GeneratedColumn<DateTime>(
      'updated_at', aliasedName, false,
      type: DriftSqlType.dateTime,
      requiredDuringInsert: false,
      defaultValue: currentDateAndTime);
  static const VerificationMeta _lastAccessedMeta =
      const VerificationMeta('lastAccessed');

  late final GeneratedColumn<DateTime> lastAccessed = GeneratedColumn<DateTime>(
      'last_accessed', aliasedName, false,
      type: DriftSqlType.dateTime,
      requiredDuringInsert: false,
      defaultValue: currentDateAndTime);
  @override
  List<GeneratedColumn> get $columns =>
      [id, source, z, x, y, bytes, etag, updatedAt, lastAccessed];
  @override
  String get aliasedName => _alias ?? actualTableName;
  @override
  String get actualTableName => $name;
  static const String $name = 'tiles';
  @override
  VerificationContext validateIntegrity(Insertable<Tile> instance,
      {bool isInserting = false}) {
    final context = VerificationContext();
    final data = instance.toColumns(true);
    if (data.containsKey('id')) {
      context.handle(_idMeta, id.isAcceptableOrUnknown(data['id']!, _idMeta));
    }
    if (data.containsKey('source')) {
      context.handle(_sourceMeta,
          source.isAcceptableOrUnknown(data['source']!, _sourceMeta));
    } else if (isInserting) {
      context.missing(_sourceMeta);
    }
    if (data.containsKey('z')) {
      context.handle(_zMeta, z.isAcceptableOrUnknown(data['z']!, _zMeta));
    } else if (isInserting) {
      context.missing(_zMeta);
    }
    if (data.containsKey('x')) {
      context.handle(_xMeta, x.isAcceptableOrUnknown(data['x']!, _xMeta));
    } else if (isInserting) {
      context.missing(_xMeta);
    }
    if (data.containsKey('y')) {
      context.handle(_yMeta, y.isAcceptableOrUnknown(data['y']!, _yMeta));
    } else if (isInserting) {
      context.missing(_yMeta);
    }
    if (data.containsKey('bytes')) {
      context.handle(
          _bytesMeta, bytes.isAcceptableOrUnknown(data['bytes']!, _bytesMeta));
    } else if (isInserting) {
      context.missing(_bytesMeta);
    }
    if (data.containsKey('etag')) {
      context.handle(
          _etagMeta, etag.isAcceptableOrUnknown(data['etag']!, _etagMeta));
    }
    if (data.containsKey('updated_at')) {
      context.handle(_updatedAtMeta,
          updatedAt.isAcceptableOrUnknown(data['updated_at']!, _updatedAtMeta));
    }
    if (data.containsKey('last_accessed')) {
      context.handle(
          _lastAccessedMeta,
          lastAccessed.isAcceptableOrUnknown(
              data['last_accessed']!, _lastAccessedMeta));
    }
    return context;
  }

  @override
  Set<GeneratedColumn> get $primaryKey => {id};
  @override
  List<Set<GeneratedColumn>> get uniqueKeys => [
        {source, z, x, y},
      ];
  @override
  Tile map(Map<String, dynamic> data, {String? tablePrefix}) {
    final effectivePrefix = tablePrefix != null ? '$tablePrefix.' : '';
    return Tile(
      id: attachedDatabase.typeMapping
          .read(DriftSqlType.int, data['${effectivePrefix}id'])!,
      source: attachedDatabase.typeMapping
          .read(DriftSqlType.string, data['${effectivePrefix}source'])!,
      z: attachedDatabase.typeMapping
          .read(DriftSqlType.int, data['${effectivePrefix}z'])!,
      x: attachedDatabase.typeMapping
          .read(DriftSqlType.int, data['${effectivePrefix}x'])!,
      y: attachedDatabase.typeMapping
          .read(DriftSqlType.int, data['${effectivePrefix}y'])!,
      bytes: attachedDatabase.typeMapping
          .read(DriftSqlType.blob, data['${effectivePrefix}bytes'])!,
      etag: attachedDatabase.typeMapping
          .read(DriftSqlType.string, data['${effectivePrefix}etag']),
      updatedAt: attachedDatabase.typeMapping
          .read(DriftSqlType.dateTime, data['${effectivePrefix}updated_at'])!,
      lastAccessed: attachedDatabase.typeMapping.read(
          DriftSqlType.dateTime, data['${effectivePrefix}last_accessed'])!,
    );
  }

  @override
  $TilesTable createAlias(String alias) {
    return $TilesTable(attachedDatabase, alias);
  }
}

class Tile extends DataClass implements Insertable<Tile> {
  final int id;
  final String source;
  final int z;
  final int x;
  final int y;
  final Uint8List bytes;
  final String? etag;
  final DateTime updatedAt;
  final DateTime lastAccessed;
  const Tile(
      {required this.id,
      required this.source,
      required this.z,
      required this.x,
      required this.y,
      required this.bytes,
      this.etag,
      required this.updatedAt,
      required this.lastAccessed});
  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    map['id'] = Variable<int>(id);
    map['source'] = Variable<String>(source);
    map['z'] = Variable<int>(z);
    map['x'] = Variable<int>(x);
    map['y'] = Variable<int>(y);
    map['bytes'] = Variable<Uint8List>(bytes);
    if (!nullToAbsent || etag != null) {
      map['etag'] = Variable<String>(etag);
    }
    map['updated_at'] = Variable<DateTime>(updatedAt);
    map['last_accessed'] = Variable<DateTime>(lastAccessed);
    return map;
  }

  TilesCompanion toCompanion(bool nullToAbsent) {
    return TilesCompanion(
      id: Value(id),
      source: Value(source),
      z: Value(z),
      x: Value(x),
      y: Value(y),
      bytes: Value(bytes),
      etag: etag == null && nullToAbsent ? const Value.absent() : Value(etag),
      updatedAt: Value(updatedAt),
      lastAccessed: Value(lastAccessed),
    );
  }

  factory Tile.fromJson(Map<String, dynamic> json,
      {ValueSerializer? serializer}) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return Tile(
      id: serializer.fromJson<int>(json['id']),
      source: serializer.fromJson<String>(json['source']),
      z: serializer.fromJson<int>(json['z']),
      x: serializer.fromJson<int>(json['x']),
      y: serializer.fromJson<int>(json['y']),
      bytes: serializer.fromJson<Uint8List>(json['bytes']),
      etag: serializer.fromJson<String?>(json['etag']),
      updatedAt: serializer.fromJson<DateTime>(json['updatedAt']),
      lastAccessed: serializer.fromJson<DateTime>(json['lastAccessed']),
    );
  }
  @override
  Map<String, dynamic> toJson({ValueSerializer? serializer}) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return <String, dynamic>{
      'id': serializer.toJson<int>(id),
      'source': serializer.toJson<String>(source),
      'z': serializer.toJson<int>(z),
      'x': serializer.toJson<int>(x),
      'y': serializer.toJson<int>(y),
      'bytes': serializer.toJson<Uint8List>(bytes),
      'etag': serializer.toJson<String?>(etag),
      'updatedAt': serializer.toJson<DateTime>(updatedAt),
      'lastAccessed': serializer.toJson<DateTime>(lastAccessed),
    };
  }

  Tile copyWith(
          {int? id,
          String? source,
          int? z,
          int? x,
          int? y,
          Uint8List? bytes,
          Value<String?> etag = const Value.absent(),
          DateTime? updatedAt,
          DateTime? lastAccessed}) =>
      Tile(
        id: id ?? this.id,
        source: source ?? this.source,
        z: z ?? this.z,
        x: x ?? this.x,
        y: y ?? this.y,
        bytes: bytes ?? this.bytes,
        etag: etag.present ? etag.value : this.etag,
        updatedAt: updatedAt ?? this.updatedAt,
        lastAccessed: lastAccessed ?? this.lastAccessed,
      );
  @override
  String toString() {
    return (StringBuffer('Tile(')
          ..write('id: $id, ')
          ..write('source: $source, ')
          ..write('z: $z, ')
          ..write('x: $x, ')
          ..write('y: $y, ')
          ..write('bytes: $bytes, ')
          ..write('etag: $etag, ')
          ..write('updatedAt: $updatedAt, ')
          ..write('lastAccessed: $lastAccessed')
          ..write(')'))
        .toString();
  }

  @override
  int get hashCode => Object.hash(id, source, z, x, y,
      $driftBlobEquality.hash(bytes), etag, updatedAt, lastAccessed);
  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      (other is Tile &&
          other.id == this.id &&
          other.source == this.source &&
          other.z == this.z &&
          other.x == this.x &&
          other.y == this.y &&
          $driftBlobEquality.equals(other.bytes, this.bytes) &&
          other.etag == this.etag &&
          other.updatedAt == this.updatedAt &&
          other.lastAccessed == this.lastAccessed);
}

class TilesCompanion extends UpdateCompanion<Tile> {
  final Value<int> id;
  final Value<String> source;
  final Value<int> z;
  final Value<int> x;
  final Value<int> y;
  final Value<Uint8List> bytes;
  final Value<String?> etag;
  final Value<DateTime> updatedAt;
  final Value<DateTime> lastAccessed;
  const TilesCompanion({
    this.id = const Value.absent(),
    this.source = const Value.absent(),
    this.z = const Value.absent(),
    this.x = const Value.absent(),
    this.y = const Value.absent(),
    this.bytes = const Value.absent(),
    this.etag = const Value.absent(),
    this.updatedAt = const Value.absent(),
    this.lastAccessed = const Value.absent(),
  });
  TilesCompanion.insert({
    this.id = const Value.absent(),
    required String source,
    required int z,
    required int x,
    required int y,
    required Uint8List bytes,
    this.etag = const Value.absent(),
    this.updatedAt = const Value.absent(),
    this.lastAccessed = const Value.absent(),
  })  : source = Value(source),
        z = Value(z),
        x = Value(x),
        y = Value(y),
        bytes = Value(bytes);
  static Insertable<Tile> custom({
    Expression<int>? id,
    Expression<String>? source,
    Expression<int>? z,
    Expression<int>? x,
    Expression<int>? y,
    Expression<Uint8List>? bytes,
    Expression<String>? etag,
    Expression<DateTime>? updatedAt,
    Expression<DateTime>? lastAccessed,
  }) {
    return RawValuesInsertable({
      if (id != null) 'id': id,
      if (source != null) 'source': source,
      if (z != null) 'z': z,
      if (x != null) 'x': x,
      if (y != null) 'y': y,
      if (bytes != null) 'bytes': bytes,
      if (etag != null) 'etag': etag,
      if (updatedAt != null) 'updated_at': updatedAt,
      if (lastAccessed != null) 'last_accessed': lastAccessed,
    });
  }

  TilesCompanion copyWith(
      {Value<int>? id,
      Value<String>? source,
      Value<int>? z,
      Value<int>? x,
      Value<int>? y,
      Value<Uint8List>? bytes,
      Value<String?>? etag,
      Value<DateTime>? updatedAt,
      Value<DateTime>? lastAccessed}) {
    return TilesCompanion(
      id: id ?? this.id,
      source: source ?? this.source,
      z: z ?? this.z,
      x: x ?? this.x,
      y: y ?? this.y,
      bytes: bytes ?? this.bytes,
      etag: etag ?? this.etag,
      updatedAt: updatedAt ?? this.updatedAt,
      lastAccessed: lastAccessed ?? this.lastAccessed,
    );
  }

  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    if (id.present) {
      map['id'] = Variable<int>(id.value);
    }
    if (source.present) {
      map['source'] = Variable<String>(source.value);
    }
    if (z.present) {
      map['z'] = Variable<int>(z.value);
    }
    if (x.present) {
      map['x'] = Variable<int>(x.value);
    }
    if (y.present) {
      map['y'] = Variable<int>(y.value);
    }
    if (bytes.present) {
      map['bytes'] = Variable<Uint8List>(bytes.value);
    }
    if (etag.present) {
      map['etag'] = Variable<String>(etag.value);
    }
    if (updatedAt.present) {
      map['updated_at'] = Variable<DateTime>(updatedAt.value);
    }
    if (lastAccessed.present) {
      map['last_accessed'] = Variable<DateTime>(lastAccessed.value);
    }
    return map;
  }

  @override
  String toString() {
    return (StringBuffer('TilesCompanion(')
          ..write('id: $id, ')
          ..write('source: $source, ')
          ..write('z: $z, ')
          ..write('x: $x, ')
          ..write('y: $y, ')
          ..write('bytes: $bytes, ')
          ..write('etag: $etag, ')
          ..write('updatedAt: $updatedAt, ')
          ..write('lastAccessed: $lastAccessed')
          ..write(')'))
        .toString();
  }
}

abstract class _$AppDb extends GeneratedDatabase {
  _$AppDb(QueryExecutor e) : super(e);
  _$AppDbManager get managers => _$AppDbManager(this);
  late final $TilesTable tiles = $TilesTable(this);
  @override
  Iterable<TableInfo<Table, Object?>> get allTables =>
      allSchemaEntities.whereType<TableInfo<Table, Object?>>();
  @override
  List<DatabaseSchemaEntity> get allSchemaEntities => [tiles];
}

typedef $$TilesTableInsertCompanionBuilder = TilesCompanion Function({
  Value<int> id,
  required String source,
  required int z,
  required int x,
  required int y,
  required Uint8List bytes,
  Value<String?> etag,
  Value<DateTime> updatedAt,
  Value<DateTime> lastAccessed,
});
typedef $$TilesTableUpdateCompanionBuilder = TilesCompanion Function({
  Value<int> id,
  Value<String> source,
  Value<int> z,
  Value<int> x,
  Value<int> y,
  Value<Uint8List> bytes,
  Value<String?> etag,
  Value<DateTime> updatedAt,
  Value<DateTime> lastAccessed,
});

class $$TilesTableTableManager extends RootTableManager<
    _$AppDb,
    $TilesTable,
    Tile,
    $$TilesTableFilterComposer,
    $$TilesTableOrderingComposer,
    $$TilesTableProcessedTableManager,
    $$TilesTableInsertCompanionBuilder,
    $$TilesTableUpdateCompanionBuilder> {
  $$TilesTableTableManager(_$AppDb db, $TilesTable table)
      : super(TableManagerState(
          db: db,
          table: table,
          filteringComposer:
              $$TilesTableFilterComposer(ComposerState(db, table)),
          orderingComposer:
              $$TilesTableOrderingComposer(ComposerState(db, table)),
          getChildManagerBuilder: (p) => $$TilesTableProcessedTableManager(p),
          getUpdateCompanionBuilder: ({
            Value<int> id = const Value.absent(),
            Value<String> source = const Value.absent(),
            Value<int> z = const Value.absent(),
            Value<int> x = const Value.absent(),
            Value<int> y = const Value.absent(),
            Value<Uint8List> bytes = const Value.absent(),
            Value<String?> etag = const Value.absent(),
            Value<DateTime> updatedAt = const Value.absent(),
            Value<DateTime> lastAccessed = const Value.absent(),
          }) =>
              TilesCompanion(
            id: id,
            source: source,
            z: z,
            x: x,
            y: y,
            bytes: bytes,
            etag: etag,
            updatedAt: updatedAt,
            lastAccessed: lastAccessed,
          ),
          getInsertCompanionBuilder: ({
            Value<int> id = const Value.absent(),
            required String source,
            required int z,
            required int x,
            required int y,
            required Uint8List bytes,
            Value<String?> etag = const Value.absent(),
            Value<DateTime> updatedAt = const Value.absent(),
            Value<DateTime> lastAccessed = const Value.absent(),
          }) =>
              TilesCompanion.insert(
            id: id,
            source: source,
            z: z,
            x: x,
            y: y,
            bytes: bytes,
            etag: etag,
            updatedAt: updatedAt,
            lastAccessed: lastAccessed,
          ),
        ));
}

class $$TilesTableProcessedTableManager extends ProcessedTableManager<
    _$AppDb,
    $TilesTable,
    Tile,
    $$TilesTableFilterComposer,
    $$TilesTableOrderingComposer,
    $$TilesTableProcessedTableManager,
    $$TilesTableInsertCompanionBuilder,
    $$TilesTableUpdateCompanionBuilder> {
  $$TilesTableProcessedTableManager(super.$state);
}

class $$TilesTableFilterComposer extends FilterComposer<_$AppDb, $TilesTable> {
  $$TilesTableFilterComposer(super.$state);
  ColumnFilters<int> get id => $state.composableBuilder(
      column: $state.table.id,
      builder: (column, joinBuilders) =>
          ColumnFilters(column, joinBuilders: joinBuilders));

  ColumnFilters<String> get source => $state.composableBuilder(
      column: $state.table.source,
      builder: (column, joinBuilders) =>
          ColumnFilters(column, joinBuilders: joinBuilders));

  ColumnFilters<int> get z => $state.composableBuilder(
      column: $state.table.z,
      builder: (column, joinBuilders) =>
          ColumnFilters(column, joinBuilders: joinBuilders));

  ColumnFilters<int> get x => $state.composableBuilder(
      column: $state.table.x,
      builder: (column, joinBuilders) =>
          ColumnFilters(column, joinBuilders: joinBuilders));

  ColumnFilters<int> get y => $state.composableBuilder(
      column: $state.table.y,
      builder: (column, joinBuilders) =>
          ColumnFilters(column, joinBuilders: joinBuilders));

  ColumnFilters<Uint8List> get bytes => $state.composableBuilder(
      column: $state.table.bytes,
      builder: (column, joinBuilders) =>
          ColumnFilters(column, joinBuilders: joinBuilders));

  ColumnFilters<String> get etag => $state.composableBuilder(
      column: $state.table.etag,
      builder: (column, joinBuilders) =>
          ColumnFilters(column, joinBuilders: joinBuilders));

  ColumnFilters<DateTime> get updatedAt => $state.composableBuilder(
      column: $state.table.updatedAt,
      builder: (column, joinBuilders) =>
          ColumnFilters(column, joinBuilders: joinBuilders));

  ColumnFilters<DateTime> get lastAccessed => $state.composableBuilder(
      column: $state.table.lastAccessed,
      builder: (column, joinBuilders) =>
          ColumnFilters(column, joinBuilders: joinBuilders));
}

class $$TilesTableOrderingComposer
    extends OrderingComposer<_$AppDb, $TilesTable> {
  $$TilesTableOrderingComposer(super.$state);
  ColumnOrderings<int> get id => $state.composableBuilder(
      column: $state.table.id,
      builder: (column, joinBuilders) =>
          ColumnOrderings(column, joinBuilders: joinBuilders));

  ColumnOrderings<String> get source => $state.composableBuilder(
      column: $state.table.source,
      builder: (column, joinBuilders) =>
          ColumnOrderings(column, joinBuilders: joinBuilders));

  ColumnOrderings<int> get z => $state.composableBuilder(
      column: $state.table.z,
      builder: (column, joinBuilders) =>
          ColumnOrderings(column, joinBuilders: joinBuilders));

  ColumnOrderings<int> get x => $state.composableBuilder(
      column: $state.table.x,
      builder: (column, joinBuilders) =>
          ColumnOrderings(column, joinBuilders: joinBuilders));

  ColumnOrderings<int> get y => $state.composableBuilder(
      column: $state.table.y,
      builder: (column, joinBuilders) =>
          ColumnOrderings(column, joinBuilders: joinBuilders));

  ColumnOrderings<Uint8List> get bytes => $state.composableBuilder(
      column: $state.table.bytes,
      builder: (column, joinBuilders) =>
          ColumnOrderings(column, joinBuilders: joinBuilders));

  ColumnOrderings<String> get etag => $state.composableBuilder(
      column: $state.table.etag,
      builder: (column, joinBuilders) =>
          ColumnOrderings(column, joinBuilders: joinBuilders));

  ColumnOrderings<DateTime> get updatedAt => $state.composableBuilder(
      column: $state.table.updatedAt,
      builder: (column, joinBuilders) =>
          ColumnOrderings(column, joinBuilders: joinBuilders));

  ColumnOrderings<DateTime> get lastAccessed => $state.composableBuilder(
      column: $state.table.lastAccessed,
      builder: (column, joinBuilders) =>
          ColumnOrderings(column, joinBuilders: joinBuilders));
}

class _$AppDbManager {
  final _$AppDb _db;
  _$AppDbManager(this._db);
  $$TilesTableTableManager get tiles =>
      $$TilesTableTableManager(_db, _db.tiles);
}
