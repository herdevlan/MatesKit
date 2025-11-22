// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'transferencias.isar.dart';

// **************************************************************************
// IsarCollectionGenerator
// **************************************************************************

// coverage:ignore-file
// ignore_for_file: duplicate_ignore, non_constant_identifier_names, constant_identifier_names, invalid_use_of_protected_member, unnecessary_cast, prefer_const_constructors, lines_longer_than_80_chars, require_trailing_commas, inference_failure_on_function_invocation, unnecessary_parenthesis, unnecessary_raw_strings, unnecessary_null_checks, join_return_with_assignment, prefer_final_locals, avoid_js_rounded_ints, avoid_positional_boolean_parameters, always_specify_types

extension GetTransferenciaLocalCollection on Isar {
  IsarCollection<TransferenciaLocal> get transferenciaLocals =>
      this.collection();
}

const TransferenciaLocalSchema = CollectionSchema(
  name: r'TransferenciaLocal',
  id: -6344084706292535984,
  properties: {
    r'autorId': PropertySchema(
      id: 0,
      name: r'autorId',
      type: IsarType.string,
    ),
    r'createdAt': PropertySchema(
      id: 1,
      name: r'createdAt',
      type: IsarType.dateTime,
    ),
    r'destinoId': PropertySchema(
      id: 2,
      name: r'destinoId',
      type: IsarType.string,
    ),
    r'detallesJson': PropertySchema(
      id: 3,
      name: r'detallesJson',
      type: IsarType.stringList,
    ),
    r'isSynced': PropertySchema(
      id: 4,
      name: r'isSynced',
      type: IsarType.bool,
    ),
    r'origenId': PropertySchema(
      id: 5,
      name: r'origenId',
      type: IsarType.string,
    ),
    r'transferenciaIdServer': PropertySchema(
      id: 6,
      name: r'transferenciaIdServer',
      type: IsarType.string,
    )
  },
  estimateSize: _transferenciaLocalEstimateSize,
  serialize: _transferenciaLocalSerialize,
  deserialize: _transferenciaLocalDeserialize,
  deserializeProp: _transferenciaLocalDeserializeProp,
  idName: r'id',
  indexes: {},
  links: {},
  embeddedSchemas: {},
  getId: _transferenciaLocalGetId,
  getLinks: _transferenciaLocalGetLinks,
  attach: _transferenciaLocalAttach,
  version: '3.1.0+1',
);

int _transferenciaLocalEstimateSize(
  TransferenciaLocal object,
  List<int> offsets,
  Map<Type, List<int>> allOffsets,
) {
  var bytesCount = offsets.last;
  bytesCount += 3 + object.autorId.length * 3;
  bytesCount += 3 + object.destinoId.length * 3;
  bytesCount += 3 + object.detallesJson.length * 3;
  {
    for (var i = 0; i < object.detallesJson.length; i++) {
      final value = object.detallesJson[i];
      bytesCount += value.length * 3;
    }
  }
  bytesCount += 3 + object.origenId.length * 3;
  bytesCount += 3 + object.transferenciaIdServer.length * 3;
  return bytesCount;
}

void _transferenciaLocalSerialize(
  TransferenciaLocal object,
  IsarWriter writer,
  List<int> offsets,
  Map<Type, List<int>> allOffsets,
) {
  writer.writeString(offsets[0], object.autorId);
  writer.writeDateTime(offsets[1], object.createdAt);
  writer.writeString(offsets[2], object.destinoId);
  writer.writeStringList(offsets[3], object.detallesJson);
  writer.writeBool(offsets[4], object.isSynced);
  writer.writeString(offsets[5], object.origenId);
  writer.writeString(offsets[6], object.transferenciaIdServer);
}

TransferenciaLocal _transferenciaLocalDeserialize(
  Id id,
  IsarReader reader,
  List<int> offsets,
  Map<Type, List<int>> allOffsets,
) {
  final object = TransferenciaLocal();
  object.autorId = reader.readString(offsets[0]);
  object.createdAt = reader.readDateTime(offsets[1]);
  object.destinoId = reader.readString(offsets[2]);
  object.detallesJson = reader.readStringList(offsets[3]) ?? [];
  object.id = id;
  object.isSynced = reader.readBool(offsets[4]);
  object.origenId = reader.readString(offsets[5]);
  object.transferenciaIdServer = reader.readString(offsets[6]);
  return object;
}

