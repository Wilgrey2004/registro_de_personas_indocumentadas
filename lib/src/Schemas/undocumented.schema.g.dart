// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'undocumented.schema.dart';

// **************************************************************************
// IsarCollectionGenerator
// **************************************************************************

// coverage:ignore-file
// ignore_for_file: duplicate_ignore, non_constant_identifier_names, constant_identifier_names, invalid_use_of_protected_member, unnecessary_cast, prefer_const_constructors, lines_longer_than_80_chars, require_trailing_commas, inference_failure_on_function_invocation, unnecessary_parenthesis, unnecessary_raw_strings, unnecessary_null_checks, join_return_with_assignment, prefer_final_locals, avoid_js_rounded_ints, avoid_positional_boolean_parameters, always_specify_types

extension GetUndocumentedCollection on Isar {
  IsarCollection<Undocumented> get undocumenteds => this.collection();
}

const UndocumentedSchema = CollectionSchema(
  name: r'Undocumented',
  id: -4857151438526515981,
  properties: {
    r'Date_Of_Arrest': PropertySchema(
      id: 0,
      name: r'Date_Of_Arrest',
      type: IsarType.dateTime,
    ),
    r'Description_Of_The_Meeting': PropertySchema(
      id: 1,
      name: r'Description_Of_The_Meeting',
      type: IsarType.string,
    ),
    r'Ege': PropertySchema(
      id: 2,
      name: r'Ege',
      type: IsarType.long,
    ),
    r'ImagePath': PropertySchema(
      id: 3,
      name: r'ImagePath',
      type: IsarType.string,
    ),
    r'Name': PropertySchema(
      id: 4,
      name: r'Name',
      type: IsarType.string,
    ),
    r'Nationality': PropertySchema(
      id: 5,
      name: r'Nationality',
      type: IsarType.string,
    )
  },
  estimateSize: _undocumentedEstimateSize,
  serialize: _undocumentedSerialize,
  deserialize: _undocumentedDeserialize,
  deserializeProp: _undocumentedDeserializeProp,
  idName: r'id',
  indexes: {},
  links: {},
  embeddedSchemas: {},
  getId: _undocumentedGetId,
  getLinks: _undocumentedGetLinks,
  attach: _undocumentedAttach,
  version: '3.1.8',
);

int _undocumentedEstimateSize(
  Undocumented object,
  List<int> offsets,
  Map<Type, List<int>> allOffsets,
) {
  var bytesCount = offsets.last;
  {
    final value = object.Description_Of_The_Meeting;
    if (value != null) {
      bytesCount += 3 + value.length * 3;
    }
  }
  {
    final value = object.ImagePath;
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
    final value = object.Nationality;
    if (value != null) {
      bytesCount += 3 + value.length * 3;
    }
  }
  return bytesCount;
}

void _undocumentedSerialize(
  Undocumented object,
  IsarWriter writer,
  List<int> offsets,
  Map<Type, List<int>> allOffsets,
) {
  writer.writeDateTime(offsets[0], object.Date_Of_Arrest);
  writer.writeString(offsets[1], object.Description_Of_The_Meeting);
  writer.writeLong(offsets[2], object.Ege);
  writer.writeString(offsets[3], object.ImagePath);
  writer.writeString(offsets[4], object.Name);
  writer.writeString(offsets[5], object.Nationality);
}

Undocumented _undocumentedDeserialize(
  Id id,
  IsarReader reader,
  List<int> offsets,
  Map<Type, List<int>> allOffsets,
) {
  final object = Undocumented();
  object.Date_Of_Arrest = reader.readDateTimeOrNull(offsets[0]);
  object.Description_Of_The_Meeting = reader.readStringOrNull(offsets[1]);
  object.Ege = reader.readLongOrNull(offsets[2]);
  object.ImagePath = reader.readStringOrNull(offsets[3]);
  object.Name = reader.readStringOrNull(offsets[4]);
  object.Nationality = reader.readStringOrNull(offsets[5]);
  object.id = id;
  return object;
}

P _undocumentedDeserializeProp<P>(
  IsarReader reader,
  int propertyId,
  int offset,
  Map<Type, List<int>> allOffsets,
) {
  switch (propertyId) {
    case 0:
      return (reader.readDateTimeOrNull(offset)) as P;
    case 1:
      return (reader.readStringOrNull(offset)) as P;
    case 2:
      return (reader.readLongOrNull(offset)) as P;
    case 3:
      return (reader.readStringOrNull(offset)) as P;
    case 4:
      return (reader.readStringOrNull(offset)) as P;
    case 5:
      return (reader.readStringOrNull(offset)) as P;
    default:
      throw IsarError('Unknown property with id $propertyId');
  }
}

