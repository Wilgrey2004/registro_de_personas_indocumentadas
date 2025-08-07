import 'package:flutter/material.dart';
import 'package:repistro_de_personas_indocumentadas/src/Schemas/undocumented.schema.dart';
import 'package:repistro_de_personas_indocumentadas/src/Services/db.services.dart';

class AboutScreen extends StatefulWidget {
  const AboutScreen({super.key});

  @override
  State<AboutScreen> createState() => _AboutScreenState();
}

class _AboutScreenState extends State<AboutScreen> {
  final TextEditingController controllerName = TextEditingController();
  final TextEditingController controllerTuition = TextEditingController();
  String? name;
  String? tuition;
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text("Informacion del agente")),
      body: Expanded(
        child: Center(
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              Card(
                elevation: 4,
                child: Padding(
                  padding: const EdgeInsets.all(30.0),
                  child: Column(
                    children: [
                      Text(
                        "Nombre del Agente: $name",

                        textAlign: TextAlign.center,
                        style: TextStyle(fontSize: 20, color: Colors.lightBlue),
                      ),

                      Text(
                        "Matricula del auto del agente: $tuition",

                        textAlign: TextAlign.center,
                        style: TextStyle(fontSize: 20, color: Colors.lightBlue),
                      ),
                    ],
                  ),
                ),
              ),
              Card(
                elevation: 4,

                child: Padding(
                  padding: const EdgeInsets.all(30.0),
                  child: Column(
                    children: [
                      SizedBox(
                        width: 300,
                        height: 90,
                        child: TextField(
                          controller: controllerName,
                          decoration: InputDecoration(
                            labelText: 'Nombre del agente',
                          ),
                        ),
                      ),

                      SizedBox(
                        width: 300,
                        height: 90,
                        child: TextField(
                          controller: controllerTuition,
                          decoration: InputDecoration(
                            labelText: 'Matricula del agente',
                          ),
                        ),
                      ),
                      TextButton(
                        onPressed: () {
                          setState(() {
                            name = controllerName.text;
                            tuition = controllerTuition.text;
                          });
                        },
                        child: Text("Agregar"),
                      ),
                    ],
                  ),
                ),
              ),
            ],
          ),
        ),
      ),
      floatingActionButton: FloatingActionButton(
        onPressed: () async {
          showDialog(
            context: context,
            builder: (BuildContext context) {
              return AlertDialog(
                title: Text('Confirmación'),
                content: Text('¿Estás seguro de eliminar todos los registros?'),
                actions: [
                  TextButton(
                    child: Text('Cancelar'),
                    onPressed: () {
                      Navigator.of(context).pop(); // Cierra el mensaje
                    },
                  ),
                  TextButton(
                    child: Text('Aceptar'),
                    onPressed: () {
                      // Aquí colocas tu lógica, como eliminar datos
                      Navigator.of(context).pop(); // Cierra el mensaje
                    },
                  ),
                ],
              );
            },
          );
          await DatabaseServices.db!.writeTxn(() async {
            await DatabaseServices.db.undocumenteds.clear();
            setState(() {});
          });
        },
        child: Icon(Icons.delete),
      ),
    );
  }
}