P _transferenciaLocalDeserializeProp<P>(
  IsarReader reader,
  int propertyId,
  int offset,
  Map<Type, List<int>> allOffsets,
) {
  switch (propertyId) {
    case 0:
      return (reader.readString(offset)) as P;
    case 1:
      return (reader.readDateTime(offset)) as P;
    case 2:
      return (reader.readString(offset)) as P;
    case 3:
      return (reader.readStringList(offset) ?? []) as P;
    case 4:
      return (reader.readBool(offset)) as P;
    case 5:
      return (reader.readString(offset)) as P;
    case 6:
      return (reader.readString(offset)) as P;
    default:
      throw IsarError('Unknown property with id $propertyId');
  }
}

Id _transferenciaLocalGetId(TransferenciaLocal object) {
  return object.id;
}

List<IsarLinkBase<dynamic>> _transferenciaLocalGetLinks(
    TransferenciaLocal object) {
  return [];
}

void _transferenciaLocalAttach(
    IsarCollection<dynamic> col, Id id, TransferenciaLocal object) {
  object.id = id;
}

extension TransferenciaLocalQueryWhereSort
    on QueryBuilder<TransferenciaLocal, TransferenciaLocal, QWhere> {
  QueryBuilder<TransferenciaLocal, TransferenciaLocal, QAfterWhere> anyId() {
    return QueryBuilder.apply(this, (query) {
      return query.addWhereClause(const IdWhereClause.any());
    });
  }
}

extension TransferenciaLocalQueryWhere
    on QueryBuilder<TransferenciaLocal, TransferenciaLocal, QWhereClause> {
  QueryBuilder<TransferenciaLocal, TransferenciaLocal, QAfterWhereClause>
      idEqualTo(Id id) {
    return QueryBuilder.apply(this, (query) {
      return query.addWhereClause(IdWhereClause.between(
        lower: id,
        upper: id,
      ));
    });
  }

  QueryBuilder<TransferenciaLocal, TransferenciaLocal, QAfterWhereClause>
      idNotEqualTo(Id id) {
    return QueryBuilder.apply(this, (query) {
      if (query.whereSort == Sort.asc) {
        return query
            .addWhereClause(
              IdWhereClause.lessThan(upper: id, includeUpper: false),
            )
            .addWhereClause(
              IdWhereClause.greaterThan(lower: id, includeLower: false),
            );
      } else {
        return query
            .addWhereClause(
              IdWhereClause.greaterThan(lower: id, includeLower: false),
            )
            .addWhereClause(
              IdWhereClause.lessThan(upper: id, includeUpper: false),
            );
      }
    });
  }

  QueryBuilder<TransferenciaLocal, TransferenciaLocal, QAfterWhereClause>
      idGreaterThan(Id id, {bool include = false}) {
    return QueryBuilder.apply(this, (query) {
      return query.addWhereClause(
        IdWhereClause.greaterThan(lower: id, includeLower: include),
      );
    });
  }

  QueryBuilder<TransferenciaLocal, TransferenciaLocal, QAfterWhereClause>
      idLessThan(Id id, {bool include = false}) {
    return QueryBuilder.apply(this, (query) {
      return query.addWhereClause(
        IdWhereClause.lessThan(upper: id, includeUpper: include),
      );
    });
  }

  QueryBuilder<TransferenciaLocal, TransferenciaLocal, QAfterWhereClause>
      idBetween(
    Id lowerId,
    Id upperId, {
    bool includeLower = true,
    bool includeUpper = true,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addWhereClause(IdWhereClause.between(
        lower: lowerId,
        includeLower: includeLower,
        upper: upperId,
        includeUpper: includeUpper,
      ));
    });
  }
}

