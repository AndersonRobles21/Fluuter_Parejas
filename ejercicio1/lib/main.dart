import 'package:flutter/material.dart';

void main() => runApp(const MyApp());

class Libro {
  final String titulo, autor, categoria;
  final int anio;
  final bool disponible;
  Libro({required this.titulo, required this.autor, required this.categoria, required this.anio, required this.disponible});
}


class MyApp extends StatelessWidget {
  const MyApp({super.key});
  @override
  Widget build(BuildContext context) => MaterialApp(
    debugShowCheckedModeBanner: false,
    home: const InicioScreen(),
    title: 'Biblioteca',
  );
}

class InicioScreen extends StatelessWidget {
  const InicioScreen({super.key});
  @override
  Widget build(BuildContext context) => Scaffold(
    appBar: AppBar(title: const Text('Biblioteca Personal'), backgroundColor: Colors.indigo.shade700),
    body: Center(
      child: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          Icon(Icons.library_books, size: 80, color: Colors.indigo.shade700),
          const SizedBox(height: 30),
          _menuButton(context, Icons.list, 'Ver Libros', 'Consulta la colección', () => Navigator.push(context, MaterialPageRoute(builder: (_) => const ListaLibrosScreen()))),
          _menuButton(context, Icons.add, 'Registrar Libro', 'Agregar nuevo libro', () => Navigator.push(context, MaterialPageRoute(builder: (_) => const FormularioLibroScreen()))),
          _menuButton(context, Icons.info, 'Normas', 'Políticas de préstamo', () => Navigator.push(context, MaterialPageRoute(builder: (_) => const NormasScreen()))),
        ],
      ),
    ),
  );

  Widget _menuButton(BuildContext context, IconData icon, String titulo, String subtitulo, VoidCallback onTap) =>
    Padding(
      padding: const EdgeInsets.symmetric(vertical: 8, horizontal: 16),
      child: Card(
        child: ListTile(
          leading: Icon(icon, color: Colors.indigo.shade700),
          title: Text(titulo),
          subtitle: Text(subtitulo),
          trailing: const Icon(Icons.arrow_forward_ios, size: 16),
          onTap: onTap,
        ),
      ),
    );
}

class ListaLibrosScreen extends StatelessWidget {
  const ListaLibrosScreen({super.key});
  
  static final libros = [
    Libro(titulo: 'El Quijote', autor: 'Cervantes', categoria: 'Clásica', anio: 1605, disponible: true),
    Libro(titulo: 'Cien años de soledad', autor: 'García Márquez', categoria: 'Mágica', anio: 1967, disponible: false),
    Libro(titulo: 'Orgullo y prejuicio', autor: 'Austen', categoria: 'Romántica', anio: 1813, disponible: true),
    Libro(titulo: '1984', autor: 'Orwell', categoria: 'Ficción', anio: 1949, disponible: false),
  ];

  @override
  Widget build(BuildContext context) => Scaffold(
    appBar: AppBar(title: const Text('Lista de Libros'), backgroundColor: Colors.indigo.shade700),
    body: ListView.builder(
      padding: const EdgeInsets.all(8),
      itemCount: libros.length,
      itemBuilder: (_, i) {
        final l = libros[i];
        return Card(
          margin: const EdgeInsets.symmetric(vertical: 6),
          child: ListTile(
            title: Text(l.titulo, style: const TextStyle(fontWeight: FontWeight.bold)),
            subtitle: Text('${l.autor} • ${l.categoria} (${l.anio})'),
            trailing: Chip(
              label: Text(l.disponible ? 'Disponible' : 'Prestado', style: const TextStyle(fontSize: 11)),
              backgroundColor: l.disponible ? Colors.green.shade100 : Colors.red.shade100,
            ),
          ),
        );
      },
    ),
  );
}

class FormularioLibroScreen extends StatefulWidget {
  const FormularioLibroScreen({super.key});
  @override
  State<FormularioLibroScreen> createState() => _FormularioLibroScreenState();
}

class _FormularioLibroScreenState extends State<FormularioLibroScreen> {
  final _formKey = GlobalKey<FormState>();
  final _titulo = TextEditingController();
  final _autor = TextEditingController();
  final _anio = TextEditingController();
  String? _categoria;
  
  final categorias = ['Ficción', 'No ficción', 'Clásica', 'Ciencia Ficción', 'Infantil', 'Otra'];

  @override
  void dispose() {
    _titulo.dispose();
    _autor.dispose();
    _anio.dispose();
    super.dispose();
  }

