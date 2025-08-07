import 'package:isar/isar.dart';
import 'package:path_provider/path_provider.dart';
import 'package:repistro_de_personas_indocumentadas/src/Schemas/agent.schema.dart';
import 'package:repistro_de_personas_indocumentadas/src/Schemas/undocumented.schema.dart';

class DatabaseServices {
  static late final Isar db;

  static Future<void> setup() async {
    final appDir = await getApplicationDocumentsDirectory();
    db = await Isar.open([
      AgentSchema,
      UndocumentedSchema,
    ], directory: appDir.path);
  }
}