extension TransferenciaLocalQueryFilter
    on QueryBuilder<TransferenciaLocal, TransferenciaLocal, QFilterCondition> {
  QueryBuilder<TransferenciaLocal, TransferenciaLocal, QAfterFilterCondition>
      autorIdEqualTo(
    String value, {
    bool caseSensitive = true,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.equalTo(
        property: r'autorId',
        value: value,
        caseSensitive: caseSensitive,
      ));
    });
  }

  QueryBuilder<TransferenciaLocal, TransferenciaLocal, QAfterFilterCondition>
      autorIdGreaterThan(
    String value, {
    bool include = false,
    bool caseSensitive = true,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.greaterThan(
        include: include,
        property: r'autorId',
        value: value,
        caseSensitive: caseSensitive,
      ));
    });
  }

  QueryBuilder<TransferenciaLocal, TransferenciaLocal, QAfterFilterCondition>
      autorIdLessThan(
    String value, {
    bool include = false,
    bool caseSensitive = true,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.lessThan(
        include: include,
        property: r'autorId',
        value: value,
        caseSensitive: caseSensitive,
      ));
    });
  }

  QueryBuilder<TransferenciaLocal, TransferenciaLocal, QAfterFilterCondition>
      autorIdBetween(
    String lower,
    String upper, {
    bool includeLower = true,
    bool includeUpper = true,
    bool caseSensitive = true,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.between(
        property: r'autorId',
        lower: lower,
        includeLower: includeLower,
        upper: upper,
        includeUpper: includeUpper,
        caseSensitive: caseSensitive,
      ));
    });
  }

  QueryBuilder<TransferenciaLocal, TransferenciaLocal, QAfterFilterCondition>
      autorIdStartsWith(
    String value, {
    bool caseSensitive = true,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.startsWith(
        property: r'autorId',
        value: value,
        caseSensitive: caseSensitive,
      ));
    });
  }

  QueryBuilder<TransferenciaLocal, TransferenciaLocal, QAfterFilterCondition>
      autorIdEndsWith(
    String value, {
    bool caseSensitive = true,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.endsWith(
        property: r'autorId',
        value: value,
        caseSensitive: caseSensitive,
      ));
    });
  }

  QueryBuilder<TransferenciaLocal, TransferenciaLocal, QAfterFilterCondition>
      autorIdContains(String value, {bool caseSensitive = true}) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.contains(
        property: r'autorId',
        value: value,
        caseSensitive: caseSensitive,
      ));
    });
  }

  QueryBuilder<TransferenciaLocal, TransferenciaLocal, QAfterFilterCondition>
      autorIdMatches(String pattern, {bool caseSensitive = true}) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.matches(
        property: r'autorId',
        wildcard: pattern,
        caseSensitive: caseSensitive,
      ));
    });
  }

  QueryBuilder<TransferenciaLocal, TransferenciaLocal, QAfterFilterCondition>
      autorIdIsEmpty() {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.equalTo(
        property: r'autorId',
        value: '',
      ));
    });
  }

  QueryBuilder<TransferenciaLocal, TransferenciaLocal, QAfterFilterCondition>
      autorIdIsNotEmpty() {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.greaterThan(
        property: r'autorId',
        value: '',
      ));
    });
  }

  QueryBuilder<TransferenciaLocal, TransferenciaLocal, QAfterFilterCondition>
      createdAtEqualTo(DateTime value) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.equalTo(
        property: r'createdAt',
        value: value,
      ));
    });
  }

  QueryBuilder<TransferenciaLocal, TransferenciaLocal, QAfterFilterCondition>
      createdAtGreaterThan(
    DateTime value, {
    bool include = false,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.greaterThan(
        include: include,
        property: r'createdAt',
        value: value,
      ));
    });
  }

  QueryBuilder<TransferenciaLocal, TransferenciaLocal, QAfterFilterCondition>
      createdAtLessThan(
    DateTime value, {
    bool include = false,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.lessThan(
        include: include,
        property: r'createdAt',
        value: value,
      ));
    });
  }

  QueryBuilder<TransferenciaLocal, TransferenciaLocal, QAfterFilterCondition>
      createdAtBetween(
    DateTime lower,
    DateTime upper, {
    bool includeLower = true,
    bool includeUpper = true,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.between(
        property: r'createdAt',
        lower: lower,
        includeLower: includeLower,
        upper: upper,
        includeUpper: includeUpper,
      ));
    });
  }

  QueryBuilder<TransferenciaLocal, TransferenciaLocal, QAfterFilterCondition>
      destinoIdEqualTo(
    String value, {
    bool caseSensitive = true,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.equalTo(
        property: r'destinoId',
        value: value,
        caseSensitive: caseSensitive,
      ));
    });
  }

  QueryBuilder<TransferenciaLocal, TransferenciaLocal, QAfterFilterCondition>
      destinoIdGreaterThan(
    String value, {
    bool include = false,
    bool caseSensitive = true,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.greaterThan(
        include: include,
        property: r'destinoId',
        value: value,
        caseSensitive: caseSensitive,
      ));
    });
  }

  QueryBuilder<TransferenciaLocal, TransferenciaLocal, QAfterFilterCondition>
      destinoIdLessThan(
    String value, {
    bool include = false,
    bool caseSensitive = true,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.lessThan(
        include: include,
        property: r'destinoId',
        value: value,
        caseSensitive: caseSensitive,
      ));
    });
  }

  QueryBuilder<TransferenciaLocal, TransferenciaLocal, QAfterFilterCondition>
      destinoIdBetween(
    String lower,
    String upper, {
    bool includeLower = true,
    bool includeUpper = true,
    bool caseSensitive = true,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.between(
        property: r'destinoId',
        lower: lower,
        includeLower: includeLower,
        upper: upper,
        includeUpper: includeUpper,
        caseSensitive: caseSensitive,
      ));
    });
  }

  QueryBuilder<TransferenciaLocal, TransferenciaLocal, QAfterFilterCondition>
      destinoIdStartsWith(
    String value, {
    bool caseSensitive = true,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.startsWith(
        property: r'destinoId',
        value: value,
        caseSensitive: caseSensitive,
      ));
    });
  }

  QueryBuilder<TransferenciaLocal, TransferenciaLocal, QAfterFilterCondition>
      destinoIdEndsWith(
    String value, {
    bool caseSensitive = true,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.endsWith(
        property: r'destinoId',
        value: value,
        caseSensitive: caseSensitive,
      ));
    });
  }

  QueryBuilder<TransferenciaLocal, TransferenciaLocal, QAfterFilterCondition>
      destinoIdContains(String value, {bool caseSensitive = true}) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.contains(
        property: r'destinoId',
        value: value,
        caseSensitive: caseSensitive,
      ));
    });
  }

  QueryBuilder<TransferenciaLocal, TransferenciaLocal, QAfterFilterCondition>
      destinoIdMatches(String pattern, {bool caseSensitive = true}) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.matches(
        property: r'destinoId',
        wildcard: pattern,
        caseSensitive: caseSensitive,
      ));
    });
  }

  QueryBuilder<TransferenciaLocal, TransferenciaLocal, QAfterFilterCondition>
      destinoIdIsEmpty() {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.equalTo(
        property: r'destinoId',
        value: '',
      ));
    });
  }

  QueryBuilder<TransferenciaLocal, TransferenciaLocal, QAfterFilterCondition>
      destinoIdIsNotEmpty() {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.greaterThan(
        property: r'destinoId',
        value: '',
      ));
    });
  }

  QueryBuilder<TransferenciaLocal, TransferenciaLocal, QAfterFilterCondition>
      detallesJsonElementEqualTo(
    String value, {
    bool caseSensitive = true,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.equalTo(
        property: r'detallesJson',
        value: value,
        caseSensitive: caseSensitive,
      ));
    });
  }

  QueryBuilder<TransferenciaLocal, TransferenciaLocal, QAfterFilterCondition>
      detallesJsonElementGreaterThan(
    String value, {
    bool include = false,
    bool caseSensitive = true,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.greaterThan(
        include: include,
        property: r'detallesJson',
        value: value,
        caseSensitive: caseSensitive,
      ));
    });
  }

  QueryBuilder<TransferenciaLocal, TransferenciaLocal, QAfterFilterCondition>
      detallesJsonElementLessThan(
    String value, {
    bool include = false,
    bool caseSensitive = true,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.lessThan(
        include: include,
        property: r'detallesJson',
        value: value,
        caseSensitive: caseSensitive,
      ));
    });
  }

  QueryBuilder<TransferenciaLocal, TransferenciaLocal, QAfterFilterCondition>
      detallesJsonElementBetween(
    String lower,
    String upper, {
    bool includeLower = true,
    bool includeUpper = true,
    bool caseSensitive = true,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.between(
        property: r'detallesJson',
        lower: lower,
        includeLower: includeLower,
        upper: upper,
        includeUpper: includeUpper,
        caseSensitive: caseSensitive,
      ));
    });
  }

  QueryBuilder<TransferenciaLocal, TransferenciaLocal, QAfterFilterCondition>
      detallesJsonElementStartsWith(
    String value, {
    bool caseSensitive = true,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.startsWith(
        property: r'detallesJson',
        value: value,
        caseSensitive: caseSensitive,
      ));
    });
  }

  QueryBuilder<TransferenciaLocal, TransferenciaLocal, QAfterFilterCondition>
      detallesJsonElementEndsWith(
    String value, {
    bool caseSensitive = true,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.endsWith(
        property: r'detallesJson',
        value: value,
        caseSensitive: caseSensitive,
      ));
    });
  }

  QueryBuilder<TransferenciaLocal, TransferenciaLocal, QAfterFilterCondition>
      detallesJsonElementContains(String value, {bool caseSensitive = true}) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.contains(
        property: r'detallesJson',
        value: value,
        caseSensitive: caseSensitive,
      ));
    });
  }

  QueryBuilder<TransferenciaLocal, TransferenciaLocal, QAfterFilterCondition>
      detallesJsonElementMatches(String pattern, {bool caseSensitive = true}) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.matches(
        property: r'detallesJson',
        wildcard: pattern,
        caseSensitive: caseSensitive,
      ));
    });
  }

  QueryBuilder<TransferenciaLocal, TransferenciaLocal, QAfterFilterCondition>
      detallesJsonElementIsEmpty() {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.equalTo(
        property: r'detallesJson',
        value: '',
      ));
    });
  }

  QueryBuilder<TransferenciaLocal, TransferenciaLocal, QAfterFilterCondition>
      detallesJsonElementIsNotEmpty() {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.greaterThan(
        property: r'detallesJson',
        value: '',
      ));
    });
  }

  QueryBuilder<TransferenciaLocal, TransferenciaLocal, QAfterFilterCondition>
      detallesJsonLengthEqualTo(int length) {
    return QueryBuilder.apply(this, (query) {
      return query.listLength(
        r'detallesJson',
        length,
        true,
        length,
        true,
      );
    });
  }

  QueryBuilder<TransferenciaLocal, TransferenciaLocal, QAfterFilterCondition>
      detallesJsonIsEmpty() {
    return QueryBuilder.apply(this, (query) {
      return query.listLength(
        r'detallesJson',
        0,
        true,
        0,
        true,
      );
    });
  }

  QueryBuilder<TransferenciaLocal, TransferenciaLocal, QAfterFilterCondition>
      detallesJsonIsNotEmpty() {
    return QueryBuilder.apply(this, (query) {
      return query.listLength(
        r'detallesJson',
        0,
        false,
        999999,
        true,
      );
    });
  }

  QueryBuilder<TransferenciaLocal, TransferenciaLocal, QAfterFilterCondition>
      detallesJsonLengthLessThan(
    int length, {
    bool include = false,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.listLength(
        r'detallesJson',
        0,
        true,
        length,
        include,
      );
    });
  }

  QueryBuilder<TransferenciaLocal, TransferenciaLocal, QAfterFilterCondition>
      detallesJsonLengthGreaterThan(
    int length, {
    bool include = false,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.listLength(
        r'detallesJson',
        length,
        include,
        999999,
        true,
      );
    });
  }

  QueryBuilder<TransferenciaLocal, TransferenciaLocal, QAfterFilterCondition>
      detallesJsonLengthBetween(
    int lower,
    int upper, {
    bool includeLower = true,
    bool includeUpper = true,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.listLength(
        r'detallesJson',
        lower,
        includeLower,
        upper,
        includeUpper,
      );
    });
  }

  QueryBuilder<TransferenciaLocal, TransferenciaLocal, QAfterFilterCondition>
      idEqualTo(Id value) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.equalTo(
        property: r'id',
        value: value,
      ));
    });
  }

  QueryBuilder<TransferenciaLocal, TransferenciaLocal, QAfterFilterCondition>
      idGreaterThan(
    Id value, {
    bool include = false,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.greaterThan(
        include: include,
        property: r'id',
        value: value,
      ));
    });
  }

  QueryBuilder<TransferenciaLocal, TransferenciaLocal, QAfterFilterCondition>
      idLessThan(
    Id value, {
    bool include = false,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.lessThan(
        include: include,
        property: r'id',
        value: value,
      ));
    });
  }

  QueryBuilder<TransferenciaLocal, TransferenciaLocal, QAfterFilterCondition>
      idBetween(
    Id lower,
    Id upper, {
    bool includeLower = true,
    bool includeUpper = true,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.between(
        property: r'id',
        lower: lower,
        includeLower: includeLower,
        upper: upper,
        includeUpper: includeUpper,
      ));
    });
  }

  QueryBuilder<TransferenciaLocal, TransferenciaLocal, QAfterFilterCondition>
      isSyncedEqualTo(bool value) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.equalTo(
        property: r'isSynced',
        value: value,
      ));
    });
  }

  QueryBuilder<TransferenciaLocal, TransferenciaLocal, QAfterFilterCondition>
      origenIdEqualTo(
    String value, {
    bool caseSensitive = true,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.equalTo(
        property: r'origenId',
        value: value,
        caseSensitive: caseSensitive,
      ));
    });
  }

  QueryBuilder<TransferenciaLocal, TransferenciaLocal, QAfterFilterCondition>
      origenIdGreaterThan(
    String value, {
    bool include = false,
    bool caseSensitive = true,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.greaterThan(
        include: include,
        property: r'origenId',
        value: value,
        caseSensitive: caseSensitive,
      ));
    });
  }

  QueryBuilder<TransferenciaLocal, TransferenciaLocal, QAfterFilterCondition>
      origenIdLessThan(
    String value, {
    bool include = false,
    bool caseSensitive = true,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.lessThan(
        include: include,
        property: r'origenId',
        value: value,
        caseSensitive: caseSensitive,
      ));
    });
  }

  QueryBuilder<TransferenciaLocal, TransferenciaLocal, QAfterFilterCondition>
      origenIdBetween(
    String lower,
    String upper, {
    bool includeLower = true,
    bool includeUpper = true,
    bool caseSensitive = true,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.between(
        property: r'origenId',
        lower: lower,
        includeLower: includeLower,
        upper: upper,
        includeUpper: includeUpper,
        caseSensitive: caseSensitive,
      ));
    });
  }

  QueryBuilder<TransferenciaLocal, TransferenciaLocal, QAfterFilterCondition>
      origenIdStartsWith(
    String value, {
    bool caseSensitive = true,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.startsWith(
        property: r'origenId',
        value: value,
        caseSensitive: caseSensitive,
      ));
    });
  }

  QueryBuilder<TransferenciaLocal, TransferenciaLocal, QAfterFilterCondition>
      origenIdEndsWith(
    String value, {
    bool caseSensitive = true,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.endsWith(
        property: r'origenId',
        value: value,
        caseSensitive: caseSensitive,
      ));
    });
  }

  QueryBuilder<TransferenciaLocal, TransferenciaLocal, QAfterFilterCondition>
      origenIdContains(String value, {bool caseSensitive = true}) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.contains(
        property: r'origenId',
        value: value,
        caseSensitive: caseSensitive,
      ));
    });
  }

  QueryBuilder<TransferenciaLocal, TransferenciaLocal, QAfterFilterCondition>
      origenIdMatches(String pattern, {bool caseSensitive = true}) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.matches(
        property: r'origenId',
        wildcard: pattern,
        caseSensitive: caseSensitive,
      ));
    });
  }

  QueryBuilder<TransferenciaLocal, TransferenciaLocal, QAfterFilterCondition>
      origenIdIsEmpty() {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.equalTo(
        property: r'origenId',
        value: '',
      ));
    });
  }

  QueryBuilder<TransferenciaLocal, TransferenciaLocal, QAfterFilterCondition>
      origenIdIsNotEmpty() {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.greaterThan(
        property: r'origenId',
        value: '',
      ));
    });
  }

  QueryBuilder<TransferenciaLocal, TransferenciaLocal, QAfterFilterCondition>
      transferenciaIdServerEqualTo(
    String value, {
    bool caseSensitive = true,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.equalTo(
        property: r'transferenciaIdServer',
        value: value,
        caseSensitive: caseSensitive,
      ));
    });
  }

  QueryBuilder<TransferenciaLocal, TransferenciaLocal, QAfterFilterCondition>
      transferenciaIdServerGreaterThan(
    String value, {
    bool include = false,
    bool caseSensitive = true,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.greaterThan(
        include: include,
        property: r'transferenciaIdServer',
        value: value,
        caseSensitive: caseSensitive,
      ));
    });
  }

  QueryBuilder<TransferenciaLocal, TransferenciaLocal, QAfterFilterCondition>
      transferenciaIdServerLessThan(
    String value, {
    bool include = false,
    bool caseSensitive = true,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.lessThan(
        include: include,
        property: r'transferenciaIdServer',
        value: value,
        caseSensitive: caseSensitive,
      ));
    });
  }

  QueryBuilder<TransferenciaLocal, TransferenciaLocal, QAfterFilterCondition>
      transferenciaIdServerBetween(
    String lower,
    String upper, {
    bool includeLower = true,
    bool includeUpper = true,
    bool caseSensitive = true,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.between(
        property: r'transferenciaIdServer',
        lower: lower,
        includeLower: includeLower,
        upper: upper,
        includeUpper: includeUpper,
        caseSensitive: caseSensitive,
      ));
    });
  }

  QueryBuilder<TransferenciaLocal, TransferenciaLocal, QAfterFilterCondition>
      transferenciaIdServerStartsWith(
    String value, {
    bool caseSensitive = true,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.startsWith(
        property: r'transferenciaIdServer',
        value: value,
        caseSensitive: caseSensitive,
      ));
    });
  }

  QueryBuilder<TransferenciaLocal, TransferenciaLocal, QAfterFilterCondition>
      transferenciaIdServerEndsWith(
    String value, {
    bool caseSensitive = true,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.endsWith(
        property: r'transferenciaIdServer',
        value: value,
        caseSensitive: caseSensitive,
      ));
    });
  }

  QueryBuilder<TransferenciaLocal, TransferenciaLocal, QAfterFilterCondition>
      transferenciaIdServerContains(String value, {bool caseSensitive = true}) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.contains(
        property: r'transferenciaIdServer',
        value: value,
        caseSensitive: caseSensitive,
      ));
    });
  }

  QueryBuilder<TransferenciaLocal, TransferenciaLocal, QAfterFilterCondition>
      transferenciaIdServerMatches(String pattern,
          {bool caseSensitive = true}) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.matches(
        property: r'transferenciaIdServer',
        wildcard: pattern,
        caseSensitive: caseSensitive,
      ));
    });
  }

  QueryBuilder<TransferenciaLocal, TransferenciaLocal, QAfterFilterCondition>
      transferenciaIdServerIsEmpty() {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.equalTo(
        property: r'transferenciaIdServer',
        value: '',
      ));
    });
  }

  QueryBuilder<TransferenciaLocal, TransferenciaLocal, QAfterFilterCondition>
      transferenciaIdServerIsNotEmpty() {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.greaterThan(
        property: r'transferenciaIdServer',
        value: '',
      ));
    });
  }
}

