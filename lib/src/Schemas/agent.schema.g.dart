// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'agent.schema.dart';

// **************************************************************************
// IsarCollectionGenerator
// **************************************************************************

// coverage:ignore-file
// ignore_for_file: duplicate_ignore, non_constant_identifier_names, constant_identifier_names, invalid_use_of_protected_member, unnecessary_cast, prefer_const_constructors, lines_longer_than_80_chars, require_trailing_commas, inference_failure_on_function_invocation, unnecessary_parenthesis, unnecessary_raw_strings, unnecessary_null_checks, join_return_with_assignment, prefer_final_locals, avoid_js_rounded_ints, avoid_positional_boolean_parameters, always_specify_types

extension GetAgentCollection on Isar {
  IsarCollection<Agent> get agents => this.collection();
}

const AgentSchema = CollectionSchema(
  name: r'Agent',
  id: 1260808932571846533,
  properties: {
    r'Last_Name': PropertySchema(
      id: 0,
      name: r'Last_Name',
      type: IsarType.string,
    ),
    r'Name': PropertySchema(
      id: 1,
      name: r'Name',
      type: IsarType.string,
    ),
    r'Tuition': PropertySchema(
      id: 2,
      name: r'Tuition',
      type: IsarType.string,
    )
  },
  estimateSize: _agentEstimateSize,
  serialize: _agentSerialize,
  deserialize: _agentDeserialize,
  deserializeProp: _agentDeserializeProp,
  idName: r'id',
  indexes: {},
  links: {},
  embeddedSchemas: {},
  getId: _agentGetId,
  getLinks: _agentGetLinks,
  attach: _agentAttach,
  version: '3.1.8',
);

int _agentEstimateSize(
  Agent object,
  List<int> offsets,
  Map<Type, List<int>> allOffsets,
) {
  var bytesCount = offsets.last;
  {
    final value = object.Last_Name;
    if (value != null) {
      bytesCount += 3 + value.length * 3;
    }
  }
  {
    final value = object.Name;
    if (value != null) {
      bytesCount += 3 + value.length * 3;
    }
  }
  {
    final value = object.Tuition;
    if (value != null) {
      bytesCount += 3 + value.length * 3;
    }
  }
  return bytesCount;
}

void _agentSerialize(
  Agent object,
  IsarWriter writer,
  List<int> offsets,
  Map<Type, List<int>> allOffsets,
) {
  writer.writeString(offsets[0], object.Last_Name);
  writer.writeString(offsets[1], object.Name);
  writer.writeString(offsets[2], object.Tuition);
}

Agent _agentDeserialize(
  Id id,
  IsarReader reader,
  List<int> offsets,
  Map<Type, List<int>> allOffsets,
) {
  final object = Agent();
  object.Last_Name = reader.readStringOrNull(offsets[0]);
  object.Name = reader.readStringOrNull(offsets[1]);
  object.Tuition = reader.readStringOrNull(offsets[2]);
  object.id = id;
  return object;
}

P _agentDeserializeProp<P>(
  IsarReader reader,
  int propertyId,
  int offset,
  Map<Type, List<int>> allOffsets,
) {
  switch (propertyId) {
    case 0:
      return (reader.readStringOrNull(offset)) as P;
    case 1:
      return (reader.readStringOrNull(offset)) as P;
    case 2:
      return (reader.readStringOrNull(offset)) as P;
    default:
      throw IsarError('Unknown property with id $propertyId');
  }
}

Id _agentGetId(Agent object) {
  return object.id;
}

List<IsarLinkBase<dynamic>> _agentGetLinks(Agent object) {
  return [];
}

void _agentAttach(IsarCollection<dynamic> col, Id id, Agent object) {
  object.id = id;
}

extension AgentQueryWhereSort on QueryBuilder<Agent, Agent, QWhere> {
  QueryBuilder<Agent, Agent, QAfterWhere> anyId() {
    return QueryBuilder.apply(this, (query) {
      return query.addWhereClause(const IdWhereClause.any());
    });
  }
}

extension AgentQueryWhere on QueryBuilder<Agent, Agent, QWhereClause> {
  QueryBuilder<Agent, Agent, QAfterWhereClause> idEqualTo(Id id) {
    return QueryBuilder.apply(this, (query) {
      return query.addWhereClause(IdWhereClause.between(
        lower: id,
        upper: id,
      ));
    });
  }

