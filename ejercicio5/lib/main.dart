import 'package:flutter/material.dart';

void main() => runApp(const MyApp());

class Habito {
  final String nombre;
  final String beneficio;
  final String frecuencia;
  final IconData icono;

  Habito({
    required this.nombre,
    required this.beneficio,
    required this.frecuencia,
    required this.icono,
  });
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) => MaterialApp(
        debugShowCheckedModeBanner: false,
        title: 'Hábitos Saludables',
        home: const InicioScreen(),
      );
}

class InicioScreen extends StatelessWidget {
  const InicioScreen({super.key});

  @override
  Widget build(BuildContext context) => Scaffold(
        appBar: AppBar(
          title: const Text('Hábitos Saludables'),
          backgroundColor: Colors.green,
          foregroundColor: Colors.white,
        ),
        body: Center(
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              Icon(
                Icons.favorite,
                size: 90,
                color: Colors.green.shade700,
              ),
              const SizedBox(height: 30),

              _menuButton(
                context,
                Icons.list,
                'Ver Hábitos',
                'Consultar hábitos saludables',
                () => Navigator.push(
                  context,
                  MaterialPageRoute(
                    builder: (_) => const ListaHabitosScreen(),
                  ),
                ),
              ),

              _menuButton(
                context,
                Icons.edit_note,
                'Compromiso Personal',
                'Registrar una meta',
                () => Navigator.push(
                  context,
                  MaterialPageRoute(
                    builder: (_) => const FormularioScreen(),
                  ),
                ),
              ),

              _menuButton(
                context,
                Icons.lightbulb,
                'Consejos',
                'Recomendaciones saludables',
                () => Navigator.push(
                  context,
                  MaterialPageRoute(
                    builder: (_) => const ConsejosScreen(),
                  ),
                ),
              ),
            ],
          ),
        ),
      );

  Widget _menuButton(
    BuildContext context,
    IconData icon,
    String titulo,
    String subtitulo,
    VoidCallback onTap,
  ) =>
      Padding(
        padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
        child: Card(
          child: ListTile(
            leading: Icon(icon, color: Colors.green),
            title: Text(titulo),
            subtitle: Text(subtitulo),
            trailing: const Icon(Icons.arrow_forward_ios, size: 16),
            onTap: onTap,
          ),
        ),
      );
}

class ListaHabitosScreen extends StatelessWidget {
  const ListaHabitosScreen({super.key});

  static final habitos = [
    Habito(
      nombre: 'Tomar agua',
      beneficio: 'Mejora la hidratación',
      frecuencia: '8 vasos al día',
      icono: Icons.water_drop,
    ),
    Habito(
      nombre: 'Caminar',
      beneficio: 'Mejora la salud cardiovascular',
      frecuencia: '30 minutos diarios',
      icono: Icons.directions_walk,
    ),
    Habito(
      nombre: 'Dormir bien',
      beneficio: 'Favorece el descanso',
      frecuencia: '8 horas diarias',
      icono: Icons.bed,
    ),
  ];

  @override
  Widget build(BuildContext context) => Scaffold(
        appBar: AppBar(
          title: const Text('Lista de Hábitos'),
          backgroundColor: Colors.teal,
          foregroundColor: Colors.white,
        ),
        body: ListView.builder(
          padding: const EdgeInsets.all(8),
          itemCount: habitos.length,
          itemBuilder: (_, i) {
            final h = habitos[i];

            return Card(
              child: ListTile(
                leading: Icon(
                  h.icono,
                  color: Colors.teal,
                  size: 35,
                ),
                title: Text(
                  h.nombre,
                  style: const TextStyle(
                    fontWeight: FontWeight.bold,
                  ),
                ),
                subtitle: Text(
                  '${h.beneficio}\nFrecuencia: ${h.frecuencia}',
                ),
              ),
            );
          },
        ),
      );
}

class FormularioScreen extends StatefulWidget {
  const FormularioScreen({super.key});

  @override
  State<FormularioScreen> createState() => _FormularioScreenState();
}

class _FormularioScreenState extends State<FormularioScreen> {
  final _formKey = GlobalKey<FormState>();

  final _nombre = TextEditingController();
  final _habito = TextEditingController();
  final _meta = TextEditingController();
  final _motivo = TextEditingController();

  @override
  void dispose() {
    _nombre.dispose();
    _habito.dispose();
    _meta.dispose();
    _motivo.dispose();
    super.dispose();
  }

