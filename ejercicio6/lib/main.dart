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
      title: 'Seguimiento de Proyectos',
      home: const DashboardScreen(),
    );
  }
}

// =====================================
// DASHBOARD PRINCIPAL
// =====================================

class DashboardScreen extends StatelessWidget {
  const DashboardScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text("Dashboard Proyectos"),
        centerTitle: true,
        backgroundColor: Colors.indigo,
        foregroundColor: Colors.white,
      ),
      body: Center(
        child: Padding(
          padding: const EdgeInsets.all(20),

          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,

            children: [

              const Icon(
                Icons.assignment,
                size: 120,
                color: Colors.indigo,
              ),

              const SizedBox(height: 20),

              const Text(
                "Seguimiento de Proyectos",
                style: TextStyle(
                  fontSize: 28,
                  fontWeight: FontWeight.bold,
                ),
              ),

              const SizedBox(height: 15),

              const Card(
                child: Padding(
                  padding: EdgeInsets.all(15),
                  child: Text(
                    "Proyectos activos: 4",
                    style: TextStyle(fontSize: 18),
                  ),
                ),
              ),

              const SizedBox(height: 30),

              SizedBox(
                width: 260,
                child: ElevatedButton.icon(
                  icon: const Icon(Icons.list),
                  label: const Text("Lista de Proyectos"),
                  onPressed: () {
                    Navigator.push(
                      context,
                      MaterialPageRoute(
                        builder: (_) =>
                            const ListaProyectosScreen(),
                      ),
                    );
                  },
                ),
              ),

              const SizedBox(height: 15),

              SizedBox(
                width: 260,
                child: ElevatedButton.icon(
                  icon: const Icon(Icons.edit_document),
                  label: const Text("Reporte de Avance"),
                  onPressed: () {
                    Navigator.push(
                      context,
                      MaterialPageRoute(
                        builder: (_) =>
                            const ReporteAvanceScreen(),
                      ),
                    );
                  },
                ),
              ),

              const SizedBox(height: 15),

              SizedBox(
                width: 260,
                child: ElevatedButton.icon(
                  icon: const Icon(Icons.tips_and_updates),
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

// =====================================
// LISTA DE PROYECTOS
// =====================================

class ListaProyectosScreen extends StatelessWidget {
  const ListaProyectosScreen({super.key});

  final List<Map<String, dynamic>> proyectos = const [
    {
      "nombre": "LUMI",
      "equipo": "Equipo ADSO 2876543",
      "avance": "70%",
      "estado": "En progreso",
      "entrega": "15/06/2026",
    },
    {
      "nombre": "Biomade",
      "equipo": "Equipo ADSO 2876544",
      "avance": "100%",
      "estado": "Finalizado",
      "entrega": "05/06/2026",
    },
    {
      "nombre": "Dreams",
      "equipo": "Equipo ADSO 2876545",
      "avance": "40%",
      "estado": "En progreso",
      "entrega": "20/06/2026",
    },
    {
      "nombre": "Optiobras",
      "equipo": "Equipo ADSO 2876546",
      "avance": "15%",
      "estado": "Iniciado",
      "entrega": "30/06/2026",
    },
     {
      "nombre": "Sordo Mudos",
      "equipo": "Equipo ADSO 2876546",
      "avance": "15%",
      "estado": "Iniciado",
      "entrega": "30/06/2026",
    },
  ];

  Color obtenerColor(String estado) {
    switch (estado) {
      case "Finalizado":
        return Colors.green;

      case "En progreso":
        return Colors.orange;

      default:
        return Colors.blue;
    }
  }

  @override
  Widget build(BuildContext context) {

    return Scaffold(
      appBar: AppBar(
        title: const Text("Lista de Proyectos"),
        centerTitle: true,
      ),

      body: ListView.builder(
        itemCount: proyectos.length,

        itemBuilder: (context, index) {

          final proyecto = proyectos[index];

          return Card(
            margin: const EdgeInsets.all(10),

            child: ListTile(
              leading: const Icon(
                Icons.folder,
                size: 35,
              ),

              title: Text(
                proyecto["nombre"],
              ),

              subtitle: Text(
                "Equipo: ${proyecto["equipo"]}\n"
                "Avance: ${proyecto["avance"]}\n"
                "Próxima entrega: ${proyecto["entrega"]}",
              ),

              trailing: Text(
                proyecto["estado"],

                style: TextStyle(
                  color: obtenerColor(
                    proyecto["estado"],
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

// =====================================
// FORMULARIO REPORTE
// =====================================

class ReporteAvanceScreen extends StatefulWidget {
  const ReporteAvanceScreen({super.key});

  @override
  State<ReporteAvanceScreen> createState() =>
      _ReporteAvanceScreenState();
}

class _ReporteAvanceScreenState
    extends State<ReporteAvanceScreen> {

  final formKey = GlobalKey<FormState>();

  final nombreController = TextEditingController();
  final avanceController = TextEditingController();
  final dificultadController = TextEditingController();
  final accionController = TextEditingController();

  String resultado = "";

  void registrar() {

    if (formKey.currentState!.validate()) {

      setState(() {
        resultado =
            "Reporte registrado para ${nombreController.text}";
      });
    }
  }

  @override
  void dispose() {
    nombreController.dispose();
    avanceController.dispose();
    dificultadController.dispose();
    accionController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {

    return Scaffold(
      appBar: AppBar(
        title: const Text("Reporte de Avance"),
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
                  labelText: "Nombre del proyecto",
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
                controller: avanceController,

                decoration: const InputDecoration(
                  labelText: "Avance actual",
                  border: OutlineInputBorder(),
                ),

                validator: (value) {

                  if (value == null || value.isEmpty) {
                    return "Debe escribir el avance";
                  }

                  return null;
                },
              ),

              const SizedBox(height: 15),

              TextFormField(
                controller: dificultadController,
                maxLines: 3,

                decoration: const InputDecoration(
                  labelText: "Dificultad encontrada",
                  border: OutlineInputBorder(),
                ),

                validator: (value) {

                  if (value == null || value.isEmpty) {
                    return "Campo obligatorio";
                  }

                  if (value.length < 10) {
                    return "Mínimo 10 caracteres";
                  }

                  return null;
                },
              ),

              const SizedBox(height: 15),

              TextFormField(
                controller: accionController,
                maxLines: 3,

                decoration: const InputDecoration(
                  labelText: "Acción de mejora",
                  border: OutlineInputBorder(),
                ),

                validator: (value) {

                  if (value == null || value.isEmpty) {
                    return "Campo obligatorio";
                  }

                  if (value.length < 10) {
                    return "Mínimo 10 caracteres";
                  }

                  return null;
                },
              ),

              const SizedBox(height: 20),

              ElevatedButton(
                onPressed: registrar,
                child: const Text("Registrar Reporte"),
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

// =====================================
// RECOMENDACIONES
// =====================================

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
              "Buenas prácticas para proyectos",
              style: TextStyle(
                fontSize: 24,
                fontWeight: FontWeight.bold,
              ),
            ),

            SizedBox(height: 20),

            Text("✓ Actualizar avances semanalmente"),

            SizedBox(height: 10),

            Text("✓ Mantener comunicación con el equipo"),

            SizedBox(height: 10),

            Text("✓ Documentar dificultades encontradas"),

            SizedBox(height: 10),

            Text("✓ Proponer acciones de mejora"),

            SizedBox(height: 10),

            Text("✓ Cumplir fechas de entrega"),
          ],
        ),
      ),
    );
  }
}