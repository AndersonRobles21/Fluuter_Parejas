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
      title: 'Inventario de Herramientas',
      home: const InicioScreen(),
    );
  }
}

// ==========================
// PANTALLA PRINCIPAL
// ==========================

class InicioScreen extends StatelessWidget {
  const InicioScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text("Inventario de Herramientas"),
        centerTitle: true,
        backgroundColor: Colors.orange,
        foregroundColor: Colors.white,
      ),
      body: Center(
        child: Padding(
          padding: const EdgeInsets.all(20),
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              const Icon(
                Icons.handyman,
                size: 120,
                color: Colors.orange,
              ),

              const SizedBox(height: 20),

              const Text(
                "Resumen General",
                style: TextStyle(
                  fontSize: 28,
                  fontWeight: FontWeight.bold,
                ),
              ),

              const SizedBox(height: 10),

              const Card(
                child: Padding(
                  padding: EdgeInsets.all(15),
                  child: Text(
                    "Herramientas registradas: 5",
                    style: TextStyle(fontSize: 18),
                  ),
                ),
              ),

              const SizedBox(height: 30),

              SizedBox(
                width: 250,
                child: ElevatedButton.icon(
                  icon: const Icon(Icons.list),
                  label: const Text("Ver Herramientas"),
                  onPressed: () {
                    Navigator.push(
                      context,
                      MaterialPageRoute(
                        builder: (_) =>
                            const ListaHerramientasScreen(),
                      ),
                    );
                  },
                ),
              ),

              const SizedBox(height: 15),

              SizedBox(
                width: 250,
                child: ElevatedButton.icon(
                  icon: const Icon(Icons.add),
                  label: const Text("Reportar Herramienta"),
                  onPressed: () {
                    Navigator.push(
                      context,
                      MaterialPageRoute(
                        builder: (_) =>
                            const FormularioHerramientaScreen(),
                      ),
                    );
                  },
                ),
              ),

              const SizedBox(height: 15),

              SizedBox(
                width: 250,
                child: ElevatedButton.icon(
                  icon: const Icon(Icons.info),
                  label: const Text("Recomendaciones"),
                  onPressed: () {
                    Navigator.push(
                      context,
                      MaterialPageRoute(
                        builder: (_) =>
                            const RecomendacionesScreen(),
                      ),
                    );
                  },
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}

// ==========================
// LISTA DE HERRAMIENTAS
// ==========================

class ListaHerramientasScreen extends StatelessWidget {
  const ListaHerramientasScreen({super.key});

  final List<Map<String, dynamic>> herramientas = const [
    {
      "nombre": "Martillo",
      "cantidad": "10",
      "estado": "Bueno",
      "ubicacion": "Estante A",
      "icono": Icons.handyman,
    },
    {
      "nombre": "Taladro",
      "cantidad": "4",
      "estado": "Regular",
      "ubicacion": "Bodega",
      "icono": Icons.construction,
    },
    {
      "nombre": "Destornillador",
      "cantidad": "15",
      "estado": "Bueno",
      "ubicacion": "Caja 1",
      "icono": Icons.build,
    },
    {
      "nombre": "Serrucho",
      "cantidad": "3",
      "estado": "Dañado",
      "ubicacion": "Estante C",
      "icono": Icons.hardware,
    },
    {
      "nombre": "Llave Inglesa",
      "cantidad": "7",
      "estado": "Bueno",
      "ubicacion": "Caja 2",
      "icono": Icons.settings,
    },
  ];

  Color obtenerColor(String estado) {
    switch (estado) {
      case "Bueno":
        return Colors.green;
      case "Regular":
        return Colors.orange;
      default:
        return Colors.red;
    }
  }

  @override
  Widget build(BuildContext context) {

    return Scaffold(
      appBar: AppBar(
        title: const Text("Lista de Herramientas"),
        centerTitle: true,
      ),

      body: ListView.builder(
        itemCount: herramientas.length,

        itemBuilder: (context, index) {

          final herramienta = herramientas[index];

          return Card(
            margin: const EdgeInsets.all(10),

            child: ListTile(
              leading: Icon(
                herramienta["icono"],
                size: 35,
              ),

              title: Text(herramienta["nombre"]),

              subtitle: Text(
                "Cantidad: ${herramienta["cantidad"]}\n"
                "Estado: ${herramienta["estado"]}\n"
                "Ubicación: ${herramienta["ubicacion"]}",
              ),

              trailing: Text(
                herramienta["estado"],
                style: TextStyle(
                  color: obtenerColor(
                    herramienta["estado"],
                  ),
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

// ==========================
// FORMULARIO
// ==========================

class FormularioHerramientaScreen extends StatefulWidget {
  const FormularioHerramientaScreen({super.key});

  @override
  State<FormularioHerramientaScreen> createState() =>
      _FormularioHerramientaScreenState();
}

class _FormularioHerramientaScreenState
    extends State<FormularioHerramientaScreen> {

  final formKey = GlobalKey<FormState>();

  final nombreController = TextEditingController();
  final cantidadController = TextEditingController();
  final observacionController = TextEditingController();

  String estadoSeleccionado = "Bueno";

  String resultado = "";

  void registrar() {

    if (formKey.currentState!.validate()) {

      setState(() {
        resultado =
            "Herramienta ${nombreController.text} reportada correctamente.";
      });
    }
  }

  @override
  void dispose() {
    nombreController.dispose();
    cantidadController.dispose();
    observacionController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {

    return Scaffold(
      appBar: AppBar(
        title: const Text("Reportar Herramienta"),
        centerTitle: true,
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
                  labelText: "Nombre de la herramienta",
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
                controller: cantidadController,

                keyboardType: TextInputType.number,

                decoration: const InputDecoration(
                  labelText: "Cantidad",
                  border: OutlineInputBorder(),
                ),

                validator: (value) {

                  if (value == null || value.isEmpty) {
                    return "La cantidad es obligatoria";
                  }

                  return null;
                },
              ),

              const SizedBox(height: 15),

              DropdownButtonFormField(
                value: estadoSeleccionado,

                decoration: const InputDecoration(
                  labelText: "Estado",
                  border: OutlineInputBorder(),
                ),

                items: const [

                  DropdownMenuItem(
                    value: "Bueno",
                    child: Text("Bueno"),
                  ),

                  DropdownMenuItem(
                    value: "Regular",
                    child: Text("Regular"),
                  ),

                  DropdownMenuItem(
                    value: "Dañado",
                    child: Text("Dañado"),
                  ),
                ],

                onChanged: (value) {

                  setState(() {
                    estadoSeleccionado = value!;
                  });
                },
              ),

              const SizedBox(height: 15),

              TextFormField(
                controller: observacionController,

                maxLines: 3,

                decoration: const InputDecoration(
                  labelText: "Observación",
                  border: OutlineInputBorder(),
                ),

                validator: (value) {

                  if (value == null || value.isEmpty) {
                    return "Observación obligatoria";
                  }

                  if (value.length < 10) {
                    return "Debe tener mínimo 10 caracteres";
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
                  color: Colors.green,
                  fontSize: 18,
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}

// ==========================
// RECOMENDACIONES
// ==========================

class RecomendacionesScreen extends StatelessWidget {
  const RecomendacionesScreen({super.key});

  @override
  Widget build(BuildContext context) {

    return Scaffold(
      appBar: AppBar(
        title: const Text("Recomendaciones"),
        centerTitle: true,
      ),

      body: const Padding(
        padding: EdgeInsets.all(20),

        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [

            Text(
              "Recomendaciones de Cuidado",
              style: TextStyle(
                fontSize: 24,
                fontWeight: FontWeight.bold,
              ),
            ),

            SizedBox(height: 20),

            Text("✓ Limpiar las herramientas después de usarlas"),

            SizedBox(height: 10),

            Text("✓ Guardarlas en su ubicación asignada"),

            SizedBox(height: 10),

            Text("✓ Reportar daños inmediatamente"),

            SizedBox(height: 10),

            Text("✓ Utilizar elementos de protección personal"),

            SizedBox(height: 10),

            Text("✓ Realizar mantenimiento periódico"),
          ],
        ),
      ),
    );
  }
}