  void _guardar() {
    if (_formKey.currentState!.validate()) {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(
          content: Text('✓ Compromiso registrado'),
          backgroundColor: Colors.green,
        ),
      );

      _nombre.clear();
      _habito.clear();
      _meta.clear();
      _motivo.clear();
    }
  }

  @override
  Widget build(BuildContext context) => Scaffold(
        appBar: AppBar(
          title: const Text('Compromiso Personal'),
          backgroundColor: Colors.orange,
          foregroundColor: Colors.white,
        ),
        body: SingleChildScrollView(
          padding: const EdgeInsets.all(16),
          child: Form(
            key: _formKey,
            child: Column(
              children: [
                Icon(
                  Icons.assignment_turned_in,
                  size: 80,
                  color: Colors.orange.shade700,
                ),

                const SizedBox(height: 20),

                TextFormField(
                  controller: _nombre,
                  decoration: const InputDecoration(
                    labelText: 'Nombre',
                    prefixIcon: Icon(Icons.person),
                    border: OutlineInputBorder(),
                  ),
                  validator: (value) =>
                      value!.isEmpty ? 'Campo obligatorio' : null,
                ),

                const SizedBox(height: 15),

                TextFormField(
                  controller: _habito,
                  decoration: const InputDecoration(
                    labelText: 'Hábito a mejorar',
                    prefixIcon: Icon(Icons.favorite),
                    border: OutlineInputBorder(),
                  ),
                  validator: (value) =>
                      value!.isEmpty ? 'Campo obligatorio' : null,
                ),

                const SizedBox(height: 15),

                TextFormField(
                  controller: _meta,
                  decoration: const InputDecoration(
                    labelText: 'Meta semanal',
                    prefixIcon: Icon(Icons.flag),
                    border: OutlineInputBorder(),
                  ),
                  validator: (value) {
                    if (value == null || value.length < 5) {
                      return 'Mínimo 5 caracteres';
                    }
                    return null;
                  },
                ),

                const SizedBox(height: 15),

                TextFormField(
                  controller: _motivo,
                  maxLines: 3,
                  decoration: const InputDecoration(
                    labelText: 'Motivo personal',
                    prefixIcon: Icon(Icons.edit),
                    border: OutlineInputBorder(),
                  ),
                  validator: (value) {
                    if (value == null || value.length < 10) {
                      return 'Mínimo 10 caracteres';
                    }
                    return null;
                  },
                ),

                const SizedBox(height: 20),

                SizedBox(
                  width: double.infinity,
                  child: ElevatedButton.icon(
                    onPressed: _guardar,
                    icon: const Icon(Icons.check),
                    label: const Text('Guardar'),
                    style: ElevatedButton.styleFrom(
                      backgroundColor: Colors.orange,
                      foregroundColor: Colors.white,
                      padding: const EdgeInsets.all(14),
                    ),
                  ),
                ),
              ],
            ),
          ),
        ),
      );
}

class ConsejosScreen extends StatelessWidget {
  const ConsejosScreen({super.key});

  static final consejos = [
    ('Hidratación', 'Bebe suficiente agua durante el día.', Icons.water_drop),
    ('Ejercicio', 'Realiza actividad física regularmente.', Icons.fitness_center),
    ('Descanso', 'Duerme entre 7 y 8 horas cada noche.', Icons.bed),
    ('Alimentación', 'Consume frutas y verduras diariamente.', Icons.apple),
    ('Estrés', 'Dedica tiempo a relajarte y descansar.', Icons.self_improvement),
  ];

  @override
  Widget build(BuildContext context) => Scaffold(
        appBar: AppBar(
          title: const Text('Consejos Saludables'),
          backgroundColor: Colors.purple,
          foregroundColor: Colors.white,
        ),
        body: ListView(
          padding: const EdgeInsets.all(16),
          children: [
            Icon(
              Icons.lightbulb,
              size: 80,
              color: Colors.purple.shade700,
            ),

            const SizedBox(height: 20),

            ...consejos.map(
              (c) => Card(
                child: ListTile(
                  leading: Icon(
                    c.$3,
                    color: Colors.purple,
                  ),
                  title: Text(
                    c.$1,
                    style: const TextStyle(
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                  subtitle: Text(c.$2),
                ),
              ),
            ),
          ],
        ),
      );
}