extension TransferenciaLocalQueryObject
    on QueryBuilder<TransferenciaLocal, TransferenciaLocal, QFilterCondition> {}

extension TransferenciaLocalQueryLinks
    on QueryBuilder<TransferenciaLocal, TransferenciaLocal, QFilterCondition> {}

extension TransferenciaLocalQuerySortBy
    on QueryBuilder<TransferenciaLocal, TransferenciaLocal, QSortBy> {
  QueryBuilder<TransferenciaLocal, TransferenciaLocal, QAfterSortBy>
      sortByAutorId() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'autorId', Sort.asc);
    });
  }

  QueryBuilder<TransferenciaLocal, TransferenciaLocal, QAfterSortBy>
      sortByAutorIdDesc() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'autorId', Sort.desc);
    });
  }

  QueryBuilder<TransferenciaLocal, TransferenciaLocal, QAfterSortBy>
      sortByCreatedAt() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'createdAt', Sort.asc);
    });
  }

  QueryBuilder<TransferenciaLocal, TransferenciaLocal, QAfterSortBy>
      sortByCreatedAtDesc() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'createdAt', Sort.desc);
    });
  }

  QueryBuilder<TransferenciaLocal, TransferenciaLocal, QAfterSortBy>
      sortByDestinoId() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'destinoId', Sort.asc);
    });
  }

  QueryBuilder<TransferenciaLocal, TransferenciaLocal, QAfterSortBy>
      sortByDestinoIdDesc() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'destinoId', Sort.desc);
    });
  }

  QueryBuilder<TransferenciaLocal, TransferenciaLocal, QAfterSortBy>
      sortByIsSynced() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'isSynced', Sort.asc);
    });
  }

  QueryBuilder<TransferenciaLocal, TransferenciaLocal, QAfterSortBy>
      sortByIsSyncedDesc() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'isSynced', Sort.desc);
    });
  }

  QueryBuilder<TransferenciaLocal, TransferenciaLocal, QAfterSortBy>
      sortByOrigenId() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'origenId', Sort.asc);
    });
  }

  QueryBuilder<TransferenciaLocal, TransferenciaLocal, QAfterSortBy>
      sortByOrigenIdDesc() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'origenId', Sort.desc);
    });
  }

  QueryBuilder<TransferenciaLocal, TransferenciaLocal, QAfterSortBy>
      sortByTransferenciaIdServer() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'transferenciaIdServer', Sort.asc);
    });
  }

  QueryBuilder<TransferenciaLocal, TransferenciaLocal, QAfterSortBy>
      sortByTransferenciaIdServerDesc() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'transferenciaIdServer', Sort.desc);
    });
  }
}

