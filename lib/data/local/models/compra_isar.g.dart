// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'compra_isar.dart';

// **************************************************************************
// IsarCollectionGenerator
// **************************************************************************

// coverage:ignore-file
// ignore_for_file: duplicate_ignore, non_constant_identifier_names, constant_identifier_names, invalid_use_of_protected_member, unnecessary_cast, prefer_const_constructors, lines_longer_than_80_chars, require_trailing_commas, inference_failure_on_function_invocation, unnecessary_parenthesis, unnecessary_raw_strings, unnecessary_null_checks, join_return_with_assignment, prefer_final_locals, avoid_js_rounded_ints, avoid_positional_boolean_parameters, always_specify_types

extension GetCompraLocalCollection on Isar {
  IsarCollection<CompraLocal> get compraLocals => this.collection();
}

const CompraLocalSchema = CollectionSchema(
  name: r'CompraLocal',
  id: 8970643705178475231,
  properties: {
    r'almacenId': PropertySchema(
      id: 0,
      name: r'almacenId',
      type: IsarType.long,
    ),
    r'autorId': PropertySchema(
      id: 1,
      name: r'autorId',
      type: IsarType.string,
    ),
    r'detallesJson': PropertySchema(
      id: 2,
      name: r'detallesJson',
      type: IsarType.stringList,
    ),
    r'fecha': PropertySchema(
      id: 3,
      name: r'fecha',
      type: IsarType.string,
    ),
    r'isSynced': PropertySchema(
      id: 4,
      name: r'isSynced',
      type: IsarType.bool,
    ),
    r'proveedor': PropertySchema(
      id: 5,
      name: r'proveedor',
      type: IsarType.string,
    ),
    r'total': PropertySchema(
      id: 6,
      name: r'total',
      type: IsarType.double,
    )
  },
  estimateSize: _compraLocalEstimateSize,
  serialize: _compraLocalSerialize,
  deserialize: _compraLocalDeserialize,
  deserializeProp: _compraLocalDeserializeProp,
  idName: r'id',
  indexes: {},
  links: {},
  embeddedSchemas: {},
  getId: _compraLocalGetId,
  getLinks: _compraLocalGetLinks,
  attach: _compraLocalAttach,
  version: '3.1.0+1',
);

int _compraLocalEstimateSize(
  CompraLocal object,
  List<int> offsets,
  Map<Type, List<int>> allOffsets,
) {
  var bytesCount = offsets.last;
  bytesCount += 3 + object.autorId.length * 3;
  bytesCount += 3 + object.detallesJson.length * 3;
  {
    for (var i = 0; i < object.detallesJson.length; i++) {
      final value = object.detallesJson[i];
      bytesCount += value.length * 3;
    }
  }
  bytesCount += 3 + object.fecha.length * 3;
  bytesCount += 3 + object.proveedor.length * 3;
  return bytesCount;
}

void _compraLocalSerialize(
  CompraLocal object,
  IsarWriter writer,
  List<int> offsets,
  Map<Type, List<int>> allOffsets,
) {
  writer.writeLong(offsets[0], object.almacenId);
  writer.writeString(offsets[1], object.autorId);
  writer.writeStringList(offsets[2], object.detallesJson);
  writer.writeString(offsets[3], object.fecha);
  writer.writeBool(offsets[4], object.isSynced);
  writer.writeString(offsets[5], object.proveedor);
  writer.writeDouble(offsets[6], object.total);
}

CompraLocal _compraLocalDeserialize(
  Id id,
  IsarReader reader,
  List<int> offsets,
  Map<Type, List<int>> allOffsets,
) {
  final object = CompraLocal();
  object.almacenId = reader.readLong(offsets[0]);
  object.autorId = reader.readString(offsets[1]);
  object.detallesJson = reader.readStringList(offsets[2]) ?? [];
  object.fecha = reader.readString(offsets[3]);
  object.id = id;
  object.isSynced = reader.readBool(offsets[4]);
  object.proveedor = reader.readString(offsets[5]);
  object.total = reader.readDouble(offsets[6]);
  return object;
}

