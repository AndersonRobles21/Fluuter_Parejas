import 'package:flutter/material.dart';

void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      title: 'Control de Asistencia',
      home: const InicioScreen(),
    );
  }
}

// ====================
// PANTALLA INICIO
// ====================

class InicioScreen extends StatelessWidget {
  const InicioScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text("Control de Asistencia"),
        backgroundColor: Colors.blue,
        foregroundColor: Colors.white,
      ),
      body: Center(
        child: Padding(
          padding: const EdgeInsets.all(20),
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            crossAxisAlignment: CrossAxisAlignment.center,
            children: [
            const Icon(
              Icons.school,
              size: 120,
              color: Colors.blue,
            ),

            const SizedBox(height: 20),

            const Text(
              "Menú Principal",
              style: TextStyle(
                fontSize: 28,
                fontWeight: FontWeight.bold,
              ),
            ),

            const SizedBox(height: 30),

            ElevatedButton.icon(
              icon: const Icon(Icons.list),
              label: const Text("Ver Aprendices"),
              onPressed: () {
                Navigator.push(
                  context,
                  MaterialPageRoute(
                    builder: (_) => const ListaAprendicesScreen(),
                  ),
                );
              },
            ),

            const SizedBox(height: 15),

            ElevatedButton.icon(
              icon: const Icon(Icons.edit),
              label: const Text("Reportar Novedad"),
              onPressed: () {
                Navigator.push(
                  context,
                  MaterialPageRoute(
                    builder: (_) => const FormularioScreen(),
                  ),
                );
              },
            ),

            const SizedBox(height: 15),

            ElevatedButton.icon(
              icon: const Icon(Icons.bar_chart),
              label: const Text("Resumen"),
              onPressed: () {
                Navigator.push(
                  context,
                  MaterialPageRoute(
                    builder: (_) => const ResumenScreen(),
                  ),
                );
              },
            ),
          ],
        ),
      ),
      ),
    );
    
  }
}

// ====================
// LISTA DE APRENDICES
// ====================

class ListaAprendicesScreen extends StatelessWidget {
  const ListaAprendicesScreen({super.key});

  final List<Map<String, dynamic>> aprendices = const [
    {
      "nombre": "Juan Perez",
      "ficha": "2876543",
      "estado": "Asistió"
    },
    {
      "nombre": "Laura Gómez",
      "ficha": "2876543",
      "estado": "Llegó tarde"
    },
    {
      "nombre": "Carlos Torres",
      "ficha": "2876543",
      "estado": "No asistió"
    },
      {
      "nombre": "Andres Leon",
      "ficha": "2876843",
      "estado": "No asistió"
    },
      {
      "nombre": "Ana Diaz",
      "ficha": "2876543",
      "estado": "Asistió"
    },
      {
      "nombre": "Camila Rojas",
      "ficha": "2876543",
      "estado": "Llego tarde"
    },
  ];

  Color obtenerColor(String estado) {
    switch (estado) {
      case "Asistió":
        return Colors.green;
      case "Llegó tarde":
        return Colors.orange;
      default:
        return Colors.red;
    }
  }

  IconData obtenerIcono(String estado) {
    switch (estado) {
      case "Asistió":
        return Icons.check_circle;
      case "Llegó tarde":
        return Icons.access_time;
      default:
        return Icons.cancel;
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text("Lista de Aprendices"),
      ),

      body: ListView.builder(
        itemCount: aprendices.length,

        itemBuilder: (context, index) {

          final aprendiz = aprendices[index];

          return Card(
            margin: const EdgeInsets.all(10),

            child: ListTile(
              leading: Icon(
                obtenerIcono(aprendiz["estado"]),
                color: obtenerColor(aprendiz["estado"]),
              ),

              title: Text(aprendiz["nombre"]),

              subtitle: Text(
                "Ficha: ${aprendiz["ficha"]}",
              ),

              trailing: Text(
                aprendiz["estado"],
                style: TextStyle(
                  color: obtenerColor(aprendiz["estado"]),
                  fontWeight: FontWeight.bold,
                ),
              ),
            ),
          );
        },
      ),
    );
  }
}

