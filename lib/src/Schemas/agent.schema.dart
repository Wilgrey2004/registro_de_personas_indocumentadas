import 'package:isar/isar.dart';

part 'agent.schema.g.dart';

@collection
class Agent {
  Id id = Isar.autoIncrement;
  String? Name;
  String? Last_Name;
  String? Tuition;
}
