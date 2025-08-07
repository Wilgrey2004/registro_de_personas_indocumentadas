import 'dart:async';
import 'package:flutter/material.dart';
import 'package:isar/isar.dart';
import 'package:repistro_de_personas_indocumentadas/src/Schemas/undocumented.schema.dart';
import 'package:repistro_de_personas_indocumentadas/src/Services/db.services.dart';

class ListUndocuments extends StatefulWidget {
  const ListUndocuments({super.key});

  @override
  State<ListUndocuments> createState() => _ListUndocumentsState();
}

late Stream<List<Undocumented>> undocumentsStrim;

class _ListUndocumentsState extends State<ListUndocuments> {
  @override
  void initState() {
    super.initState();
    undocumentsStrim = DatabaseServices.db.undocumenteds.where().watch(
      fireImmediately: true,
    );
  }

  @override
  void dispose() {
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return StreamBuilder(
      stream: undocumentsStrim,
      builder: (context, snapshot) {
        if (!snapshot.hasData) {
          return Center(child: CircularProgressIndicator());
        }
        final undocumenteds_ = snapshot.data!;
        return ListView.builder(
          itemCount: undocumenteds_.length,
          itemBuilder: (context, index) {
            final undo = undocumenteds_[index];
            return Card(
              elevation: 4,
              margin: const EdgeInsets.symmetric(horizontal: 12, vertical: 8),
              child: ListTile(
                title: Text("${undo.Name}"),
                subtitle: Text(
                  "Edad: ${undo.Ege}\nfecha ${undo.Date_Of_Arrest}",
                ),
                onTap: () => {
                  showDialog(
                    context: context,
                    builder: (_) => AlertDialog(
                      title: Text("Detalles"),
                      content: Column(
                        mainAxisAlignment: MainAxisAlignment.center,
                        children: [
                          Text(
                            "👤Nombre completo: ${undo.Name}",
                            textAlign: TextAlign.start,
                            style: TextStyle(
                              fontSize: 20,
                              color: Colors.lightBlue,
                            ),
                          ),
                          Text(
                            "🎂Edad: ${undo.Ege ?? 'No especificada'}",
                            textAlign: TextAlign.start,
                            style: TextStyle(
                              fontSize: 20,
                              color: Colors.lightBlue,
                            ),
                          ),
                          Text(
                            "🌍Nacionalidad: ${undo.Nationality}",
                            textAlign: TextAlign.start,
                            style: TextStyle(
                              fontSize: 20,
                              color: Colors.lightBlue,
                            ),
                          ),
                          Text(
                            "📝Descripción: ${undo.Description_Of_The_Meeting}",
                            textAlign: TextAlign.start,
                            style: TextStyle(
                              fontSize: 20,
                              color: Colors.lightBlue,
                            ),
                          ),
                          Row(
                            mainAxisAlignment: MainAxisAlignment.end,
                            children: [
                              // TextButton(
                              //   onPressed: () {
                              //     Navigator.pop(context); // cerrar diálogo
                              //     // Aquí puedes implementar la lógica de edición
                              //   },
                              //   child: const Text("Editar"),
                              // ),
                              TextButton(
                                onPressed: () async {
                                  await DatabaseServices.db.writeTxn(() async {
                                    await DatabaseServices.db.undocumenteds
                                        .delete(undo.id);
                                  });
                                },
                                child: const Text("Eliminar"),
                              ),
                            ],
                          ),
                        ],
                      ),
                    ),
                  ),
                },
              ),
            );
          },
        );
      },
    );
  }
}