  QueryBuilder<Agent, Agent, QAfterWhereClause> idNotEqualTo(Id id) {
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

  QueryBuilder<Agent, Agent, QAfterWhereClause> idGreaterThan(Id id,
      {bool include = false}) {
    return QueryBuilder.apply(this, (query) {
      return query.addWhereClause(
        IdWhereClause.greaterThan(lower: id, includeLower: include),
      );
    });
  }

  QueryBuilder<Agent, Agent, QAfterWhereClause> idLessThan(Id id,
      {bool include = false}) {
    return QueryBuilder.apply(this, (query) {
      return query.addWhereClause(
        IdWhereClause.lessThan(upper: id, includeUpper: include),
      );
    });
  }

  QueryBuilder<Agent, Agent, QAfterWhereClause> idBetween(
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

extension AgentQueryFilter on QueryBuilder<Agent, Agent, QFilterCondition> {
  QueryBuilder<Agent, Agent, QAfterFilterCondition> last_NameIsNull() {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(const FilterCondition.isNull(
        property: r'Last_Name',
      ));
    });
  }

  QueryBuilder<Agent, Agent, QAfterFilterCondition> last_NameIsNotNull() {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(const FilterCondition.isNotNull(
        property: r'Last_Name',
      ));
    });
  }

  QueryBuilder<Agent, Agent, QAfterFilterCondition> last_NameEqualTo(
    String? value, {
    bool caseSensitive = true,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.equalTo(
        property: r'Last_Name',
        value: value,
        caseSensitive: caseSensitive,
      ));
    });
  }

  QueryBuilder<Agent, Agent, QAfterFilterCondition> last_NameGreaterThan(
    String? value, {
    bool include = false,
    bool caseSensitive = true,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.greaterThan(
        include: include,
        property: r'Last_Name',
        value: value,
        caseSensitive: caseSensitive,
      ));
    });
  }

  QueryBuilder<Agent, Agent, QAfterFilterCondition> last_NameLessThan(
    String? value, {
    bool include = false,
    bool caseSensitive = true,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.lessThan(
        include: include,
        property: r'Last_Name',
        value: value,
        caseSensitive: caseSensitive,
      ));
    });
  }

  QueryBuilder<Agent, Agent, QAfterFilterCondition> last_NameBetween(
    String? lower,
    String? upper, {
    bool includeLower = true,
    bool includeUpper = true,
    bool caseSensitive = true,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.between(
        property: r'Last_Name',
        lower: lower,
        includeLower: includeLower,
        upper: upper,
        includeUpper: includeUpper,
        caseSensitive: caseSensitive,
      ));
    });
  }

  QueryBuilder<Agent, Agent, QAfterFilterCondition> last_NameStartsWith(
    String value, {
    bool caseSensitive = true,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.startsWith(
        property: r'Last_Name',
        value: value,
        caseSensitive: caseSensitive,
      ));
    });
  }

  QueryBuilder<Agent, Agent, QAfterFilterCondition> last_NameEndsWith(
    String value, {
    bool caseSensitive = true,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.endsWith(
        property: r'Last_Name',
        value: value,
        caseSensitive: caseSensitive,
      ));
    });
  }

  QueryBuilder<Agent, Agent, QAfterFilterCondition> last_NameContains(
      String value,
      {bool caseSensitive = true}) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.contains(
        property: r'Last_Name',
        value: value,
        caseSensitive: caseSensitive,
      ));
    });
  }

  QueryBuilder<Agent, Agent, QAfterFilterCondition> last_NameMatches(
      String pattern,
      {bool caseSensitive = true}) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.matches(
        property: r'Last_Name',
        wildcard: pattern,
        caseSensitive: caseSensitive,
      ));
    });
  }

  QueryBuilder<Agent, Agent, QAfterFilterCondition> last_NameIsEmpty() {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.equalTo(
        property: r'Last_Name',
        value: '',
      ));
    });
  }

  QueryBuilder<Agent, Agent, QAfterFilterCondition> last_NameIsNotEmpty() {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.greaterThan(
        property: r'Last_Name',
        value: '',
      ));
    });
  }

  QueryBuilder<Agent, Agent, QAfterFilterCondition> nameIsNull() {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(const FilterCondition.isNull(
        property: r'Name',
      ));
    });
  }

  QueryBuilder<Agent, Agent, QAfterFilterCondition> nameIsNotNull() {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(const FilterCondition.isNotNull(
        property: r'Name',
      ));
    });
  }

  QueryBuilder<Agent, Agent, QAfterFilterCondition> nameEqualTo(
    String? value, {
    bool caseSensitive = true,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.equalTo(
        property: r'Name',
        value: value,
        caseSensitive: caseSensitive,
      ));
    });
  }

  QueryBuilder<Agent, Agent, QAfterFilterCondition> nameGreaterThan(
    String? value, {
    bool include = false,
    bool caseSensitive = true,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.greaterThan(
        include: include,
        property: r'Name',
        value: value,
        caseSensitive: caseSensitive,
      ));
    });
  }

  QueryBuilder<Agent, Agent, QAfterFilterCondition> nameLessThan(
    String? value, {
    bool include = false,
    bool caseSensitive = true,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.lessThan(
        include: include,
        property: r'Name',
        value: value,
        caseSensitive: caseSensitive,
      ));
    });
  }

  QueryBuilder<Agent, Agent, QAfterFilterCondition> nameBetween(
    String? lower,
    String? upper, {
    bool includeLower = true,
    bool includeUpper = true,
    bool caseSensitive = true,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.between(
        property: r'Name',
        lower: lower,
        includeLower: includeLower,
        upper: upper,
        includeUpper: includeUpper,
        caseSensitive: caseSensitive,
      ));
    });
  }

  QueryBuilder<Agent, Agent, QAfterFilterCondition> nameStartsWith(
    String value, {
    bool caseSensitive = true,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.startsWith(
        property: r'Name',
        value: value,
        caseSensitive: caseSensitive,
      ));
    });
  }

  QueryBuilder<Agent, Agent, QAfterFilterCondition> nameEndsWith(
    String value, {
    bool caseSensitive = true,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.endsWith(
        property: r'Name',
        value: value,
        caseSensitive: caseSensitive,
      ));
    });
  }

  QueryBuilder<Agent, Agent, QAfterFilterCondition> nameContains(String value,
      {bool caseSensitive = true}) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.contains(
        property: r'Name',
        value: value,
        caseSensitive: caseSensitive,
      ));
    });
  }

  QueryBuilder<Agent, Agent, QAfterFilterCondition> nameMatches(String pattern,
      {bool caseSensitive = true}) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.matches(
        property: r'Name',
        wildcard: pattern,
        caseSensitive: caseSensitive,
      ));
    });
  }

  QueryBuilder<Agent, Agent, QAfterFilterCondition> nameIsEmpty() {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.equalTo(
        property: r'Name',
        value: '',
      ));
    });
  }

  QueryBuilder<Agent, Agent, QAfterFilterCondition> nameIsNotEmpty() {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.greaterThan(
        property: r'Name',
        value: '',
      ));
    });
  }

  QueryBuilder<Agent, Agent, QAfterFilterCondition> tuitionIsNull() {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(const FilterCondition.isNull(
        property: r'Tuition',
      ));
    });
  }

  QueryBuilder<Agent, Agent, QAfterFilterCondition> tuitionIsNotNull() {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(const FilterCondition.isNotNull(
        property: r'Tuition',
      ));
    });
  }

  QueryBuilder<Agent, Agent, QAfterFilterCondition> tuitionEqualTo(
    String? value, {
    bool caseSensitive = true,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.equalTo(
        property: r'Tuition',
        value: value,
        caseSensitive: caseSensitive,
      ));
    });
  }

  QueryBuilder<Agent, Agent, QAfterFilterCondition> tuitionGreaterThan(
    String? value, {
    bool include = false,
    bool caseSensitive = true,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.greaterThan(
        include: include,
        property: r'Tuition',
        value: value,
        caseSensitive: caseSensitive,
      ));
    });
  }

  QueryBuilder<Agent, Agent, QAfterFilterCondition> tuitionLessThan(
    String? value, {
    bool include = false,
    bool caseSensitive = true,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.lessThan(
        include: include,
        property: r'Tuition',
        value: value,
        caseSensitive: caseSensitive,
      ));
    });
  }

  QueryBuilder<Agent, Agent, QAfterFilterCondition> tuitionBetween(
    String? lower,
    String? upper, {
    bool includeLower = true,
    bool includeUpper = true,
    bool caseSensitive = true,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.between(
        property: r'Tuition',
        lower: lower,
        includeLower: includeLower,
        upper: upper,
        includeUpper: includeUpper,
        caseSensitive: caseSensitive,
      ));
    });
  }

  QueryBuilder<Agent, Agent, QAfterFilterCondition> tuitionStartsWith(
    String value, {
    bool caseSensitive = true,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.startsWith(
        property: r'Tuition',
        value: value,
        caseSensitive: caseSensitive,
      ));
    });
  }

  QueryBuilder<Agent, Agent, QAfterFilterCondition> tuitionEndsWith(
    String value, {
    bool caseSensitive = true,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.endsWith(
        property: r'Tuition',
        value: value,
        caseSensitive: caseSensitive,
      ));
    });
  }

  QueryBuilder<Agent, Agent, QAfterFilterCondition> tuitionContains(
      String value,
      {bool caseSensitive = true}) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.contains(
        property: r'Tuition',
        value: value,
        caseSensitive: caseSensitive,
      ));
    });
  }

  QueryBuilder<Agent, Agent, QAfterFilterCondition> tuitionMatches(
      String pattern,
      {bool caseSensitive = true}) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.matches(
        property: r'Tuition',
        wildcard: pattern,
        caseSensitive: caseSensitive,
      ));
    });
  }

  QueryBuilder<Agent, Agent, QAfterFilterCondition> tuitionIsEmpty() {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.equalTo(
        property: r'Tuition',
        value: '',
      ));
    });
  }

  QueryBuilder<Agent, Agent, QAfterFilterCondition> tuitionIsNotEmpty() {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.greaterThan(
        property: r'Tuition',
        value: '',
      ));
    });
  }

  QueryBuilder<Agent, Agent, QAfterFilterCondition> idEqualTo(Id value) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.equalTo(
        property: r'id',
        value: value,
      ));
    });
  }

  QueryBuilder<Agent, Agent, QAfterFilterCondition> idGreaterThan(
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

  QueryBuilder<Agent, Agent, QAfterFilterCondition> idLessThan(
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

  QueryBuilder<Agent, Agent, QAfterFilterCondition> idBetween(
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
}

extension AgentQueryObject on QueryBuilder<Agent, Agent, QFilterCondition> {}

extension AgentQueryLinks on QueryBuilder<Agent, Agent, QFilterCondition> {}

extension AgentQuerySortBy on QueryBuilder<Agent, Agent, QSortBy> {
  QueryBuilder<Agent, Agent, QAfterSortBy> sortByLast_Name() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'Last_Name', Sort.asc);
    });
  }

  QueryBuilder<Agent, Agent, QAfterSortBy> sortByLast_NameDesc() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'Last_Name', Sort.desc);
    });
  }

  QueryBuilder<Agent, Agent, QAfterSortBy> sortByName() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'Name', Sort.asc);
    });
  }

  QueryBuilder<Agent, Agent, QAfterSortBy> sortByNameDesc() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'Name', Sort.desc);
    });
  }

  QueryBuilder<Agent, Agent, QAfterSortBy> sortByTuition() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'Tuition', Sort.asc);
    });
  }

  QueryBuilder<Agent, Agent, QAfterSortBy> sortByTuitionDesc() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'Tuition', Sort.desc);
    });
  }
}

