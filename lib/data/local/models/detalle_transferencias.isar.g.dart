// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'detalle_transferencias.isar.dart';

// **************************************************************************
// IsarCollectionGenerator
// **************************************************************************

// coverage:ignore-file
// ignore_for_file: duplicate_ignore, non_constant_identifier_names, constant_identifier_names, invalid_use_of_protected_member, unnecessary_cast, prefer_const_constructors, lines_longer_than_80_chars, require_trailing_commas, inference_failure_on_function_invocation, unnecessary_parenthesis, unnecessary_raw_strings, unnecessary_null_checks, join_return_with_assignment, prefer_final_locals, avoid_js_rounded_ints, avoid_positional_boolean_parameters, always_specify_types

extension GetDetalleTransferenciaLocalCollection on Isar {
  IsarCollection<DetalleTransferenciaLocal> get detalleTransferenciaLocals =>
      this.collection();
}

const DetalleTransferenciaLocalSchema = CollectionSchema(
  name: r'DetalleTransferenciaLocal',
  id: 3568421807452008112,
  properties: {
    r'cantidad': PropertySchema(
      id: 0,
      name: r'cantidad',
      type: IsarType.double,
    ),
    r'isSynced': PropertySchema(
      id: 1,
      name: r'isSynced',
      type: IsarType.bool,
    ),
    r'productoId': PropertySchema(
      id: 2,
      name: r'productoId',
      type: IsarType.string,
    ),
    r'transferenciaId': PropertySchema(
      id: 3,
      name: r'transferenciaId',
      type: IsarType.string,
    )
  },
  estimateSize: _detalleTransferenciaLocalEstimateSize,
  serialize: _detalleTransferenciaLocalSerialize,
  deserialize: _detalleTransferenciaLocalDeserialize,
  deserializeProp: _detalleTransferenciaLocalDeserializeProp,
  idName: r'id',
  indexes: {},
  links: {},
  embeddedSchemas: {},
  getId: _detalleTransferenciaLocalGetId,
  getLinks: _detalleTransferenciaLocalGetLinks,
  attach: _detalleTransferenciaLocalAttach,
  version: '3.1.0+1',
);

int _detalleTransferenciaLocalEstimateSize(
  DetalleTransferenciaLocal object,
  List<int> offsets,
  Map<Type, List<int>> allOffsets,
) {
  var bytesCount = offsets.last;
  bytesCount += 3 + object.productoId.length * 3;
  bytesCount += 3 + object.transferenciaId.length * 3;
  return bytesCount;
}

void _detalleTransferenciaLocalSerialize(
  DetalleTransferenciaLocal object,
  IsarWriter writer,
  List<int> offsets,
  Map<Type, List<int>> allOffsets,
) {
  writer.writeDouble(offsets[0], object.cantidad);
  writer.writeBool(offsets[1], object.isSynced);
  writer.writeString(offsets[2], object.productoId);
  writer.writeString(offsets[3], object.transferenciaId);
}

DetalleTransferenciaLocal _detalleTransferenciaLocalDeserialize(
  Id id,
  IsarReader reader,
  List<int> offsets,
  Map<Type, List<int>> allOffsets,
) {
  final object = DetalleTransferenciaLocal();
  object.cantidad = reader.readDouble(offsets[0]);
  object.id = id;
  object.isSynced = reader.readBool(offsets[1]);
  object.productoId = reader.readString(offsets[2]);
  object.transferenciaId = reader.readString(offsets[3]);
  return object;
}

P _detalleTransferenciaLocalDeserializeProp<P>(
  IsarReader reader,
  int propertyId,
  int offset,
  Map<Type, List<int>> allOffsets,
) {
  switch (propertyId) {
    case 0:
      return (reader.readDouble(offset)) as P;
    case 1:
      return (reader.readBool(offset)) as P;
    case 2:
      return (reader.readString(offset)) as P;
    case 3:
      return (reader.readString(offset)) as P;
    default:
      throw IsarError('Unknown property with id $propertyId');
  }
}

Id _detalleTransferenciaLocalGetId(DetalleTransferenciaLocal object) {
  return object.id;
}

List<IsarLinkBase<dynamic>> _detalleTransferenciaLocalGetLinks(
    DetalleTransferenciaLocal object) {
  return [];
}

void _detalleTransferenciaLocalAttach(
    IsarCollection<dynamic> col, Id id, DetalleTransferenciaLocal object) {
  object.id = id;
}

