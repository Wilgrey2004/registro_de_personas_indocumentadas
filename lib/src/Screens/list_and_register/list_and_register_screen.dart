import 'package:flutter/material.dart';
import 'package:repistro_de_personas_indocumentadas/src/Schemas/undocumented.schema.dart';
import 'package:repistro_de_personas_indocumentadas/src/Screens/list_and_register/list_undocuments.dart';
import 'package:repistro_de_personas_indocumentadas/src/Services/db.services.dart';

class ListAndRegisterScreen extends StatefulWidget {
  const ListAndRegisterScreen({super.key});

  @override
  State<ListAndRegisterScreen> createState() => _ListAndRegisterScreenState();
}

class _ListAndRegisterScreenState extends State<ListAndRegisterScreen> {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text("Listado de encuentros")),
      body: Scaffold(
        body: SafeArea(child: SizedBox.expand(child: ListUndocuments())),
        floatingActionButton: FloatingActionButton(
          onPressed: () {
            showUndocumentedDialog(context);
          },
          child: const Icon(Icons.add),
        ),
      ),
    );
  }

  // ignore: non_constant_identifier_names
  Future<void> Create_Undocuments(
    String name,
    String lastName,
    int? ege,
    String nationality,
    String descriptionOfTheMeeting,
    String? imagePath,
  ) async {
    final undocument = Undocumented()
      ..Name = name
      ..Ege = ege
      ..Nationality = nationality
      ..Description_Of_The_Meeting = descriptionOfTheMeeting
      ..ImagePath = imagePath;

    await DatabaseServices.db.writeTxn(() async {
      await DatabaseServices.db.undocumenteds.put(undocument);
    });
  }

  void showUndocumentedDialog(BuildContext context) {
    final nameController = TextEditingController();
    final lastNameController = TextEditingController();
    final ageController = TextEditingController();
    final nationalityController = TextEditingController();
    final descriptionController = TextEditingController();

    showDialog(
      context: context,
      builder: (context) {
        return AlertDialog(
          title: Text("Registrar Persona"),
          content: SingleChildScrollView(
            child: Column(
              children: [
                TextField(
                  controller: nameController,
                  decoration: InputDecoration(labelText: "Nombre"),
                ),
                TextField(
                  controller: lastNameController,
                  decoration: InputDecoration(labelText: "Apellido"),
                ),
                TextField(
                  controller: ageController,
                  decoration: InputDecoration(labelText: "Edad"),
                  keyboardType: TextInputType.number,
                ),
                TextField(
                  controller: nationalityController,
                  decoration: InputDecoration(labelText: "Nacionalidad"),
                ),
                TextField(
                  controller: descriptionController,
                  decoration: InputDecoration(labelText: "Descripción"),
                ),
              ],
            ),
          ),
          actions: [
            TextButton(
              child: Text("Cancelar"),
              onPressed: () => Navigator.pop(context),
            ),
            ElevatedButton(
              child: Text("Guardar"),
              onPressed: () async {
                await Create_Undocuments(
                  nameController.text,
                  lastNameController.text,
                  int.tryParse(ageController.text),
                  nationalityController.text,
                  descriptionController.text,
                  null, // Aquí puedes manejar la imagen si la necesitas
                );
                Navigator.pop(context);
              },
            ),
          ],
        );
      },
    );
  }
}