P _compraLocalDeserializeProp<P>(
  IsarReader reader,
  int propertyId,
  int offset,
  Map<Type, List<int>> allOffsets,
) {
  switch (propertyId) {
    case 0:
      return (reader.readLong(offset)) as P;
    case 1:
      return (reader.readString(offset)) as P;
    case 2:
      return (reader.readStringList(offset) ?? []) as P;
    case 3:
      return (reader.readString(offset)) as P;
    case 4:
      return (reader.readBool(offset)) as P;
    case 5:
      return (reader.readString(offset)) as P;
    case 6:
      return (reader.readDouble(offset)) as P;
    default:
      throw IsarError('Unknown property with id $propertyId');
  }
}

Id _compraLocalGetId(CompraLocal object) {
  return object.id;
}

List<IsarLinkBase<dynamic>> _compraLocalGetLinks(CompraLocal object) {
  return [];
}

void _compraLocalAttach(
    IsarCollection<dynamic> col, Id id, CompraLocal object) {
  object.id = id;
}

extension CompraLocalQueryWhereSort
    on QueryBuilder<CompraLocal, CompraLocal, QWhere> {
  QueryBuilder<CompraLocal, CompraLocal, QAfterWhere> anyId() {
    return QueryBuilder.apply(this, (query) {
      return query.addWhereClause(const IdWhereClause.any());
    });
  }
}