extension TransferenciaLocalQuerySortThenBy
    on QueryBuilder<TransferenciaLocal, TransferenciaLocal, QSortThenBy> {
  QueryBuilder<TransferenciaLocal, TransferenciaLocal, QAfterSortBy>
      thenByAutorId() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'autorId', Sort.asc);
    });
  }

  QueryBuilder<TransferenciaLocal, TransferenciaLocal, QAfterSortBy>
      thenByAutorIdDesc() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'autorId', Sort.desc);
    });
  }

  QueryBuilder<TransferenciaLocal, TransferenciaLocal, QAfterSortBy>
      thenByCreatedAt() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'createdAt', Sort.asc);
    });
  }

  QueryBuilder<TransferenciaLocal, TransferenciaLocal, QAfterSortBy>
      thenByCreatedAtDesc() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'createdAt', Sort.desc);
    });
  }

  QueryBuilder<TransferenciaLocal, TransferenciaLocal, QAfterSortBy>
      thenByDestinoId() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'destinoId', Sort.asc);
    });
  }

  QueryBuilder<TransferenciaLocal, TransferenciaLocal, QAfterSortBy>
      thenByDestinoIdDesc() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'destinoId', Sort.desc);
    });
  }

  QueryBuilder<TransferenciaLocal, TransferenciaLocal, QAfterSortBy>
      thenById() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'id', Sort.asc);
    });
  }

  QueryBuilder<TransferenciaLocal, TransferenciaLocal, QAfterSortBy>
      thenByIdDesc() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'id', Sort.desc);
    });
  }

  QueryBuilder<TransferenciaLocal, TransferenciaLocal, QAfterSortBy>
      thenByIsSynced() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'isSynced', Sort.asc);
    });
  }

  QueryBuilder<TransferenciaLocal, TransferenciaLocal, QAfterSortBy>
      thenByIsSyncedDesc() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'isSynced', Sort.desc);
    });
  }

  QueryBuilder<TransferenciaLocal, TransferenciaLocal, QAfterSortBy>
      thenByOrigenId() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'origenId', Sort.asc);
    });
  }

  QueryBuilder<TransferenciaLocal, TransferenciaLocal, QAfterSortBy>
      thenByOrigenIdDesc() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'origenId', Sort.desc);
    });
  }

  QueryBuilder<TransferenciaLocal, TransferenciaLocal, QAfterSortBy>
      thenByTransferenciaIdServer() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'transferenciaIdServer', Sort.asc);
    });
  }

  QueryBuilder<TransferenciaLocal, TransferenciaLocal, QAfterSortBy>
      thenByTransferenciaIdServerDesc() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'transferenciaIdServer', Sort.desc);
    });
  }
}

