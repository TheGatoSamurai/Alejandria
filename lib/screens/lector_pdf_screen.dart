import 'dart:io';
import 'package:flutter/material.dart';
import 'package:syncfusion_flutter_pdfviewer/pdfviewer.dart';
import 'package:shared_preferences/shared_preferences.dart';

class LectorPdfScreen extends StatefulWidget {
  final String rutaArchivo;
  final String titulo;

  const LectorPdfScreen({
    super.key,
    required this.rutaArchivo,
    required this.titulo,
  });

  @override
  State<LectorPdfScreen> createState() => _LectorPdfScreenState();
}

class _LectorPdfScreenState extends State<LectorPdfScreen> {
  late PdfViewerController _pdfController;
  final GlobalKey<SfPdfViewerState> _pdfViewerKey = GlobalKey();

  // Estados para las opciones visuales
  bool _modoNoche = false;
  int _paginaActual = 1;
  int _totalPaginas = 0;
  bool _cargando = true;

  @override
  void initState() {
    super.initState();
    _pdfController = PdfViewerController();
    _cargarUltimaPagina(); // Recuperamos la memoria al iniciar
  }

  // Lógica para recuperar dónde quedaste
  Future<void> _cargarUltimaPagina() async {
    final prefs = await SharedPreferences.getInstance();
    // La llave es la ruta del archivo, así cada libro tiene su propia memoria
    final savedPage = prefs.getInt(widget.rutaArchivo) ?? 1;

    // Pequeño delay para asegurar que el PDF cargó antes de saltar
    Future.delayed(const Duration(milliseconds: 500), () {
      if (mounted) {
        _pdfController.jumpToPage(savedPage);
        setState(() {
          _cargando = false;
        });
      }
    });
  }

  // Lógica para guardar cada vez que cambias de página
  Future<void> _guardarPagina(int page) async {
    final prefs = await SharedPreferences.getInstance();
    await prefs.setInt(widget.rutaArchivo, page);
  }

  @override
  Widget build(BuildContext context) {
    // Usamos ColorFiltered para simular el Modo Noche real (invierte colores)
    // Si _modoNoche es true, aplicamos un filtro inversor.
    final Widget pdfView = SfPdfViewer.file(
      File(widget.rutaArchivo),
      controller: _pdfController,
      key: _pdfViewerKey,
      onDocumentLoaded: (PdfDocumentLoadedDetails details) {
        setState(() {
          _totalPaginas = details.document.pages.count;
        });
      },
      onPageChanged: (PdfPageChangedDetails details) {
        setState(() {
          _paginaActual = details.newPageNumber;
        });
        _guardarPagina(_paginaActual); // <--- Aquí guardamos automáticamente
      },
    );

    return Scaffold(
      backgroundColor: _modoNoche
          ? const Color(0xFF121212)
          : const Color(0xFFF9F9F9),
      appBar: AppBar(
        title: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(
              widget.titulo,
              style: TextStyle(
                fontSize: 16,
                color: _modoNoche ? Colors.white : Colors.black,
              ),
            ),
            Text(
              "Página $_paginaActual de $_totalPaginas",
              style: TextStyle(
                fontSize: 12,
                color: _modoNoche ? Colors.grey : Colors.grey.shade700,
              ),
            ),
          ],
        ),
        backgroundColor: _modoNoche ? const Color(0xFF1E1E1E) : Colors.white,
        iconTheme: IconThemeData(
          color: _modoNoche ? Colors.white : Colors.black,
        ),
        elevation: 1,
        actions: [
          // Botón de Modo Noche
          IconButton(
            tooltip: "Modo Noche",
            icon: Icon(
              _modoNoche ? Icons.light_mode : Icons.dark_mode,
              color: _modoNoche ? Colors.amber : Colors.grey.shade800,
            ),
            onPressed: () {
              setState(() {
                _modoNoche = !_modoNoche;
              });
            },
          ),
          // Botón de Marcador (Visual por ahora)
          IconButton(
            icon: const Icon(Icons.bookmark_border),
            onPressed: () {
              ScaffoldMessenger.of(context).showSnackBar(
                SnackBar(
                  content: Text("Marcador guardado en pág $_paginaActual"),
                ),
              );
            },
          ),
        ],
      ),
      body: _modoNoche
          ? ColorFiltered(
              colorFilter: const ColorFilter.matrix([
                -1, 0, 0, 0, 255, // Invierte Rojo
                0, -1, 0, 0, 255, // Invierte Verde
                0, 0, -1, 0, 255, // Invierte Azul
                0, 0, 0, 1, 0, // Mantiene Alpha
              ]),
              child: pdfView,
            )
          : pdfView,
    );
  }
}