extension DetalleTransferenciaLocalQueryWhereSort on QueryBuilder<
    DetalleTransferenciaLocal, DetalleTransferenciaLocal, QWhere> {
  QueryBuilder<DetalleTransferenciaLocal, DetalleTransferenciaLocal,
      QAfterWhere> anyId() {
    return QueryBuilder.apply(this, (query) {
      return query.addWhereClause(const IdWhereClause.any());
    });
  }
}

extension DetalleTransferenciaLocalQueryWhere on QueryBuilder<
    DetalleTransferenciaLocal, DetalleTransferenciaLocal, QWhereClause> {
  QueryBuilder<DetalleTransferenciaLocal, DetalleTransferenciaLocal,
      QAfterWhereClause> idEqualTo(Id id) {
    return QueryBuilder.apply(this, (query) {
      return query.addWhereClause(IdWhereClause.between(
        lower: id,
        upper: id,
      ));
    });
  }

  QueryBuilder<DetalleTransferenciaLocal, DetalleTransferenciaLocal,
      QAfterWhereClause> idNotEqualTo(Id id) {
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

  QueryBuilder<DetalleTransferenciaLocal, DetalleTransferenciaLocal,
      QAfterWhereClause> idGreaterThan(Id id, {bool include = false}) {
    return QueryBuilder.apply(this, (query) {
      return query.addWhereClause(
        IdWhereClause.greaterThan(lower: id, includeLower: include),
      );
    });
  }

  QueryBuilder<DetalleTransferenciaLocal, DetalleTransferenciaLocal,
      QAfterWhereClause> idLessThan(Id id, {bool include = false}) {
    return QueryBuilder.apply(this, (query) {
      return query.addWhereClause(
        IdWhereClause.lessThan(upper: id, includeUpper: include),
      );
    });
  }

  QueryBuilder<DetalleTransferenciaLocal, DetalleTransferenciaLocal,
      QAfterWhereClause> idBetween(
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

extension DetalleTransferenciaLocalQueryFilter on QueryBuilder<
    DetalleTransferenciaLocal, DetalleTransferenciaLocal, QFilterCondition> {
  QueryBuilder<DetalleTransferenciaLocal, DetalleTransferenciaLocal,
      QAfterFilterCondition> cantidadEqualTo(
    double value, {
    double epsilon = Query.epsilon,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.equalTo(
        property: r'cantidad',
        value: value,
        epsilon: epsilon,
      ));
    });
  }

  QueryBuilder<DetalleTransferenciaLocal, DetalleTransferenciaLocal,
      QAfterFilterCondition> cantidadGreaterThan(
    double value, {
    bool include = false,
    double epsilon = Query.epsilon,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.greaterThan(
        include: include,
        property: r'cantidad',
        value: value,
        epsilon: epsilon,
      ));
    });
  }

  QueryBuilder<DetalleTransferenciaLocal, DetalleTransferenciaLocal,
      QAfterFilterCondition> cantidadLessThan(
    double value, {
    bool include = false,
    double epsilon = Query.epsilon,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.lessThan(
        include: include,
        property: r'cantidad',
        value: value,
        epsilon: epsilon,
      ));
    });
  }

  QueryBuilder<DetalleTransferenciaLocal, DetalleTransferenciaLocal,
      QAfterFilterCondition> cantidadBetween(
    double lower,
    double upper, {
    bool includeLower = true,
    bool includeUpper = true,
    double epsilon = Query.epsilon,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.between(
        property: r'cantidad',
        lower: lower,
        includeLower: includeLower,
        upper: upper,
        includeUpper: includeUpper,
        epsilon: epsilon,
      ));
    });
  }

  QueryBuilder<DetalleTransferenciaLocal, DetalleTransferenciaLocal,
      QAfterFilterCondition> idEqualTo(Id value) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.equalTo(
        property: r'id',
        value: value,
      ));
    });
  }

  QueryBuilder<DetalleTransferenciaLocal, DetalleTransferenciaLocal,
      QAfterFilterCondition> idGreaterThan(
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

  QueryBuilder<DetalleTransferenciaLocal, DetalleTransferenciaLocal,
      QAfterFilterCondition> idLessThan(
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

  QueryBuilder<DetalleTransferenciaLocal, DetalleTransferenciaLocal,
      QAfterFilterCondition> idBetween(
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

  QueryBuilder<DetalleTransferenciaLocal, DetalleTransferenciaLocal,
      QAfterFilterCondition> isSyncedEqualTo(bool value) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.equalTo(
        property: r'isSynced',
        value: value,
      ));
    });
  }

  QueryBuilder<DetalleTransferenciaLocal, DetalleTransferenciaLocal,
      QAfterFilterCondition> productoIdEqualTo(
    String value, {
    bool caseSensitive = true,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.equalTo(
        property: r'productoId',
        value: value,
        caseSensitive: caseSensitive,
      ));
    });
  }

  QueryBuilder<DetalleTransferenciaLocal, DetalleTransferenciaLocal,
      QAfterFilterCondition> productoIdGreaterThan(
    String value, {
    bool include = false,
    bool caseSensitive = true,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.greaterThan(
        include: include,
        property: r'productoId',
        value: value,
        caseSensitive: caseSensitive,
      ));
    });
  }

  QueryBuilder<DetalleTransferenciaLocal, DetalleTransferenciaLocal,
      QAfterFilterCondition> productoIdLessThan(
    String value, {
    bool include = false,
    bool caseSensitive = true,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.lessThan(
        include: include,
        property: r'productoId',
        value: value,
        caseSensitive: caseSensitive,
      ));
    });
  }

  QueryBuilder<DetalleTransferenciaLocal, DetalleTransferenciaLocal,
      QAfterFilterCondition> productoIdBetween(
    String lower,
    String upper, {
    bool includeLower = true,
    bool includeUpper = true,
    bool caseSensitive = true,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.between(
        property: r'productoId',
        lower: lower,
        includeLower: includeLower,
        upper: upper,
        includeUpper: includeUpper,
        caseSensitive: caseSensitive,
      ));
    });
  }

  QueryBuilder<DetalleTransferenciaLocal, DetalleTransferenciaLocal,
      QAfterFilterCondition> productoIdStartsWith(
    String value, {
    bool caseSensitive = true,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.startsWith(
        property: r'productoId',
        value: value,
        caseSensitive: caseSensitive,
      ));
    });
  }

  QueryBuilder<DetalleTransferenciaLocal, DetalleTransferenciaLocal,
      QAfterFilterCondition> productoIdEndsWith(
    String value, {
    bool caseSensitive = true,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.endsWith(
        property: r'productoId',
        value: value,
        caseSensitive: caseSensitive,
      ));
    });
  }

  QueryBuilder<DetalleTransferenciaLocal, DetalleTransferenciaLocal,
          QAfterFilterCondition>
      productoIdContains(String value, {bool caseSensitive = true}) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.contains(
        property: r'productoId',
        value: value,
        caseSensitive: caseSensitive,
      ));
    });
  }

  QueryBuilder<DetalleTransferenciaLocal, DetalleTransferenciaLocal,
          QAfterFilterCondition>
      productoIdMatches(String pattern, {bool caseSensitive = true}) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.matches(
        property: r'productoId',
        wildcard: pattern,
        caseSensitive: caseSensitive,
      ));
    });
  }

  QueryBuilder<DetalleTransferenciaLocal, DetalleTransferenciaLocal,
      QAfterFilterCondition> productoIdIsEmpty() {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.equalTo(
        property: r'productoId',
        value: '',
      ));
    });
  }

  QueryBuilder<DetalleTransferenciaLocal, DetalleTransferenciaLocal,
      QAfterFilterCondition> productoIdIsNotEmpty() {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.greaterThan(
        property: r'productoId',
        value: '',
      ));
    });
  }

  QueryBuilder<DetalleTransferenciaLocal, DetalleTransferenciaLocal,
      QAfterFilterCondition> transferenciaIdEqualTo(
    String value, {
    bool caseSensitive = true,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.equalTo(
        property: r'transferenciaId',
        value: value,
        caseSensitive: caseSensitive,
      ));
    });
  }

  QueryBuilder<DetalleTransferenciaLocal, DetalleTransferenciaLocal,
      QAfterFilterCondition> transferenciaIdGreaterThan(
    String value, {
    bool include = false,
    bool caseSensitive = true,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.greaterThan(
        include: include,
        property: r'transferenciaId',
        value: value,
        caseSensitive: caseSensitive,
      ));
    });
  }

  QueryBuilder<DetalleTransferenciaLocal, DetalleTransferenciaLocal,
      QAfterFilterCondition> transferenciaIdLessThan(
    String value, {
    bool include = false,
    bool caseSensitive = true,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.lessThan(
        include: include,
        property: r'transferenciaId',
        value: value,
        caseSensitive: caseSensitive,
      ));
    });
  }

  QueryBuilder<DetalleTransferenciaLocal, DetalleTransferenciaLocal,
      QAfterFilterCondition> transferenciaIdBetween(
    String lower,
    String upper, {
    bool includeLower = true,
    bool includeUpper = true,
    bool caseSensitive = true,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.between(
        property: r'transferenciaId',
        lower: lower,
        includeLower: includeLower,
        upper: upper,
        includeUpper: includeUpper,
        caseSensitive: caseSensitive,
      ));
    });
  }

  QueryBuilder<DetalleTransferenciaLocal, DetalleTransferenciaLocal,
      QAfterFilterCondition> transferenciaIdStartsWith(
    String value, {
    bool caseSensitive = true,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.startsWith(
        property: r'transferenciaId',
        value: value,
        caseSensitive: caseSensitive,
      ));
    });
  }

  QueryBuilder<DetalleTransferenciaLocal, DetalleTransferenciaLocal,
      QAfterFilterCondition> transferenciaIdEndsWith(
    String value, {
    bool caseSensitive = true,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.endsWith(
        property: r'transferenciaId',
        value: value,
        caseSensitive: caseSensitive,
      ));
    });
  }

  QueryBuilder<DetalleTransferenciaLocal, DetalleTransferenciaLocal,
          QAfterFilterCondition>
      transferenciaIdContains(String value, {bool caseSensitive = true}) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.contains(
        property: r'transferenciaId',
        value: value,
        caseSensitive: caseSensitive,
      ));
    });
  }

  QueryBuilder<DetalleTransferenciaLocal, DetalleTransferenciaLocal,
          QAfterFilterCondition>
      transferenciaIdMatches(String pattern, {bool caseSensitive = true}) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.matches(
        property: r'transferenciaId',
        wildcard: pattern,
        caseSensitive: caseSensitive,
      ));
    });
  }

  QueryBuilder<DetalleTransferenciaLocal, DetalleTransferenciaLocal,
      QAfterFilterCondition> transferenciaIdIsEmpty() {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.equalTo(
        property: r'transferenciaId',
        value: '',
      ));
    });
  }

  QueryBuilder<DetalleTransferenciaLocal, DetalleTransferenciaLocal,
      QAfterFilterCondition> transferenciaIdIsNotEmpty() {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.greaterThan(
        property: r'transferenciaId',
        value: '',
      ));
    });
  }
}

