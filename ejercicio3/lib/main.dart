import 'package:flutter/material.dart';

void main() => runApp(const MyApp());

class Evento {
  final String nombre, fecha, lugar, duracion, tipo, descripcion;

  Evento({
    required this.nombre,
    required this.fecha,
    required this.lugar,
    required this.duracion,
    required this.tipo,
    required this.descripcion,
  });
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) => MaterialApp(
        debugShowCheckedModeBanner: false,
        title: 'Eventos Académicos',
        home: const InicioScreen(),
      );
}

class InicioScreen extends StatelessWidget {
  const InicioScreen({super.key});

  @override
  Widget build(BuildContext context) => Scaffold(
        appBar: AppBar(
          title: const Text('Eventos Académicos'),
          backgroundColor: Colors.deepPurple,
          foregroundColor: Colors.white,
        ),
        body: Center(
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              Icon(
                Icons.event_available,
                size: 90,
                color: Colors.deepPurple.shade700,
              ),
              const SizedBox(height: 30),

              _menuButton(
                context,
                Icons.event,
                'Ver Eventos',
                'Consultar eventos académicos',
                () => Navigator.push(
                  context,
                  MaterialPageRoute(
                    builder: (_) => const ListaEventosScreen(),
                  ),
                ),
              ),

              _menuButton(
                context,
                Icons.app_registration,
                'Inscribirse',
                'Registro de participantes',
                () => Navigator.push(
                  context,
                  MaterialPageRoute(
                    builder: (_) => const FormularioScreen(),
                  ),
                ),
              ),

              _menuButton(
                context,
                Icons.info,
                'Información',
                'Detalles de los eventos',
                () => showDialog(
                  context: context,
                  builder: (_) => AlertDialog(
                    title: const Text('Información'),
                    content: const Text(
                      'Participa en eventos académicos para fortalecer tus conocimientos y habilidades.',
                    ),
                    actions: [
                      TextButton(
                        onPressed: () => Navigator.pop(context),
                        child: const Text('Cerrar'),
                      ),
                    ],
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
            leading: Icon(icon, color: Colors.deepPurple),
            title: Text(titulo),
            subtitle: Text(subtitulo),
            trailing: const Icon(Icons.arrow_forward_ios, size: 16),
            onTap: onTap,
          ),
        ),
      );
}

class ListaEventosScreen extends StatelessWidget {
  const ListaEventosScreen({super.key});

  static final eventos = [
    Evento(
      nombre: 'Hackathon ADSO',
      fecha: '15/07/2026',
      lugar: 'Auditorio Principal',
      duracion: '8 horas',
      tipo: 'Competencia',
      descripcion:
          'Competencia de desarrollo de software y trabajo colaborativo.',
    ),
    Evento(
      nombre: 'Taller Flutter',
      fecha: '20/07/2026',
      lugar: 'Sala TIC',
      duracion: '4 horas',
      tipo: 'Taller',
      descripcion:
          'Capacitación práctica para crear aplicaciones móviles con Flutter.',
    ),
    Evento(
      nombre: 'Conferencia IA',
      fecha: '25/07/2026',
      lugar: 'Biblioteca',
      duracion: '2 horas',
      tipo: 'Conferencia',
      descripcion:
          'Introducción a la inteligencia artificial y sus aplicaciones.',
    ),
  ];

  @override
  Widget build(BuildContext context) => Scaffold(
        appBar: AppBar(
          title: const Text('Lista de Eventos'),
          backgroundColor: Colors.blue,
          foregroundColor: Colors.white,
        ),
        body: ListView.builder(
          padding: const EdgeInsets.all(8),
          itemCount: eventos.length,
          itemBuilder: (_, i) {
            final e = eventos[i];

            return Card(
              margin: const EdgeInsets.symmetric(vertical: 6),
              child: ListTile(
                leading: const Icon(
                  Icons.event,
                  color: Colors.blue,
                ),
                title: Text(
                  e.nombre,
                  style: const TextStyle(
                    fontWeight: FontWeight.bold,
                  ),
                ),
                subtitle: Text(
                  '${e.fecha} • ${e.lugar}',
                ),
                trailing: const Icon(Icons.arrow_forward),
                onTap: () {
                  Navigator.push(
                    context,
                    MaterialPageRoute(
                      builder: (_) => DetalleEventoScreen(evento: e),
                    ),
                  );
                },
              ),
            );
          },
        ),
      );
}

class DetalleEventoScreen extends StatelessWidget {
  final Evento evento;

  const DetalleEventoScreen({
    super.key,
    required this.evento,
  });

  @override
  Widget build(BuildContext context) => Scaffold(
        appBar: AppBar(
          title: const Text('Detalle del Evento'),
          backgroundColor: Colors.teal,
          foregroundColor: Colors.white,
        ),
        body: Padding(
          padding: const EdgeInsets.all(16),
          child: Card(
            child: Padding(
              padding: const EdgeInsets.all(16),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    evento.nombre,
                    style: const TextStyle(
                      fontSize: 24,
                      fontWeight: FontWeight.bold,
                    ),
                  ),

                  const SizedBox(height: 15),

                  Text(' Fecha: ${evento.fecha}'),
                  Text(' Lugar: ${evento.lugar}'),
                  Text('Duración: ${evento.duracion}'),
                  Text('Tipo: ${evento.tipo}'),

                  const SizedBox(height: 20),

                  const Text(
                    'Descripción',
                    style: TextStyle(
                      fontWeight: FontWeight.bold,
                    ),
                  ),

                  const SizedBox(height: 8),

                  Text(evento.descripcion),
                ],
              ),
            ),
          ),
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
  final _correo = TextEditingController();
  final _documento = TextEditingController();

  String? _programa;

  final programas = [
    'ADSO',
    'Contabilidad',
    'Agronomía',
    'Cocina'
  ];

  @override
  void dispose() {
    _nombre.dispose();
    _correo.dispose();
    _documento.dispose();
    super.dispose();
  }

  void _registrar() {
    if (_formKey.currentState!.validate()) {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(
          content: Text('✓ Inscripción realizada'),
          backgroundColor: Colors.green,
        ),
      );

      _nombre.clear();
      _correo.clear();
      _documento.clear();

      setState(() {
        _programa = null;
      });
    }
  }