extension CompraLocalQueryWhere
    on QueryBuilder<CompraLocal, CompraLocal, QWhereClause> {
  QueryBuilder<CompraLocal, CompraLocal, QAfterWhereClause> idEqualTo(Id id) {
    return QueryBuilder.apply(this, (query) {
      return query.addWhereClause(IdWhereClause.between(
        lower: id,
        upper: id,
      ));
    });
  }

  QueryBuilder<CompraLocal, CompraLocal, QAfterWhereClause> idNotEqualTo(
      Id id) {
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

  QueryBuilder<CompraLocal, CompraLocal, QAfterWhereClause> idGreaterThan(Id id,
      {bool include = false}) {
    return QueryBuilder.apply(this, (query) {
      return query.addWhereClause(
        IdWhereClause.greaterThan(lower: id, includeLower: include),
      );
    });
  }

  QueryBuilder<CompraLocal, CompraLocal, QAfterWhereClause> idLessThan(Id id,
      {bool include = false}) {
    return QueryBuilder.apply(this, (query) {
      return query.addWhereClause(
        IdWhereClause.lessThan(upper: id, includeUpper: include),
      );
    });
  }

  QueryBuilder<CompraLocal, CompraLocal, QAfterWhereClause> idBetween(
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

extension CompraLocalQueryFilter
    on QueryBuilder<CompraLocal, CompraLocal, QFilterCondition> {
  QueryBuilder<CompraLocal, CompraLocal, QAfterFilterCondition>
      almacenIdEqualTo(int value) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.equalTo(
        property: r'almacenId',
        value: value,
      ));
    });
  }

  QueryBuilder<CompraLocal, CompraLocal, QAfterFilterCondition>
      almacenIdGreaterThan(
    int value, {
    bool include = false,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.greaterThan(
        include: include,
        property: r'almacenId',
        value: value,
      ));
    });
  }

  QueryBuilder<CompraLocal, CompraLocal, QAfterFilterCondition>
      almacenIdLessThan(
    int value, {
    bool include = false,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.lessThan(
        include: include,
        property: r'almacenId',
        value: value,
      ));
    });
  }

  QueryBuilder<CompraLocal, CompraLocal, QAfterFilterCondition>
      almacenIdBetween(
    int lower,
    int upper, {
    bool includeLower = true,
    bool includeUpper = true,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.between(
        property: r'almacenId',
        lower: lower,
        includeLower: includeLower,
        upper: upper,
        includeUpper: includeUpper,
      ));
    });
  }

  QueryBuilder<CompraLocal, CompraLocal, QAfterFilterCondition> autorIdEqualTo(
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

  QueryBuilder<CompraLocal, CompraLocal, QAfterFilterCondition>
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

  QueryBuilder<CompraLocal, CompraLocal, QAfterFilterCondition> autorIdLessThan(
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

  QueryBuilder<CompraLocal, CompraLocal, QAfterFilterCondition> autorIdBetween(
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

  QueryBuilder<CompraLocal, CompraLocal, QAfterFilterCondition>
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

  QueryBuilder<CompraLocal, CompraLocal, QAfterFilterCondition> autorIdEndsWith(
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

  QueryBuilder<CompraLocal, CompraLocal, QAfterFilterCondition> autorIdContains(
      String value,
      {bool caseSensitive = true}) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.contains(
        property: r'autorId',
        value: value,
        caseSensitive: caseSensitive,
      ));
    });
  }

  QueryBuilder<CompraLocal, CompraLocal, QAfterFilterCondition> autorIdMatches(
      String pattern,
      {bool caseSensitive = true}) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.matches(
        property: r'autorId',
        wildcard: pattern,
        caseSensitive: caseSensitive,
      ));
    });
  }

  QueryBuilder<CompraLocal, CompraLocal, QAfterFilterCondition>
      autorIdIsEmpty() {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.equalTo(
        property: r'autorId',
        value: '',
      ));
    });
  }

  QueryBuilder<CompraLocal, CompraLocal, QAfterFilterCondition>
      autorIdIsNotEmpty() {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.greaterThan(
        property: r'autorId',
        value: '',
      ));
    });
  }

  QueryBuilder<CompraLocal, CompraLocal, QAfterFilterCondition>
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

  QueryBuilder<CompraLocal, CompraLocal, QAfterFilterCondition>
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

  QueryBuilder<CompraLocal, CompraLocal, QAfterFilterCondition>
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

  QueryBuilder<CompraLocal, CompraLocal, QAfterFilterCondition>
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

  QueryBuilder<CompraLocal, CompraLocal, QAfterFilterCondition>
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

  QueryBuilder<CompraLocal, CompraLocal, QAfterFilterCondition>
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

  QueryBuilder<CompraLocal, CompraLocal, QAfterFilterCondition>
      detallesJsonElementContains(String value, {bool caseSensitive = true}) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.contains(
        property: r'detallesJson',
        value: value,
        caseSensitive: caseSensitive,
      ));
    });
  }

  QueryBuilder<CompraLocal, CompraLocal, QAfterFilterCondition>
      detallesJsonElementMatches(String pattern, {bool caseSensitive = true}) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.matches(
        property: r'detallesJson',
        wildcard: pattern,
        caseSensitive: caseSensitive,
      ));
    });
  }

  QueryBuilder<CompraLocal, CompraLocal, QAfterFilterCondition>
      detallesJsonElementIsEmpty() {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.equalTo(
        property: r'detallesJson',
        value: '',
      ));
    });
  }

  QueryBuilder<CompraLocal, CompraLocal, QAfterFilterCondition>
      detallesJsonElementIsNotEmpty() {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.greaterThan(
        property: r'detallesJson',
        value: '',
      ));
    });
  }

  QueryBuilder<CompraLocal, CompraLocal, QAfterFilterCondition>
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

  QueryBuilder<CompraLocal, CompraLocal, QAfterFilterCondition>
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

  QueryBuilder<CompraLocal, CompraLocal, QAfterFilterCondition>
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

  QueryBuilder<CompraLocal, CompraLocal, QAfterFilterCondition>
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

  QueryBuilder<CompraLocal, CompraLocal, QAfterFilterCondition>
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

  QueryBuilder<CompraLocal, CompraLocal, QAfterFilterCondition>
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

  QueryBuilder<CompraLocal, CompraLocal, QAfterFilterCondition> fechaEqualTo(
    String value, {
    bool caseSensitive = true,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.equalTo(
        property: r'fecha',
        value: value,
        caseSensitive: caseSensitive,
      ));
    });
  }

  QueryBuilder<CompraLocal, CompraLocal, QAfterFilterCondition>
      fechaGreaterThan(
    String value, {
    bool include = false,
    bool caseSensitive = true,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.greaterThan(
        include: include,
        property: r'fecha',
        value: value,
        caseSensitive: caseSensitive,
      ));
    });
  }

  QueryBuilder<CompraLocal, CompraLocal, QAfterFilterCondition> fechaLessThan(
    String value, {
    bool include = false,
    bool caseSensitive = true,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.lessThan(
        include: include,
        property: r'fecha',
        value: value,
        caseSensitive: caseSensitive,
      ));
    });
  }

  QueryBuilder<CompraLocal, CompraLocal, QAfterFilterCondition> fechaBetween(
    String lower,
    String upper, {
    bool includeLower = true,
    bool includeUpper = true,
    bool caseSensitive = true,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.between(
        property: r'fecha',
        lower: lower,
        includeLower: includeLower,
        upper: upper,
        includeUpper: includeUpper,
        caseSensitive: caseSensitive,
      ));
    });
  }

  QueryBuilder<CompraLocal, CompraLocal, QAfterFilterCondition> fechaStartsWith(
    String value, {
    bool caseSensitive = true,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.startsWith(
        property: r'fecha',
        value: value,
        caseSensitive: caseSensitive,
      ));
    });
  }

  QueryBuilder<CompraLocal, CompraLocal, QAfterFilterCondition> fechaEndsWith(
    String value, {
    bool caseSensitive = true,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.endsWith(
        property: r'fecha',
        value: value,
        caseSensitive: caseSensitive,
      ));
    });
  }

  QueryBuilder<CompraLocal, CompraLocal, QAfterFilterCondition> fechaContains(
      String value,
      {bool caseSensitive = true}) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.contains(
        property: r'fecha',
        value: value,
        caseSensitive: caseSensitive,
      ));
    });
  }

  QueryBuilder<CompraLocal, CompraLocal, QAfterFilterCondition> fechaMatches(
      String pattern,
      {bool caseSensitive = true}) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.matches(
        property: r'fecha',
        wildcard: pattern,
        caseSensitive: caseSensitive,
      ));
    });
  }

  QueryBuilder<CompraLocal, CompraLocal, QAfterFilterCondition> fechaIsEmpty() {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.equalTo(
        property: r'fecha',
        value: '',
      ));
    });
  }

  QueryBuilder<CompraLocal, CompraLocal, QAfterFilterCondition>
      fechaIsNotEmpty() {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.greaterThan(
        property: r'fecha',
        value: '',
      ));
    });
  }

  QueryBuilder<CompraLocal, CompraLocal, QAfterFilterCondition> idEqualTo(
      Id value) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.equalTo(
        property: r'id',
        value: value,
      ));
    });
  }

  QueryBuilder<CompraLocal, CompraLocal, QAfterFilterCondition> idGreaterThan(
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

  QueryBuilder<CompraLocal, CompraLocal, QAfterFilterCondition> idLessThan(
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

  QueryBuilder<CompraLocal, CompraLocal, QAfterFilterCondition> idBetween(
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

  QueryBuilder<CompraLocal, CompraLocal, QAfterFilterCondition> isSyncedEqualTo(
      bool value) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.equalTo(
        property: r'isSynced',
        value: value,
      ));
    });
  }

  QueryBuilder<CompraLocal, CompraLocal, QAfterFilterCondition>
      proveedorEqualTo(
    String value, {
    bool caseSensitive = true,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.equalTo(
        property: r'proveedor',
        value: value,
        caseSensitive: caseSensitive,
      ));
    });
  }

  QueryBuilder<CompraLocal, CompraLocal, QAfterFilterCondition>
      proveedorGreaterThan(
    String value, {
    bool include = false,
    bool caseSensitive = true,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.greaterThan(
        include: include,
        property: r'proveedor',
        value: value,
        caseSensitive: caseSensitive,
      ));
    });
  }

  QueryBuilder<CompraLocal, CompraLocal, QAfterFilterCondition>
      proveedorLessThan(
    String value, {
    bool include = false,
    bool caseSensitive = true,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.lessThan(
        include: include,
        property: r'proveedor',
        value: value,
        caseSensitive: caseSensitive,
      ));
    });
  }

  QueryBuilder<CompraLocal, CompraLocal, QAfterFilterCondition>
      proveedorBetween(
    String lower,
    String upper, {
    bool includeLower = true,
    bool includeUpper = true,
    bool caseSensitive = true,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.between(
        property: r'proveedor',
        lower: lower,
        includeLower: includeLower,
        upper: upper,
        includeUpper: includeUpper,
        caseSensitive: caseSensitive,
      ));
    });
  }

  QueryBuilder<CompraLocal, CompraLocal, QAfterFilterCondition>
      proveedorStartsWith(
    String value, {
    bool caseSensitive = true,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.startsWith(
        property: r'proveedor',
        value: value,
        caseSensitive: caseSensitive,
      ));
    });
  }

  QueryBuilder<CompraLocal, CompraLocal, QAfterFilterCondition>
      proveedorEndsWith(
    String value, {
    bool caseSensitive = true,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.endsWith(
        property: r'proveedor',
        value: value,
        caseSensitive: caseSensitive,
      ));
    });
  }

  QueryBuilder<CompraLocal, CompraLocal, QAfterFilterCondition>
      proveedorContains(String value, {bool caseSensitive = true}) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.contains(
        property: r'proveedor',
        value: value,
        caseSensitive: caseSensitive,
      ));
    });
  }

  QueryBuilder<CompraLocal, CompraLocal, QAfterFilterCondition>
      proveedorMatches(String pattern, {bool caseSensitive = true}) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.matches(
        property: r'proveedor',
        wildcard: pattern,
        caseSensitive: caseSensitive,
      ));
    });
  }

  QueryBuilder<CompraLocal, CompraLocal, QAfterFilterCondition>
      proveedorIsEmpty() {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.equalTo(
        property: r'proveedor',
        value: '',
      ));
    });
  }

  QueryBuilder<CompraLocal, CompraLocal, QAfterFilterCondition>
      proveedorIsNotEmpty() {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.greaterThan(
        property: r'proveedor',
        value: '',
      ));
    });
  }

  QueryBuilder<CompraLocal, CompraLocal, QAfterFilterCondition> totalEqualTo(
    double value, {
    double epsilon = Query.epsilon,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.equalTo(
        property: r'total',
        value: value,
        epsilon: epsilon,
      ));
    });
  }

  QueryBuilder<CompraLocal, CompraLocal, QAfterFilterCondition>
      totalGreaterThan(
    double value, {
    bool include = false,
    double epsilon = Query.epsilon,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.greaterThan(
        include: include,
        property: r'total',
        value: value,
        epsilon: epsilon,
      ));
    });
  }

  QueryBuilder<CompraLocal, CompraLocal, QAfterFilterCondition> totalLessThan(
    double value, {
    bool include = false,
    double epsilon = Query.epsilon,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.lessThan(
        include: include,
        property: r'total',
        value: value,
        epsilon: epsilon,
      ));
    });
  }

  QueryBuilder<CompraLocal, CompraLocal, QAfterFilterCondition> totalBetween(
    double lower,
    double upper, {
    bool includeLower = true,
    bool includeUpper = true,
    double epsilon = Query.epsilon,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.between(
        property: r'total',
        lower: lower,
        includeLower: includeLower,
        upper: upper,
        includeUpper: includeUpper,
        epsilon: epsilon,
      ));
    });
  }
}