extension DetalleTransferenciaLocalQueryObject on QueryBuilder<
    DetalleTransferenciaLocal, DetalleTransferenciaLocal, QFilterCondition> {}

extension DetalleTransferenciaLocalQueryLinks on QueryBuilder<
    DetalleTransferenciaLocal, DetalleTransferenciaLocal, QFilterCondition> {}

extension DetalleTransferenciaLocalQuerySortBy on QueryBuilder<
    DetalleTransferenciaLocal, DetalleTransferenciaLocal, QSortBy> {
  QueryBuilder<DetalleTransferenciaLocal, DetalleTransferenciaLocal,
      QAfterSortBy> sortByCantidad() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'cantidad', Sort.asc);
    });
  }

  QueryBuilder<DetalleTransferenciaLocal, DetalleTransferenciaLocal,
      QAfterSortBy> sortByCantidadDesc() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'cantidad', Sort.desc);
    });
  }

  QueryBuilder<DetalleTransferenciaLocal, DetalleTransferenciaLocal,
      QAfterSortBy> sortByIsSynced() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'isSynced', Sort.asc);
    });
  }

  QueryBuilder<DetalleTransferenciaLocal, DetalleTransferenciaLocal,
      QAfterSortBy> sortByIsSyncedDesc() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'isSynced', Sort.desc);
    });
  }

  QueryBuilder<DetalleTransferenciaLocal, DetalleTransferenciaLocal,
      QAfterSortBy> sortByProductoId() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'productoId', Sort.asc);
    });
  }

  QueryBuilder<DetalleTransferenciaLocal, DetalleTransferenciaLocal,
      QAfterSortBy> sortByProductoIdDesc() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'productoId', Sort.desc);
    });
  }

  QueryBuilder<DetalleTransferenciaLocal, DetalleTransferenciaLocal,
      QAfterSortBy> sortByTransferenciaId() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'transferenciaId', Sort.asc);
    });
  }

  QueryBuilder<DetalleTransferenciaLocal, DetalleTransferenciaLocal,
      QAfterSortBy> sortByTransferenciaIdDesc() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'transferenciaId', Sort.desc);
    });
  }
}