  @override
  Widget build(BuildContext context) => Scaffold(
        appBar: AppBar(
          title: const Text('Inscripción'),
          backgroundColor: Colors.green,
          foregroundColor: Colors.white,
        ),
        body: SingleChildScrollView(
          padding: const EdgeInsets.all(16),
          child: Form(
            key: _formKey,
            child: Column(
              children: [
                Icon(
                  Icons.app_registration,
                  size: 80,
                  color: Colors.green.shade700,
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
                  controller: _correo,
                  decoration: const InputDecoration(
                    labelText: 'Correo',
                    prefixIcon: Icon(Icons.email),
                    border: OutlineInputBorder(),
                  ),
                  validator: (value) {
                    if (!value!.contains('@') || !value.contains('.')) {
                      return 'Correo inválido';
                    }
                    return null;
                  },
                ),

                const SizedBox(height: 15),

                TextFormField(
                  controller: _documento,
                  decoration: const InputDecoration(
                    labelText: 'Documento',
                    prefixIcon: Icon(Icons.badge),
                    border: OutlineInputBorder(),
                  ),
                  validator: (value) {
                    if (value!.length < 6) {
                      return 'Mínimo 6 caracteres';
                    }
                    return null;
                  },
                ),

                const SizedBox(height: 15),

                DropdownButtonFormField<String>(
                  // ignore: deprecated_member_use
                  value: _programa,
                  decoration: const InputDecoration(
                    labelText: 'Programa de Formación',
                    prefixIcon: Icon(Icons.school),
                    border: OutlineInputBorder(),
                  ),
                  items: programas
                      .map(
                        (p) => DropdownMenuItem(
                          value: p,
                          child: Text(p),
                        ),
                      )
                      .toList(),
                  onChanged: (value) {
                    setState(() {
                      _programa = value;
                    });
                  },
                  validator: (value) =>
                      value == null ? 'Seleccione un programa' : null,
                ),

                const SizedBox(height: 20),

                SizedBox(
                  width: double.infinity,
                  child: ElevatedButton.icon(
                    onPressed: _registrar,
                    icon: const Icon(Icons.check),
                    label: const Text('Inscribirse'),
                    style: ElevatedButton.styleFrom(
                      backgroundColor: Colors.green,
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