  void _registrar() {
    if (_formKey.currentState!.validate()) {
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(content: Text('✓ Libro "${_titulo.text}" registrado'), backgroundColor: Colors.green),
      );
      _limpiar();
    }
  }

  void _limpiar() {
    _titulo.clear();
    _autor.clear();
    _anio.clear();
    setState(() => _categoria = null);
  }

  @override
  Widget build(BuildContext context) => Scaffold(
    appBar: AppBar(title: const Text('Registrar Libro'), backgroundColor: Colors.green.shade700),
    body: SingleChildScrollView(
      padding: const EdgeInsets.all(16),
      child: Form(
        key: _formKey,
        child: Column(
          children: [
            Icon(Icons.edit, size: 70, color: Colors.green.shade700),
            const SizedBox(height: 20),
            _textField('Título', _titulo, 'Mín. 3 caracteres', (v) => v!.length < 3 ? 'Mínimo 3 caracteres' : null),
            _textField('Autor', _autor, 'Nombre del autor', (v) => v!.isEmpty ? 'Requerido' : null),
            _dropdownField(),
            _textField('Año', _anio, 'YYYY', (v) => v!.length != 4 ? 'Solo 4 dígitos' : null, isNumber: true),
            const SizedBox(height: 20),
            Row(
              children: [
                Expanded(child: ElevatedButton.icon(onPressed: _registrar, icon: const Icon(Icons.check), label: const Text('Registrar'), style: ElevatedButton.styleFrom(backgroundColor: Colors.green.shade700, foregroundColor: Colors.white))),
                const SizedBox(width: 10),
                Expanded(child: OutlinedButton.icon(onPressed: _limpiar, icon: const Icon(Icons.clear), label: const Text('Limpiar'))),
              ],
            ),
          ],
        ),
      ),
    ),
  );

  Widget _textField(String label, TextEditingController controller, String hint, String? Function(String?) validator, {bool isNumber = false}) =>
    Padding(
      padding: const EdgeInsets.only(bottom: 16),
      child: TextFormField(
        controller: controller,
        keyboardType: isNumber ? TextInputType.number : TextInputType.text,
        decoration: InputDecoration(labelText: label, hintText: hint, prefixIcon: const Icon(Icons.edit_note), border: OutlineInputBorder(borderRadius: BorderRadius.circular(8))),
        validator: validator,
      ),
    );

  Widget _dropdownField() =>
    Padding(
      padding: const EdgeInsets.only(bottom: 16),
      child: DropdownButtonFormField(
        initialValue: _categoria,
        decoration: InputDecoration(labelText: 'Categoría', prefixIcon: const Icon(Icons.category), border: OutlineInputBorder(borderRadius: BorderRadius.circular(8))),
        items: categorias.map((c) => DropdownMenuItem(value: c, child: Text(c))).toList(),
        onChanged: (v) => setState(() => _categoria = v),
        validator: (v) => v == null ? 'Seleccionar categoría' : null,
      ),
    );
}

class NormasScreen extends StatelessWidget {
  const NormasScreen({super.key});
  
  static final normas = [
    ('Duración', 'Máximo 14 días hábiles', Icons.calendar_today),
    ('Renovación', 'Hasta 2 veces sin otra solicitud', Icons.refresh),
    ('Multas', '\$5.000 por día. Máx \$50.000', Icons.attach_money),
    ('Condiciones', 'Devolución en buen estado', Icons.library_books),
    ('Cantidad', 'Máximo 5 libros simultáneos', Icons.numbers),
    ('Horario', 'Devolver antes de 5:00 PM', Icons.access_time),
  ];

  @override
  Widget build(BuildContext context) => Scaffold(
    appBar: AppBar(title: const Text('Normas de Préstamo'), backgroundColor: Colors.orange.shade700),
    body: SingleChildScrollView(
      padding: const EdgeInsets.all(16),
      child: Column(
        children: [
          Icon(Icons.policy, size: 70, color: Colors.orange.shade700),
          const SizedBox(height: 20),
          ...normas.map((n) =>
            Padding(
              padding: const EdgeInsets.only(bottom: 12),
              child: Card(
                child: ListTile(
                  leading: Icon(n.$3, color: Colors.orange.shade700),
                  title: Text(n.$1, style: const TextStyle(fontWeight: FontWeight.bold)),
                  subtitle: Text(n.$2, style: const TextStyle(fontSize: 13)),
                ),
              ),
            ),
          ),
          const SizedBox(height: 20),
          ElevatedButton(onPressed: () => Navigator.pop(context), style: ElevatedButton.styleFrom(backgroundColor: Colors.orange.shade700, foregroundColor: Colors.white), child: const Text('Volver')),
        ],
      ),
    ),
  );
}