extension DetalleTransferenciaLocalQuerySortThenBy on QueryBuilder<
    DetalleTransferenciaLocal, DetalleTransferenciaLocal, QSortThenBy> {
  QueryBuilder<DetalleTransferenciaLocal, DetalleTransferenciaLocal,
      QAfterSortBy> thenByCantidad() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'cantidad', Sort.asc);
    });
  }

  QueryBuilder<DetalleTransferenciaLocal, DetalleTransferenciaLocal,
      QAfterSortBy> thenByCantidadDesc() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'cantidad', Sort.desc);
    });
  }

  QueryBuilder<DetalleTransferenciaLocal, DetalleTransferenciaLocal,
      QAfterSortBy> thenById() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'id', Sort.asc);
    });
  }

  QueryBuilder<DetalleTransferenciaLocal, DetalleTransferenciaLocal,
      QAfterSortBy> thenByIdDesc() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'id', Sort.desc);
    });
  }

  QueryBuilder<DetalleTransferenciaLocal, DetalleTransferenciaLocal,
      QAfterSortBy> thenByIsSynced() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'isSynced', Sort.asc);
    });
  }

  QueryBuilder<DetalleTransferenciaLocal, DetalleTransferenciaLocal,
      QAfterSortBy> thenByIsSyncedDesc() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'isSynced', Sort.desc);
    });
  }

  QueryBuilder<DetalleTransferenciaLocal, DetalleTransferenciaLocal,
      QAfterSortBy> thenByProductoId() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'productoId', Sort.asc);
    });
  }

  QueryBuilder<DetalleTransferenciaLocal, DetalleTransferenciaLocal,
      QAfterSortBy> thenByProductoIdDesc() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'productoId', Sort.desc);
    });
  }

  QueryBuilder<DetalleTransferenciaLocal, DetalleTransferenciaLocal,
      QAfterSortBy> thenByTransferenciaId() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'transferenciaId', Sort.asc);
    });
  }

  QueryBuilder<DetalleTransferenciaLocal, DetalleTransferenciaLocal,
      QAfterSortBy> thenByTransferenciaIdDesc() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'transferenciaId', Sort.desc);
    });
  }
}