Id _undocumentedGetId(Undocumented object) {
  return object.id;
}

List<IsarLinkBase<dynamic>> _undocumentedGetLinks(Undocumented object) {
  return [];
}

void _undocumentedAttach(
    IsarCollection<dynamic> col, Id id, Undocumented object) {
  object.id = id;
}

extension UndocumentedQueryWhereSort
    on QueryBuilder<Undocumented, Undocumented, QWhere> {
  QueryBuilder<Undocumented, Undocumented, QAfterWhere> anyId() {
    return QueryBuilder.apply(this, (query) {
      return query.addWhereClause(const IdWhereClause.any());
    });
  }
}

extension UndocumentedQueryWhere
    on QueryBuilder<Undocumented, Undocumented, QWhereClause> {
  QueryBuilder<Undocumented, Undocumented, QAfterWhereClause> idEqualTo(Id id) {
    return QueryBuilder.apply(this, (query) {
      return query.addWhereClause(IdWhereClause.between(
        lower: id,
        upper: id,
      ));
    });
  }

  QueryBuilder<Undocumented, Undocumented, QAfterWhereClause> idNotEqualTo(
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

  QueryBuilder<Undocumented, Undocumented, QAfterWhereClause> idGreaterThan(
      Id id,
      {bool include = false}) {
    return QueryBuilder.apply(this, (query) {
      return query.addWhereClause(
        IdWhereClause.greaterThan(lower: id, includeLower: include),
      );
    });
  }

  QueryBuilder<Undocumented, Undocumented, QAfterWhereClause> idLessThan(Id id,
      {bool include = false}) {
    return QueryBuilder.apply(this, (query) {
      return query.addWhereClause(
        IdWhereClause.lessThan(upper: id, includeUpper: include),
      );
    });
  }

  QueryBuilder<Undocumented, Undocumented, QAfterWhereClause> idBetween(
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

extension UndocumentedQueryFilter
    on QueryBuilder<Undocumented, Undocumented, QFilterCondition> {
  QueryBuilder<Undocumented, Undocumented, QAfterFilterCondition>
      date_Of_ArrestIsNull() {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(const FilterCondition.isNull(
        property: r'Date_Of_Arrest',
      ));
    });
  }

  QueryBuilder<Undocumented, Undocumented, QAfterFilterCondition>
      date_Of_ArrestIsNotNull() {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(const FilterCondition.isNotNull(
        property: r'Date_Of_Arrest',
      ));
    });
  }

  QueryBuilder<Undocumented, Undocumented, QAfterFilterCondition>
      date_Of_ArrestEqualTo(DateTime? value) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.equalTo(
        property: r'Date_Of_Arrest',
        value: value,
      ));
    });
  }

  QueryBuilder<Undocumented, Undocumented, QAfterFilterCondition>
      date_Of_ArrestGreaterThan(
    DateTime? value, {
    bool include = false,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.greaterThan(
        include: include,
        property: r'Date_Of_Arrest',
        value: value,
      ));
    });
  }

  QueryBuilder<Undocumented, Undocumented, QAfterFilterCondition>
      date_Of_ArrestLessThan(
    DateTime? value, {
    bool include = false,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.lessThan(
        include: include,
        property: r'Date_Of_Arrest',
        value: value,
      ));
    });
  }

  QueryBuilder<Undocumented, Undocumented, QAfterFilterCondition>
      date_Of_ArrestBetween(
    DateTime? lower,
    DateTime? upper, {
    bool includeLower = true,
    bool includeUpper = true,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.between(
        property: r'Date_Of_Arrest',
        lower: lower,
        includeLower: includeLower,
        upper: upper,
        includeUpper: includeUpper,
      ));
    });
  }

  QueryBuilder<Undocumented, Undocumented, QAfterFilterCondition>
      description_Of_The_MeetingIsNull() {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(const FilterCondition.isNull(
        property: r'Description_Of_The_Meeting',
      ));
    });
  }

  QueryBuilder<Undocumented, Undocumented, QAfterFilterCondition>
      description_Of_The_MeetingIsNotNull() {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(const FilterCondition.isNotNull(
        property: r'Description_Of_The_Meeting',
      ));
    });
  }

  QueryBuilder<Undocumented, Undocumented, QAfterFilterCondition>
      description_Of_The_MeetingEqualTo(
    String? value, {
    bool caseSensitive = true,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.equalTo(
        property: r'Description_Of_The_Meeting',
        value: value,
        caseSensitive: caseSensitive,
      ));
    });
  }

  QueryBuilder<Undocumented, Undocumented, QAfterFilterCondition>
      description_Of_The_MeetingGreaterThan(
    String? value, {
    bool include = false,
    bool caseSensitive = true,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.greaterThan(
        include: include,
        property: r'Description_Of_The_Meeting',
        value: value,
        caseSensitive: caseSensitive,
      ));
    });
  }

  QueryBuilder<Undocumented, Undocumented, QAfterFilterCondition>
      description_Of_The_MeetingLessThan(
    String? value, {
    bool include = false,
    bool caseSensitive = true,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.lessThan(
        include: include,
        property: r'Description_Of_The_Meeting',
        value: value,
        caseSensitive: caseSensitive,
      ));
    });
  }

  QueryBuilder<Undocumented, Undocumented, QAfterFilterCondition>
      description_Of_The_MeetingBetween(
    String? lower,
    String? upper, {
    bool includeLower = true,
    bool includeUpper = true,
    bool caseSensitive = true,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.between(
        property: r'Description_Of_The_Meeting',
        lower: lower,
        includeLower: includeLower,
        upper: upper,
        includeUpper: includeUpper,
        caseSensitive: caseSensitive,
      ));
    });
  }

  QueryBuilder<Undocumented, Undocumented, QAfterFilterCondition>
      description_Of_The_MeetingStartsWith(
    String value, {
    bool caseSensitive = true,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.startsWith(
        property: r'Description_Of_The_Meeting',
        value: value,
        caseSensitive: caseSensitive,
      ));
    });
  }

  QueryBuilder<Undocumented, Undocumented, QAfterFilterCondition>
      description_Of_The_MeetingEndsWith(
    String value, {
    bool caseSensitive = true,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.endsWith(
        property: r'Description_Of_The_Meeting',
        value: value,
        caseSensitive: caseSensitive,
      ));
    });
  }

  QueryBuilder<Undocumented, Undocumented, QAfterFilterCondition>
      description_Of_The_MeetingContains(String value,
          {bool caseSensitive = true}) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.contains(
        property: r'Description_Of_The_Meeting',
        value: value,
        caseSensitive: caseSensitive,
      ));
    });
  }

  QueryBuilder<Undocumented, Undocumented, QAfterFilterCondition>
      description_Of_The_MeetingMatches(String pattern,
          {bool caseSensitive = true}) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.matches(
        property: r'Description_Of_The_Meeting',
        wildcard: pattern,
        caseSensitive: caseSensitive,
      ));
    });
  }

  QueryBuilder<Undocumented, Undocumented, QAfterFilterCondition>
      description_Of_The_MeetingIsEmpty() {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.equalTo(
        property: r'Description_Of_The_Meeting',
        value: '',
      ));
    });
  }

  QueryBuilder<Undocumented, Undocumented, QAfterFilterCondition>
      description_Of_The_MeetingIsNotEmpty() {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.greaterThan(
        property: r'Description_Of_The_Meeting',
        value: '',
      ));
    });
  }

  QueryBuilder<Undocumented, Undocumented, QAfterFilterCondition> egeIsNull() {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(const FilterCondition.isNull(
        property: r'Ege',
      ));
    });
  }

  QueryBuilder<Undocumented, Undocumented, QAfterFilterCondition>
      egeIsNotNull() {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(const FilterCondition.isNotNull(
        property: r'Ege',
      ));
    });
  }

  QueryBuilder<Undocumented, Undocumented, QAfterFilterCondition> egeEqualTo(
      int? value) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.equalTo(
        property: r'Ege',
        value: value,
      ));
    });
  }

  QueryBuilder<Undocumented, Undocumented, QAfterFilterCondition>
      egeGreaterThan(
    int? value, {
    bool include = false,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.greaterThan(
        include: include,
        property: r'Ege',
        value: value,
      ));
    });
  }

  QueryBuilder<Undocumented, Undocumented, QAfterFilterCondition> egeLessThan(
    int? value, {
    bool include = false,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.lessThan(
        include: include,
        property: r'Ege',
        value: value,
      ));
    });
  }

  QueryBuilder<Undocumented, Undocumented, QAfterFilterCondition> egeBetween(
    int? lower,
    int? upper, {
    bool includeLower = true,
    bool includeUpper = true,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.between(
        property: r'Ege',
        lower: lower,
        includeLower: includeLower,
        upper: upper,
        includeUpper: includeUpper,
      ));
    });
  }

  QueryBuilder<Undocumented, Undocumented, QAfterFilterCondition>
      imagePathIsNull() {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(const FilterCondition.isNull(
        property: r'ImagePath',
      ));
    });
  }

  QueryBuilder<Undocumented, Undocumented, QAfterFilterCondition>
      imagePathIsNotNull() {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(const FilterCondition.isNotNull(
        property: r'ImagePath',
      ));
    });
  }

  QueryBuilder<Undocumented, Undocumented, QAfterFilterCondition>
      imagePathEqualTo(
    String? value, {
    bool caseSensitive = true,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.equalTo(
        property: r'ImagePath',
        value: value,
        caseSensitive: caseSensitive,
      ));
    });
  }

  QueryBuilder<Undocumented, Undocumented, QAfterFilterCondition>
      imagePathGreaterThan(
    String? value, {
    bool include = false,
    bool caseSensitive = true,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.greaterThan(
        include: include,
        property: r'ImagePath',
        value: value,
        caseSensitive: caseSensitive,
      ));
    });
  }

  QueryBuilder<Undocumented, Undocumented, QAfterFilterCondition>
      imagePathLessThan(
    String? value, {
    bool include = false,
    bool caseSensitive = true,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.lessThan(
        include: include,
        property: r'ImagePath',
        value: value,
        caseSensitive: caseSensitive,
      ));
    });
  }

  QueryBuilder<Undocumented, Undocumented, QAfterFilterCondition>
      imagePathBetween(
    String? lower,
    String? upper, {
    bool includeLower = true,
    bool includeUpper = true,
    bool caseSensitive = true,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.between(
        property: r'ImagePath',
        lower: lower,
        includeLower: includeLower,
        upper: upper,
        includeUpper: includeUpper,
        caseSensitive: caseSensitive,
      ));
    });
  }

  QueryBuilder<Undocumented, Undocumented, QAfterFilterCondition>
      imagePathStartsWith(
    String value, {
    bool caseSensitive = true,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.startsWith(
        property: r'ImagePath',
        value: value,
        caseSensitive: caseSensitive,
      ));
    });
  }

  QueryBuilder<Undocumented, Undocumented, QAfterFilterCondition>
      imagePathEndsWith(
    String value, {
    bool caseSensitive = true,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.endsWith(
        property: r'ImagePath',
        value: value,
        caseSensitive: caseSensitive,
      ));
    });
  }

  QueryBuilder<Undocumented, Undocumented, QAfterFilterCondition>
      imagePathContains(String value, {bool caseSensitive = true}) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.contains(
        property: r'ImagePath',
        value: value,
        caseSensitive: caseSensitive,
      ));
    });
  }

  QueryBuilder<Undocumented, Undocumented, QAfterFilterCondition>
      imagePathMatches(String pattern, {bool caseSensitive = true}) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.matches(
        property: r'ImagePath',
        wildcard: pattern,
        caseSensitive: caseSensitive,
      ));
    });
  }

  QueryBuilder<Undocumented, Undocumented, QAfterFilterCondition>
      imagePathIsEmpty() {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.equalTo(
        property: r'ImagePath',
        value: '',
      ));
    });
  }

  QueryBuilder<Undocumented, Undocumented, QAfterFilterCondition>
      imagePathIsNotEmpty() {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.greaterThan(
        property: r'ImagePath',
        value: '',
      ));
    });
  }

  QueryBuilder<Undocumented, Undocumented, QAfterFilterCondition> nameIsNull() {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(const FilterCondition.isNull(
        property: r'Name',
      ));
    });
  }

  QueryBuilder<Undocumented, Undocumented, QAfterFilterCondition>
      nameIsNotNull() {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(const FilterCondition.isNotNull(
        property: r'Name',
      ));
    });
  }

  QueryBuilder<Undocumented, Undocumented, QAfterFilterCondition> nameEqualTo(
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

  QueryBuilder<Undocumented, Undocumented, QAfterFilterCondition>
      nameGreaterThan(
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

  QueryBuilder<Undocumented, Undocumented, QAfterFilterCondition> nameLessThan(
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

  QueryBuilder<Undocumented, Undocumented, QAfterFilterCondition> nameBetween(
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

  QueryBuilder<Undocumented, Undocumented, QAfterFilterCondition>
      nameStartsWith(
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

  QueryBuilder<Undocumented, Undocumented, QAfterFilterCondition> nameEndsWith(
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

  QueryBuilder<Undocumented, Undocumented, QAfterFilterCondition> nameContains(
      String value,
      {bool caseSensitive = true}) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.contains(
        property: r'Name',
        value: value,
        caseSensitive: caseSensitive,
      ));
    });
  }

  QueryBuilder<Undocumented, Undocumented, QAfterFilterCondition> nameMatches(
      String pattern,
      {bool caseSensitive = true}) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.matches(
        property: r'Name',
        wildcard: pattern,
        caseSensitive: caseSensitive,
      ));
    });
  }

  QueryBuilder<Undocumented, Undocumented, QAfterFilterCondition>
      nameIsEmpty() {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.equalTo(
        property: r'Name',
        value: '',
      ));
    });
  }

  QueryBuilder<Undocumented, Undocumented, QAfterFilterCondition>
      nameIsNotEmpty() {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.greaterThan(
        property: r'Name',
        value: '',
      ));
    });
  }

  QueryBuilder<Undocumented, Undocumented, QAfterFilterCondition>
      nationalityIsNull() {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(const FilterCondition.isNull(
        property: r'Nationality',
      ));
    });
  }

  QueryBuilder<Undocumented, Undocumented, QAfterFilterCondition>
      nationalityIsNotNull() {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(const FilterCondition.isNotNull(
        property: r'Nationality',
      ));
    });
  }

  QueryBuilder<Undocumented, Undocumented, QAfterFilterCondition>
      nationalityEqualTo(
    String? value, {
    bool caseSensitive = true,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.equalTo(
        property: r'Nationality',
        value: value,
        caseSensitive: caseSensitive,
      ));
    });
  }

  QueryBuilder<Undocumented, Undocumented, QAfterFilterCondition>
      nationalityGreaterThan(
    String? value, {
    bool include = false,
    bool caseSensitive = true,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.greaterThan(
        include: include,
        property: r'Nationality',
        value: value,
        caseSensitive: caseSensitive,
      ));
    });
  }

  QueryBuilder<Undocumented, Undocumented, QAfterFilterCondition>
      nationalityLessThan(
    String? value, {
    bool include = false,
    bool caseSensitive = true,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.lessThan(
        include: include,
        property: r'Nationality',
        value: value,
        caseSensitive: caseSensitive,
      ));
    });
  }

  QueryBuilder<Undocumented, Undocumented, QAfterFilterCondition>
      nationalityBetween(
    String? lower,
    String? upper, {
    bool includeLower = true,
    bool includeUpper = true,
    bool caseSensitive = true,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.between(
        property: r'Nationality',
        lower: lower,
        includeLower: includeLower,
        upper: upper,
        includeUpper: includeUpper,
        caseSensitive: caseSensitive,
      ));
    });
  }

  QueryBuilder<Undocumented, Undocumented, QAfterFilterCondition>
      nationalityStartsWith(
    String value, {
    bool caseSensitive = true,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.startsWith(
        property: r'Nationality',
        value: value,
        caseSensitive: caseSensitive,
      ));
    });
  }

  QueryBuilder<Undocumented, Undocumented, QAfterFilterCondition>
      nationalityEndsWith(
    String value, {
    bool caseSensitive = true,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.endsWith(
        property: r'Nationality',
        value: value,
        caseSensitive: caseSensitive,
      ));
    });
  }

  QueryBuilder<Undocumented, Undocumented, QAfterFilterCondition>
      nationalityContains(String value, {bool caseSensitive = true}) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.contains(
        property: r'Nationality',
        value: value,
        caseSensitive: caseSensitive,
      ));
    });
  }

  QueryBuilder<Undocumented, Undocumented, QAfterFilterCondition>
      nationalityMatches(String pattern, {bool caseSensitive = true}) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.matches(
        property: r'Nationality',
        wildcard: pattern,
        caseSensitive: caseSensitive,
      ));
    });
  }

  QueryBuilder<Undocumented, Undocumented, QAfterFilterCondition>
      nationalityIsEmpty() {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.equalTo(
        property: r'Nationality',
        value: '',
      ));
    });
  }

  QueryBuilder<Undocumented, Undocumented, QAfterFilterCondition>
      nationalityIsNotEmpty() {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.greaterThan(
        property: r'Nationality',
        value: '',
      ));
    });
  }

  QueryBuilder<Undocumented, Undocumented, QAfterFilterCondition> idEqualTo(
      Id value) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.equalTo(
        property: r'id',
        value: value,
      ));
    });
  }

  QueryBuilder<Undocumented, Undocumented, QAfterFilterCondition> idGreaterThan(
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

  QueryBuilder<Undocumented, Undocumented, QAfterFilterCondition> idLessThan(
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

  QueryBuilder<Undocumented, Undocumented, QAfterFilterCondition> idBetween(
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

extension UndocumentedQueryObject
    on QueryBuilder<Undocumented, Undocumented, QFilterCondition> {}

extension UndocumentedQueryLinks
    on QueryBuilder<Undocumented, Undocumented, QFilterCondition> {}

extension UndocumentedQuerySortBy
    on QueryBuilder<Undocumented, Undocumented, QSortBy> {
  QueryBuilder<Undocumented, Undocumented, QAfterSortBy>
      sortByDate_Of_Arrest() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'Date_Of_Arrest', Sort.asc);
    });
  }

  QueryBuilder<Undocumented, Undocumented, QAfterSortBy>
      sortByDate_Of_ArrestDesc() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'Date_Of_Arrest', Sort.desc);
    });
  }

  QueryBuilder<Undocumented, Undocumented, QAfterSortBy>
      sortByDescription_Of_The_Meeting() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'Description_Of_The_Meeting', Sort.asc);
    });
  }

  QueryBuilder<Undocumented, Undocumented, QAfterSortBy>
      sortByDescription_Of_The_MeetingDesc() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'Description_Of_The_Meeting', Sort.desc);
    });
  }

  QueryBuilder<Undocumented, Undocumented, QAfterSortBy> sortByEge() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'Ege', Sort.asc);
    });
  }

  QueryBuilder<Undocumented, Undocumented, QAfterSortBy> sortByEgeDesc() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'Ege', Sort.desc);
    });
  }

  QueryBuilder<Undocumented, Undocumented, QAfterSortBy> sortByImagePath() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'ImagePath', Sort.asc);
    });
  }

  QueryBuilder<Undocumented, Undocumented, QAfterSortBy> sortByImagePathDesc() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'ImagePath', Sort.desc);
    });
  }

  QueryBuilder<Undocumented, Undocumented, QAfterSortBy> sortByName() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'Name', Sort.asc);
    });
  }

  QueryBuilder<Undocumented, Undocumented, QAfterSortBy> sortByNameDesc() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'Name', Sort.desc);
    });
  }

  QueryBuilder<Undocumented, Undocumented, QAfterSortBy> sortByNationality() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'Nationality', Sort.asc);
    });
  }

  QueryBuilder<Undocumented, Undocumented, QAfterSortBy>
      sortByNationalityDesc() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'Nationality', Sort.desc);
    });
  }
}