extension CompraLocalQueryObject
    on QueryBuilder<CompraLocal, CompraLocal, QFilterCondition> {}

extension CompraLocalQueryLinks
    on QueryBuilder<CompraLocal, CompraLocal, QFilterCondition> {}

extension CompraLocalQuerySortBy
    on QueryBuilder<CompraLocal, CompraLocal, QSortBy> {
  QueryBuilder<CompraLocal, CompraLocal, QAfterSortBy> sortByAlmacenId() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'almacenId', Sort.asc);
    });
  }

  QueryBuilder<CompraLocal, CompraLocal, QAfterSortBy> sortByAlmacenIdDesc() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'almacenId', Sort.desc);
    });
  }

  QueryBuilder<CompraLocal, CompraLocal, QAfterSortBy> sortByAutorId() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'autorId', Sort.asc);
    });
  }

  QueryBuilder<CompraLocal, CompraLocal, QAfterSortBy> sortByAutorIdDesc() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'autorId', Sort.desc);
    });
  }

  QueryBuilder<CompraLocal, CompraLocal, QAfterSortBy> sortByFecha() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'fecha', Sort.asc);
    });
  }

  QueryBuilder<CompraLocal, CompraLocal, QAfterSortBy> sortByFechaDesc() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'fecha', Sort.desc);
    });
  }

  QueryBuilder<CompraLocal, CompraLocal, QAfterSortBy> sortByIsSynced() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'isSynced', Sort.asc);
    });
  }

  QueryBuilder<CompraLocal, CompraLocal, QAfterSortBy> sortByIsSyncedDesc() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'isSynced', Sort.desc);
    });
  }

  QueryBuilder<CompraLocal, CompraLocal, QAfterSortBy> sortByProveedor() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'proveedor', Sort.asc);
    });
  }

  QueryBuilder<CompraLocal, CompraLocal, QAfterSortBy> sortByProveedorDesc() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'proveedor', Sort.desc);
    });
  }

  QueryBuilder<CompraLocal, CompraLocal, QAfterSortBy> sortByTotal() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'total', Sort.asc);
    });
  }

  QueryBuilder<CompraLocal, CompraLocal, QAfterSortBy> sortByTotalDesc() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'total', Sort.desc);
    });
  }
}