extension DetalleTransferenciaLocalQueryWhereDistinct on QueryBuilder<
    DetalleTransferenciaLocal, DetalleTransferenciaLocal, QDistinct> {
  QueryBuilder<DetalleTransferenciaLocal, DetalleTransferenciaLocal, QDistinct>
      distinctByCantidad() {
    return QueryBuilder.apply(this, (query) {
      return query.addDistinctBy(r'cantidad');
    });
  }

  QueryBuilder<DetalleTransferenciaLocal, DetalleTransferenciaLocal, QDistinct>
      distinctByIsSynced() {
    return QueryBuilder.apply(this, (query) {
      return query.addDistinctBy(r'isSynced');
    });
  }

  QueryBuilder<DetalleTransferenciaLocal, DetalleTransferenciaLocal, QDistinct>
      distinctByProductoId({bool caseSensitive = true}) {
    return QueryBuilder.apply(this, (query) {
      return query.addDistinctBy(r'productoId', caseSensitive: caseSensitive);
    });
  }

  QueryBuilder<DetalleTransferenciaLocal, DetalleTransferenciaLocal, QDistinct>
      distinctByTransferenciaId({bool caseSensitive = true}) {
    return QueryBuilder.apply(this, (query) {
      return query.addDistinctBy(r'transferenciaId',
          caseSensitive: caseSensitive);
    });
  }
}

extension DetalleTransferenciaLocalQueryProperty on QueryBuilder<
    DetalleTransferenciaLocal, DetalleTransferenciaLocal, QQueryProperty> {
  QueryBuilder<DetalleTransferenciaLocal, int, QQueryOperations> idProperty() {
    return QueryBuilder.apply(this, (query) {
      return query.addPropertyName(r'id');
    });
  }

  QueryBuilder<DetalleTransferenciaLocal, double, QQueryOperations>
      cantidadProperty() {
    return QueryBuilder.apply(this, (query) {
      return query.addPropertyName(r'cantidad');
    });
  }

  QueryBuilder<DetalleTransferenciaLocal, bool, QQueryOperations>
      isSyncedProperty() {
    return QueryBuilder.apply(this, (query) {
      return query.addPropertyName(r'isSynced');
    });
  }

  QueryBuilder<DetalleTransferenciaLocal, String, QQueryOperations>
      productoIdProperty() {
    return QueryBuilder.apply(this, (query) {
      return query.addPropertyName(r'productoId');
    });
  }

  QueryBuilder<DetalleTransferenciaLocal, String, QQueryOperations>
      transferenciaIdProperty() {
    return QueryBuilder.apply(this, (query) {
      return query.addPropertyName(r'transferenciaId');
    });
  }
}