extension UndocumentedQuerySortThenBy
    on QueryBuilder<Undocumented, Undocumented, QSortThenBy> {
  QueryBuilder<Undocumented, Undocumented, QAfterSortBy>
      thenByDate_Of_Arrest() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'Date_Of_Arrest', Sort.asc);
    });
  }

  QueryBuilder<Undocumented, Undocumented, QAfterSortBy>
      thenByDate_Of_ArrestDesc() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'Date_Of_Arrest', Sort.desc);
    });
  }

  QueryBuilder<Undocumented, Undocumented, QAfterSortBy>
      thenByDescription_Of_The_Meeting() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'Description_Of_The_Meeting', Sort.asc);
    });
  }

  QueryBuilder<Undocumented, Undocumented, QAfterSortBy>
      thenByDescription_Of_The_MeetingDesc() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'Description_Of_The_Meeting', Sort.desc);
    });
  }

  QueryBuilder<Undocumented, Undocumented, QAfterSortBy> thenByEge() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'Ege', Sort.asc);
    });
  }

  QueryBuilder<Undocumented, Undocumented, QAfterSortBy> thenByEgeDesc() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'Ege', Sort.desc);
    });
  }

  QueryBuilder<Undocumented, Undocumented, QAfterSortBy> thenByImagePath() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'ImagePath', Sort.asc);
    });
  }

  QueryBuilder<Undocumented, Undocumented, QAfterSortBy> thenByImagePathDesc() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'ImagePath', Sort.desc);
    });
  }

  QueryBuilder<Undocumented, Undocumented, QAfterSortBy> thenByName() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'Name', Sort.asc);
    });
  }

  QueryBuilder<Undocumented, Undocumented, QAfterSortBy> thenByNameDesc() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'Name', Sort.desc);
    });
  }

  QueryBuilder<Undocumented, Undocumented, QAfterSortBy> thenByNationality() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'Nationality', Sort.asc);
    });
  }

  QueryBuilder<Undocumented, Undocumented, QAfterSortBy>
      thenByNationalityDesc() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'Nationality', Sort.desc);
    });
  }

  QueryBuilder<Undocumented, Undocumented, QAfterSortBy> thenById() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'id', Sort.asc);
    });
  }

  QueryBuilder<Undocumented, Undocumented, QAfterSortBy> thenByIdDesc() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'id', Sort.desc);
    });
  }
}