extension AgentQuerySortThenBy on QueryBuilder<Agent, Agent, QSortThenBy> {
  QueryBuilder<Agent, Agent, QAfterSortBy> thenByLast_Name() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'Last_Name', Sort.asc);
    });
  }

  QueryBuilder<Agent, Agent, QAfterSortBy> thenByLast_NameDesc() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'Last_Name', Sort.desc);
    });
  }

  QueryBuilder<Agent, Agent, QAfterSortBy> thenByName() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'Name', Sort.asc);
    });
  }

  QueryBuilder<Agent, Agent, QAfterSortBy> thenByNameDesc() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'Name', Sort.desc);
    });
  }

  QueryBuilder<Agent, Agent, QAfterSortBy> thenByTuition() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'Tuition', Sort.asc);
    });
  }

  QueryBuilder<Agent, Agent, QAfterSortBy> thenByTuitionDesc() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'Tuition', Sort.desc);
    });
  }

  QueryBuilder<Agent, Agent, QAfterSortBy> thenById() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'id', Sort.asc);
    });
  }

  QueryBuilder<Agent, Agent, QAfterSortBy> thenByIdDesc() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'id', Sort.desc);
    });
  }
}

extension AgentQueryWhereDistinct on QueryBuilder<Agent, Agent, QDistinct> {
  QueryBuilder<Agent, Agent, QDistinct> distinctByLast_Name(
      {bool caseSensitive = true}) {
    return QueryBuilder.apply(this, (query) {
      return query.addDistinctBy(r'Last_Name', caseSensitive: caseSensitive);
    });
  }

