import 'package:isar/isar.dart';

part 'undocumented.schema.g.dart';

@collection
class Undocumented {
  Id id = Isar.autoIncrement;
  String? Name;
  int? Ege;
  String? Nationality;
  DateTime? Date_Of_Arrest = DateTime.now();
  String? Description_Of_The_Meeting;
  String? ImagePath;
}