extension UndocumentedQueryWhereDistinct
    on QueryBuilder<Undocumented, Undocumented, QDistinct> {
  QueryBuilder<Undocumented, Undocumented, QDistinct>
      distinctByDate_Of_Arrest() {
    return QueryBuilder.apply(this, (query) {
      return query.addDistinctBy(r'Date_Of_Arrest');
    });
  }

  QueryBuilder<Undocumented, Undocumented, QDistinct>
      distinctByDescription_Of_The_Meeting({bool caseSensitive = true}) {
    return QueryBuilder.apply(this, (query) {
      return query.addDistinctBy(r'Description_Of_The_Meeting',
          caseSensitive: caseSensitive);
    });
  }

  QueryBuilder<Undocumented, Undocumented, QDistinct> distinctByEge() {
    return QueryBuilder.apply(this, (query) {
      return query.addDistinctBy(r'Ege');
    });
  }

  QueryBuilder<Undocumented, Undocumented, QDistinct> distinctByImagePath(
      {bool caseSensitive = true}) {
    return QueryBuilder.apply(this, (query) {
      return query.addDistinctBy(r'ImagePath', caseSensitive: caseSensitive);
    });
  }

  QueryBuilder<Undocumented, Undocumented, QDistinct> distinctByName(
      {bool caseSensitive = true}) {
    return QueryBuilder.apply(this, (query) {
      return query.addDistinctBy(r'Name', caseSensitive: caseSensitive);
    });
  }

  QueryBuilder<Undocumented, Undocumented, QDistinct> distinctByNationality(
      {bool caseSensitive = true}) {
    return QueryBuilder.apply(this, (query) {
      return query.addDistinctBy(r'Nationality', caseSensitive: caseSensitive);
    });
  }
}