// ====================
// FORMULARIO
// ====================

class FormularioScreen extends StatefulWidget {
  const FormularioScreen({super.key});

  @override
  State<FormularioScreen> createState() => _FormularioScreenState();
}

class _FormularioScreenState extends State<FormularioScreen> {

  final formKey = GlobalKey<FormState>();

  final nombreController = TextEditingController();
  final fechaController = TextEditingController();
  final motivoController = TextEditingController();
  final instructorController = TextEditingController();

  String resultado = "";

  void registrar() {

    if (formKey.currentState!.validate()) {

      setState(() {
        resultado =
            "Novedad registrada para ${nombreController.text}";
      });
    }
  }

  @override
  void dispose() {
    nombreController.dispose();
    fechaController.dispose();
    motivoController.dispose();
    instructorController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {

    return Scaffold(
      appBar: AppBar(
        title: const Text("Reportar Novedad"),
      ),

      body: SingleChildScrollView(
        padding: const EdgeInsets.all(20),

        child: Form(
          key: formKey,

          child: Column(
            children: [

              TextFormField(
                controller: nombreController,

                decoration: const InputDecoration(
                  labelText: "Nombre del aprendiz",
                  border: OutlineInputBorder(),
                ),

                validator: (value) {
                  if (value == null || value.isEmpty) {
                    return "Nombre obligatorio";
                  }
                  return null;
                },
              ),

              const SizedBox(height: 15),

              TextFormField(
                controller: fechaController,

                decoration: const InputDecoration(
                  labelText: "Fecha",
                  border: OutlineInputBorder(),
                ),

                validator: (value) {
                  if (value == null || value.isEmpty) {
                    return "Fecha obligatoria";
                  }
                  return null;
                },
              ),

              const SizedBox(height: 15),

              TextFormField(
                controller: motivoController,

                maxLines: 3,

                decoration: const InputDecoration(
                  labelText: "Motivo",
                  border: OutlineInputBorder(),
                ),

                validator: (value) {
                  if (value == null || value.isEmpty) {
                    return "Motivo obligatorio";
                  }

                  if (value.length < 10) {
                    return "Mínimo 10 caracteres";
                  }

                  return null;
                },
              ),

              const SizedBox(height: 15),

              TextFormField(
                controller: instructorController,

                decoration: const InputDecoration(
                  labelText: "Instructor",
                  border: OutlineInputBorder(),
                ),

                validator: (value) {
                  if (value == null || value.isEmpty) {
                    return "Instructor obligatorio";
                  }
                  return null;
                },
              ),

              const SizedBox(height: 20),

              ElevatedButton(
                onPressed: registrar,
                child: const Text("Registrar"),
              ),

              const SizedBox(height: 20),

              Text(
                resultado,
                style: const TextStyle(
                  fontSize: 18,
                  color: Colors.green,
                ),
              )
            ],
          ),
        ),
      ),
    );
  }
}

// ====================
// RESUMEN
// ====================

class ResumenScreen extends StatelessWidget {
  const ResumenScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text("Resumen"),
      ),

      body: Padding(
        padding: const EdgeInsets.all(20),

        child: Column(
          children: const [

            Card(
              child: ListTile(
                leading: Icon(
                  Icons.check_circle,
                  color: Colors.green,
                ),
                title: Text("Asistieron"),
                trailing: Text("20"),
              ),
            ),

            Card(
              child: ListTile(
                leading: Icon(
                  Icons.access_time,
                  color: Colors.orange,
                ),
                title: Text("Llegaron tarde"),
                trailing: Text("5"),
              ),
            ),

            Card(
              child: ListTile(
                leading: Icon(
                  Icons.cancel,
                  color: Colors.red,
                ),
                title: Text("No asistieron"),
                trailing: Text("3"),
              ),
            ),
          ],
        ),
      ),
    );
  }
}