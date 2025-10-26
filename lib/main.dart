import 'package:flutter/material.dart';

void main() {
  runApp(const MiAppFlutter());
}

class MiAppFlutter extends StatelessWidget {
  const MiAppFlutter({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      title: 'Actividad Flutter',
      theme: ThemeData(primarySwatch: Colors.deepPurple),
      home: const PaginaPrincipal(),
    );
  }
}

class PaginaPrincipal extends StatefulWidget {
  const PaginaPrincipal({super.key});

  @override
  State<PaginaPrincipal> createState() => _PaginaPrincipalState();
}

class _PaginaPrincipalState extends State<PaginaPrincipal> {
  // Controlador para manejar el texto del campo de entrada
  final TextEditingController _controladorTexto = TextEditingController();

  // Aquí guardaremos lo que el usuario escriba
  String _textoIngresado = '';

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.deepPurple.shade50,
      appBar: AppBar(
        backgroundColor: Colors.deepPurple,
        title: const Text(
          'Haz que flutter te salude',
          style: TextStyle(fontWeight: FontWeight.bold, fontSize: 18),
        ),
        centerTitle: true,
      ),
      body: Padding(
        padding: const EdgeInsets.all(20),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.center,
          children: [
            const SizedBox(height: 25),

            // Texto superior que indica qué hacer
            const Text(
              'Por favor, escribe tu nombre:',
              style: TextStyle(
                fontSize: 21,
                fontWeight: FontWeight.bold,
                color: Colors.deepPurple, // tipo del color del texto principal
              ),
            ),

            const SizedBox(height: 25),

            // Campo donde el usuario escribe el nombre
            TextField(
              controller: _controladorTexto,
              decoration: InputDecoration(
                labelText: 'Tu nombre aquí: ',
                labelStyle: const TextStyle(
                  color: Color.fromARGB(255, 43, 32, 62),
                ),
                filled: true,
                fillColor: Colors.white,
                border: OutlineInputBorder(
                  borderRadius: BorderRadius.circular(15),
                  borderSide: const BorderSide(color: Colors.deepPurple),
                ),
                focusedBorder: OutlineInputBorder(
                  borderRadius: BorderRadius.circular(15),
                  borderSide: const BorderSide(
                    color: Colors.purpleAccent,
                    width: 2,
                  ),
                ),
                prefixIcon: const Icon(
                  Icons.person,
                  color: Colors.deepPurpleAccent,
                ),
              ),
            ),

            const SizedBox(height: 20),

            // Botón que muestra el texto escrito
            ElevatedButton(
              onPressed: () {
                setState(() {
                  _textoIngresado = _controladorTexto.text;
                });
              },
              style: ElevatedButton.styleFrom(
                backgroundColor: Colors.deepPurple,
                padding: const EdgeInsets.symmetric(
                  horizontal: 40,
                  vertical: 15,
                ),
                shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(15),
                ),
                elevation: 4,
              ),
              child: const Text(
                'Mostrar saludo', // nombre que lleva el boton
                style: TextStyle(fontSize: 18, color: Colors.white),
              ),
            ),

            const SizedBox(height: 30),

            // Aquí se muestra el mensaje con un diseño personalizado
            if (_textoIngresado.isNotEmpty)
              Container(
                padding: const EdgeInsets.all(20),
                decoration: BoxDecoration(
                  color: Colors.purple.shade100,
                  borderRadius: BorderRadius.circular(20),
                  boxShadow: const [
                    BoxShadow(
                      color: Colors.black26,
                      blurRadius: 6,
                      offset: Offset(2, 3),
                    ),
                  ],
                ),
                child: Column(
                  children: [
                    const SizedBox(height: 10),
                    Text(
                      '¡Hola, $_textoIngresado!',
                      style: const TextStyle(
                        fontSize: 22,
                        fontWeight: FontWeight.bold,
                        color: Colors.deepPurple,
                      ),
                    ),
                    const SizedBox(height: 5),
                    const Text(
                      'Que tengas un grandioso dia 👍🏽',
                      textAlign: TextAlign.center,
                      style: TextStyle(fontSize: 16, color: Colors.black54),
                    ),
                  ],
                ),
              ),
          ],
        ),
      ),
    );
  }
}
