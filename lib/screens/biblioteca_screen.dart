import 'package:flutter/material.dart';
import 'package:file_picker/file_picker.dart';
import 'package:alejandria/screens/lector_pdf_screen.dart';

class SeccionBiblioteca extends StatefulWidget {
  const SeccionBiblioteca({super.key});

  @override
  State<SeccionBiblioteca> createState() => _SeccionBibliotecaState();
}

class _SeccionBibliotecaState extends State<SeccionBiblioteca> {
  List<PlatformFile> _libros = [];

  void _importarLibro() async {
    try {
      FilePickerResult? result = await FilePicker.platform.pickFiles(
        type: FileType.any,
      );

      if (result != null) {
        setState(() {
          _libros.add(result.files.first);
        });
      }
    } catch (e) {
      print("Error al abrir archivo: $e");
    }
  }

  // --- CORRECCIÓN AQUÍ: Menú con Scroll ---
  void _mostrarOpciones(int index, PlatformFile libro) {
    showModalBottomSheet(
      context: context,
      isScrollControlled: true, // Permite que el menú ocupe lo necesario
      backgroundColor: Colors.transparent,
      builder: (context) => Container(
        decoration: BoxDecoration(
          color: Theme.of(context).scaffoldBackgroundColor,
          borderRadius: const BorderRadius.vertical(top: Radius.circular(25)),
        ),
        // Envolvemos en un Scroll para evitar el error de rayas amarillas
        child: SingleChildScrollView(
          child: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              const SizedBox(height: 15),
              // Barra gris decorativa
              Container(
                width: 40,
                height: 4,
                decoration: BoxDecoration(
                  color: Colors.grey.shade300,
                  borderRadius: BorderRadius.circular(2),
                ),
              ),
              Padding(
                padding: const EdgeInsets.fromLTRB(20, 20, 20, 10),
                child: Text(
                  libro.name,
                  textAlign: TextAlign.center,
                  style: const TextStyle(
                    fontWeight: FontWeight.bold,
                    fontSize: 16,
                  ),
                ),
              ),
              const Divider(),
              _OpcionMenu(
                icon: Icons.cloud_upload_outlined,
                text: "Subir a la nube",
                onTap: () => Navigator.pop(context),
              ),
              _OpcionMenu(
                icon: Icons.edit_outlined,
                text: "Cambiar nombre",
                onTap: () => Navigator.pop(context),
              ),
              _OpcionMenu(
                icon: Icons.check_circle_outline,
                text: "Marcar como finalizado",
                onTap: () => Navigator.pop(context),
              ),
              _OpcionMenu(
                icon: Icons.restart_alt,
                text: "Reiniciar lectura",
                onTap: () => Navigator.pop(context),
              ),
              const Divider(),
              _OpcionMenu(
                icon: Icons.delete_outline,
                text: "Eliminar de la lista",
                color: Colors.red,
                onTap: () {
                  setState(() {
                    _libros.removeAt(index);
                  });
                  Navigator.pop(context);
                },
              ),
              // Espacio seguro para evitar bordes inferiores del celular
              SizedBox(height: MediaQuery.of(context).padding.bottom + 20),
            ],
          ),
        ),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.transparent,
      floatingActionButton: FloatingActionButton.extended(
        onPressed: _importarLibro,
        icon: const Icon(Icons.add),
        label: const Text("Importar Libro"),
      ),
      body: Padding(
        padding: const EdgeInsets.all(20.0),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            const Text(
              "Mis Lecturas",
              style: TextStyle(fontSize: 32, fontWeight: FontWeight.bold),
            ),
            const SizedBox(height: 5),
            Text(
              "${_libros.length} libros en dispositivo local",
              style: TextStyle(color: Colors.grey.shade600, fontSize: 16),
            ),
            const SizedBox(height: 20),
            if (_libros.isEmpty)
              Expanded(
                child: Center(
                  child: Column(
                    mainAxisAlignment: MainAxisAlignment.center,
                    children: [
                      Icon(
                        Icons.library_books_outlined,
                        size: 80,
                        color: Colors.grey.shade300,
                      ),
                      const SizedBox(height: 20),
                      Text(
                        "Tu biblioteca está vacía",
                        style: TextStyle(
                          color: Colors.grey.shade500,
                          fontSize: 18,
                        ),
                      ),
                      const SizedBox(height: 10),
                      Text(
                        "Presiona 'Importar' para agregar tus archivos",
                        style: TextStyle(color: Colors.grey.shade400),
                      ),
                    ],
                  ),
                ),
              )
            else
              Expanded(
                child: ListView.separated(
                  itemCount: _libros.length,
                  separatorBuilder: (context, index) =>
                      const SizedBox(height: 15),
                  itemBuilder: (context, index) {
                    final libro = _libros[index];
                    final extension = libro.extension?.toLowerCase() ?? '';

                    return InkWell(
                      onTap: () {
                        if (extension == 'pdf') {
                          Navigator.push(
                            context,
                            MaterialPageRoute(
                              builder: (context) => LectorPdfScreen(
                                rutaArchivo: libro.path!,
                                titulo: libro.name,
                              ),
                            ),
                          );
                        } else {
                          ScaffoldMessenger.of(context).showSnackBar(
                            SnackBar(
                              content: Text(
                                "Formato .$extension en desarrollo 🛠️",
                              ),
                              behavior: SnackBarBehavior.floating,
                            ),
                          );
                        }
                      },
                      child: Container(
                        padding: const EdgeInsets.all(15),
                        decoration: BoxDecoration(
                          color: Theme.of(context).cardColor,
                          borderRadius: BorderRadius.circular(20),
                          boxShadow: [
                            BoxShadow(
                              color: Colors.black.withOpacity(0.05),
                              blurRadius: 10,
                              offset: const Offset(0, 4),
                            ),
                          ],
                        ),
                        child: Row(
                          children: [
                            Container(
                              width: 50,
                              height: 70,
                              decoration: BoxDecoration(
                                color: extension == 'pdf'
                                    ? Colors.red.shade50
                                    : Colors.orange.shade50,
                                borderRadius: BorderRadius.circular(8),
                              ),
                              child: Center(
                                child: Icon(
                                  extension == 'pdf'
                                      ? Icons.picture_as_pdf
                                      : Icons.book,
                                  color: extension == 'pdf'
                                      ? Colors.red
                                      : Colors.orange,
                                ),
                              ),
                            ),
                            const SizedBox(width: 15),
                            Expanded(
                              child: Column(
                                crossAxisAlignment: CrossAxisAlignment.start,
                                children: [
                                  Text(
                                    libro.name,
                                    maxLines: 2,
                                    overflow: TextOverflow.ellipsis,
                                    style: const TextStyle(
                                      fontWeight: FontWeight.bold,
                                      fontSize: 16,
                                    ),
                                  ),
                                  const SizedBox(height: 4),
                                  Text(
                                    "${(libro.size / 1024 / 1024).toStringAsFixed(2)} MB • ${extension.toUpperCase()}",
                                    style: const TextStyle(
                                      color: Colors.grey,
                                      fontSize: 12,
                                    ),
                                  ),
                                ],
                              ),
                            ),
                            IconButton(
                              icon: const Icon(Icons.more_vert),
                              onPressed: () => _mostrarOpciones(index, libro),
                            ),
                          ],
                        ),
                      ),
                    );
                  },
                ),
              ),
          ],
        ),
      ),
    );
  }
}

class _OpcionMenu extends StatelessWidget {
  final IconData icon;
  final String text;
  final VoidCallback onTap;
  final Color? color;

  const _OpcionMenu({
    required this.icon,
    required this.text,
    required this.onTap,
    this.color,
  });

  @override
  Widget build(BuildContext context) {
    return ListTile(
      leading: Icon(icon, color: color ?? Theme.of(context).iconTheme.color),
      title: Text(
        text,
        style: TextStyle(
          color: color ?? Theme.of(context).textTheme.bodyLarge?.color,
          fontWeight: FontWeight.w500,
        ),
      ),
      onTap: onTap,
    );
  }
}