  QueryBuilder<Agent, Agent, QDistinct> distinctByName(
      {bool caseSensitive = true}) {
    return QueryBuilder.apply(this, (query) {
      return query.addDistinctBy(r'Name', caseSensitive: caseSensitive);
    });
  }

  QueryBuilder<Agent, Agent, QDistinct> distinctByTuition(
      {bool caseSensitive = true}) {
    return QueryBuilder.apply(this, (query) {
      return query.addDistinctBy(r'Tuition', caseSensitive: caseSensitive);
    });
  }
}

extension AgentQueryProperty on QueryBuilder<Agent, Agent, QQueryProperty> {
  QueryBuilder<Agent, int, QQueryOperations> idProperty() {
    return QueryBuilder.apply(this, (query) {
      return query.addPropertyName(r'id');
    });
  }

  QueryBuilder<Agent, String?, QQueryOperations> Last_NameProperty() {
    return QueryBuilder.apply(this, (query) {
      return query.addPropertyName(r'Last_Name');
    });
  }

  QueryBuilder<Agent, String?, QQueryOperations> NameProperty() {
    return QueryBuilder.apply(this, (query) {
      return query.addPropertyName(r'Name');
    });
  }

  QueryBuilder<Agent, String?, QQueryOperations> TuitionProperty() {
    return QueryBuilder.apply(this, (query) {
      return query.addPropertyName(r'Tuition');
    });
  }
}