extension TransferenciaLocalQueryWhereDistinct
    on QueryBuilder<TransferenciaLocal, TransferenciaLocal, QDistinct> {
  QueryBuilder<TransferenciaLocal, TransferenciaLocal, QDistinct>
      distinctByAutorId({bool caseSensitive = true}) {
    return QueryBuilder.apply(this, (query) {
      return query.addDistinctBy(r'autorId', caseSensitive: caseSensitive);
    });
  }

  QueryBuilder<TransferenciaLocal, TransferenciaLocal, QDistinct>
      distinctByCreatedAt() {
    return QueryBuilder.apply(this, (query) {
      return query.addDistinctBy(r'createdAt');
    });
  }

  QueryBuilder<TransferenciaLocal, TransferenciaLocal, QDistinct>
      distinctByDestinoId({bool caseSensitive = true}) {
    return QueryBuilder.apply(this, (query) {
      return query.addDistinctBy(r'destinoId', caseSensitive: caseSensitive);
    });
  }

  QueryBuilder<TransferenciaLocal, TransferenciaLocal, QDistinct>
      distinctByDetallesJson() {
    return QueryBuilder.apply(this, (query) {
      return query.addDistinctBy(r'detallesJson');
    });
  }

  QueryBuilder<TransferenciaLocal, TransferenciaLocal, QDistinct>
      distinctByIsSynced() {
    return QueryBuilder.apply(this, (query) {
      return query.addDistinctBy(r'isSynced');
    });
  }

  QueryBuilder<TransferenciaLocal, TransferenciaLocal, QDistinct>
      distinctByOrigenId({bool caseSensitive = true}) {
    return QueryBuilder.apply(this, (query) {
      return query.addDistinctBy(r'origenId', caseSensitive: caseSensitive);
    });
  }

  QueryBuilder<TransferenciaLocal, TransferenciaLocal, QDistinct>
      distinctByTransferenciaIdServer({bool caseSensitive = true}) {
    return QueryBuilder.apply(this, (query) {
      return query.addDistinctBy(r'transferenciaIdServer',
          caseSensitive: caseSensitive);
    });
  }
}