extension CompraLocalQuerySortThenBy
    on QueryBuilder<CompraLocal, CompraLocal, QSortThenBy> {
  QueryBuilder<CompraLocal, CompraLocal, QAfterSortBy> thenByAlmacenId() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'almacenId', Sort.asc);
    });
  }

  QueryBuilder<CompraLocal, CompraLocal, QAfterSortBy> thenByAlmacenIdDesc() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'almacenId', Sort.desc);
    });
  }

  QueryBuilder<CompraLocal, CompraLocal, QAfterSortBy> thenByAutorId() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'autorId', Sort.asc);
    });
  }

  QueryBuilder<CompraLocal, CompraLocal, QAfterSortBy> thenByAutorIdDesc() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'autorId', Sort.desc);
    });
  }

  QueryBuilder<CompraLocal, CompraLocal, QAfterSortBy> thenByFecha() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'fecha', Sort.asc);
    });
  }

  QueryBuilder<CompraLocal, CompraLocal, QAfterSortBy> thenByFechaDesc() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'fecha', Sort.desc);
    });
  }

  QueryBuilder<CompraLocal, CompraLocal, QAfterSortBy> thenById() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'id', Sort.asc);
    });
  }

  QueryBuilder<CompraLocal, CompraLocal, QAfterSortBy> thenByIdDesc() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'id', Sort.desc);
    });
  }

  QueryBuilder<CompraLocal, CompraLocal, QAfterSortBy> thenByIsSynced() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'isSynced', Sort.asc);
    });
  }

  QueryBuilder<CompraLocal, CompraLocal, QAfterSortBy> thenByIsSyncedDesc() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'isSynced', Sort.desc);
    });
  }

  QueryBuilder<CompraLocal, CompraLocal, QAfterSortBy> thenByProveedor() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'proveedor', Sort.asc);
    });
  }

  QueryBuilder<CompraLocal, CompraLocal, QAfterSortBy> thenByProveedorDesc() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'proveedor', Sort.desc);
    });
  }

  QueryBuilder<CompraLocal, CompraLocal, QAfterSortBy> thenByTotal() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'total', Sort.asc);
    });
  }

  QueryBuilder<CompraLocal, CompraLocal, QAfterSortBy> thenByTotalDesc() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'total', Sort.desc);
    });
  }
}