extension UndocumentedQueryProperty
    on QueryBuilder<Undocumented, Undocumented, QQueryProperty> {
  QueryBuilder<Undocumented, int, QQueryOperations> idProperty() {
    return QueryBuilder.apply(this, (query) {
      return query.addPropertyName(r'id');
    });
  }

  QueryBuilder<Undocumented, DateTime?, QQueryOperations>
      Date_Of_ArrestProperty() {
    return QueryBuilder.apply(this, (query) {
      return query.addPropertyName(r'Date_Of_Arrest');
    });
  }

  QueryBuilder<Undocumented, String?, QQueryOperations>
      Description_Of_The_MeetingProperty() {
    return QueryBuilder.apply(this, (query) {
      return query.addPropertyName(r'Description_Of_The_Meeting');
    });
  }

  QueryBuilder<Undocumented, int?, QQueryOperations> EgeProperty() {
    return QueryBuilder.apply(this, (query) {
      return query.addPropertyName(r'Ege');
    });
  }

  QueryBuilder<Undocumented, String?, QQueryOperations> ImagePathProperty() {
    return QueryBuilder.apply(this, (query) {
      return query.addPropertyName(r'ImagePath');
    });
  }

  QueryBuilder<Undocumented, String?, QQueryOperations> NameProperty() {
    return QueryBuilder.apply(this, (query) {
      return query.addPropertyName(r'Name');
    });
  }

  QueryBuilder<Undocumented, String?, QQueryOperations> NationalityProperty() {
    return QueryBuilder.apply(this, (query) {
      return query.addPropertyName(r'Nationality');
    });
  }
}
