import 'package:flutter/material.dart';

class HomeScreen extends StatelessWidget {
  const HomeScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text("Registro de Personas Indocumentadas")),
      body: Container(
        decoration: BoxDecoration(color: Colors.white60),
        child: Center(
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              Text(
                "Registro de indocumentados",
                style: TextStyle(color: Colors.lightBlue, fontSize: 20),
              ),
              SizedBox(height: 20),
              CircleAvatar(
                radius: 100,
                backgroundImage: NetworkImage(
                  "https://institutoduartiano.gob.do/wp-content/uploads/2022/03/1-Escudo-400x400.jpg",
                ),
              ),
              SizedBox(height: 20),
              Text(
                "Republica Dominicana",
                style: TextStyle(color: Colors.redAccent, fontSize: 20),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