extension TransferenciaLocalQueryProperty
    on QueryBuilder<TransferenciaLocal, TransferenciaLocal, QQueryProperty> {
  QueryBuilder<TransferenciaLocal, int, QQueryOperations> idProperty() {
    return QueryBuilder.apply(this, (query) {
      return query.addPropertyName(r'id');
    });
  }

  QueryBuilder<TransferenciaLocal, String, QQueryOperations> autorIdProperty() {
    return QueryBuilder.apply(this, (query) {
      return query.addPropertyName(r'autorId');
    });
  }

  QueryBuilder<TransferenciaLocal, DateTime, QQueryOperations>
      createdAtProperty() {
    return QueryBuilder.apply(this, (query) {
      return query.addPropertyName(r'createdAt');
    });
  }

  QueryBuilder<TransferenciaLocal, String, QQueryOperations>
      destinoIdProperty() {
    return QueryBuilder.apply(this, (query) {
      return query.addPropertyName(r'destinoId');
    });
  }

  QueryBuilder<TransferenciaLocal, List<String>, QQueryOperations>
      detallesJsonProperty() {
    return QueryBuilder.apply(this, (query) {
      return query.addPropertyName(r'detallesJson');
    });
  }

  QueryBuilder<TransferenciaLocal, bool, QQueryOperations> isSyncedProperty() {
    return QueryBuilder.apply(this, (query) {
      return query.addPropertyName(r'isSynced');
    });
  }

  QueryBuilder<TransferenciaLocal, String, QQueryOperations>
      origenIdProperty() {
    return QueryBuilder.apply(this, (query) {
      return query.addPropertyName(r'origenId');
    });
  }

  QueryBuilder<TransferenciaLocal, String, QQueryOperations>
      transferenciaIdServerProperty() {
    return QueryBuilder.apply(this, (query) {
      return query.addPropertyName(r'transferenciaIdServer');
    });
  }
}