extension CompraLocalQueryWhereDistinct
    on QueryBuilder<CompraLocal, CompraLocal, QDistinct> {
  QueryBuilder<CompraLocal, CompraLocal, QDistinct> distinctByAlmacenId() {
    return QueryBuilder.apply(this, (query) {
      return query.addDistinctBy(r'almacenId');
    });
  }

  QueryBuilder<CompraLocal, CompraLocal, QDistinct> distinctByAutorId(
      {bool caseSensitive = true}) {
    return QueryBuilder.apply(this, (query) {
      return query.addDistinctBy(r'autorId', caseSensitive: caseSensitive);
    });
  }

  QueryBuilder<CompraLocal, CompraLocal, QDistinct> distinctByDetallesJson() {
    return QueryBuilder.apply(this, (query) {
      return query.addDistinctBy(r'detallesJson');
    });
  }

  QueryBuilder<CompraLocal, CompraLocal, QDistinct> distinctByFecha(
      {bool caseSensitive = true}) {
    return QueryBuilder.apply(this, (query) {
      return query.addDistinctBy(r'fecha', caseSensitive: caseSensitive);
    });
  }

  QueryBuilder<CompraLocal, CompraLocal, QDistinct> distinctByIsSynced() {
    return QueryBuilder.apply(this, (query) {
      return query.addDistinctBy(r'isSynced');
    });
  }

  QueryBuilder<CompraLocal, CompraLocal, QDistinct> distinctByProveedor(
      {bool caseSensitive = true}) {
    return QueryBuilder.apply(this, (query) {
      return query.addDistinctBy(r'proveedor', caseSensitive: caseSensitive);
    });
  }

  QueryBuilder<CompraLocal, CompraLocal, QDistinct> distinctByTotal() {
    return QueryBuilder.apply(this, (query) {
      return query.addDistinctBy(r'total');
    });
  }
}

extension CompraLocalQueryProperty
    on QueryBuilder<CompraLocal, CompraLocal, QQueryProperty> {
  QueryBuilder<CompraLocal, int, QQueryOperations> idProperty() {
    return QueryBuilder.apply(this, (query) {
      return query.addPropertyName(r'id');
    });
  }

  QueryBuilder<CompraLocal, int, QQueryOperations> almacenIdProperty() {
    return QueryBuilder.apply(this, (query) {
      return query.addPropertyName(r'almacenId');
    });
  }

  QueryBuilder<CompraLocal, String, QQueryOperations> autorIdProperty() {
    return QueryBuilder.apply(this, (query) {
      return query.addPropertyName(r'autorId');
    });
  }

  QueryBuilder<CompraLocal, List<String>, QQueryOperations>
      detallesJsonProperty() {
    return QueryBuilder.apply(this, (query) {
      return query.addPropertyName(r'detallesJson');
    });
  }

  QueryBuilder<CompraLocal, String, QQueryOperations> fechaProperty() {
    return QueryBuilder.apply(this, (query) {
      return query.addPropertyName(r'fecha');
    });
  }

  QueryBuilder<CompraLocal, bool, QQueryOperations> isSyncedProperty() {
    return QueryBuilder.apply(this, (query) {
      return query.addPropertyName(r'isSynced');
    });
  }

  QueryBuilder<CompraLocal, String, QQueryOperations> proveedorProperty() {
    return QueryBuilder.apply(this, (query) {
      return query.addPropertyName(r'proveedor');
    });
  }

  QueryBuilder<CompraLocal, double, QQueryOperations> totalProperty() {
    return QueryBuilder.apply(this, (query) {
      return query.addPropertyName(r'total');
    });
  }
}
