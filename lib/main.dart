import 'package:file_picker/file_picker.dart';
import 'package:flutter/material.dart';
import 'package:flutter/foundation.dart';
import 'core/container.dart';
import 'core/audit.dart';
import 'core/bounded_read.dart';
import 'core/privacy.dart';
import 'core/quality.dart';

void main() => runApp(const OneCleanApp());

class OneCleanApp extends StatelessWidget {
  const OneCleanApp({super.key});
  @override
  Widget build(BuildContext context) => MaterialApp(
    title: 'Limpiar Metadatos IA',
    debugShowCheckedModeBanner: false,
    theme: ThemeData(
      colorScheme: ColorScheme.fromSeed(
        seedColor: const Color(0xff087f73),
        brightness: Brightness.dark,
      ),
      useMaterial3: true,
    ),
    home: const Home(),
  );
}

class Home extends StatefulWidget {
  const Home({super.key});
  @override
  State<Home> createState() => _HomeState();
}

class _HomeState extends State<Home> {
  Uint8List? original, output;
  Inspection? info;
  Fingerprint? originalFingerprint;
  String message = 'Selecciona una fotografía propia o autorizada.';
  bool busy = false;
  bool auditing = false;
  List<String> auditResults = const [];
  int auditDone = 0, auditTotal = 0;
  Future<void> run(Future<void> Function() action) async {
    if (busy) return;
    setState(() => busy = true);
    try {
      await action();
    } catch (e) {
      if (mounted)
        setState(
          () =>
              message =
                  e is FormatException || e is StateError
                      ? e.toString()
                      : 'No se pudo completar la operación. Comprueba el archivo y los permisos.',
        );
    } finally {
      if (mounted)
        setState(() {
          busy = false;
          auditing = false;
        });
    }
  }

  Future<void> pick() => run(() async {
    final r = await FilePicker.platform.pickFiles(
      type: FileType.custom,
      allowedExtensions: ['jpg', 'jpeg', 'png', 'webp'],
      withData: false,
    );
    if (r == null || !mounted) return;
    setState(() {
      original = null;
      output = null;
      info = null;
      originalFingerprint = null;
      message = 'Analizando...';
    });
    final file = r.files.single;
    if (file.size > maxFileBytes || await file.xFile.length() > maxFileBytes)
      throw StateError('Máximo 24 MiB.');
    final bytes = await readBounded(file.xFile.openRead());
    final i = await compute(inspect, bytes);
    final f = await fingerprint(bytes);
    if (!mounted) return;
    setState(() {
      original = bytes;
      info = i;
      originalFingerprint = f;
      message = 'Imagen analizada. El archivo original permanece intacto.';
    });
  });
  void clearSession() {
    if (busy) return;
    setState(() {
      original = null;
      output = null;
      info = null;
      originalFingerprint = null;
      auditResults = const [];
      auditDone = 0;
      auditTotal = 0;
      message = 'Sesión cerrada. Los archivos del usuario se conservan.';
    });
    // Drop decoded thumbnail cache; does not promise secure erasure of OS caches.
    PaintingBinding.instance.imageCache.clear();
    PaintingBinding.instance.imageCache.clearLiveImages();
  }

  Future<void> auditBatch() => run(() async {
    final r = await FilePicker.platform.pickFiles(
      type: FileType.custom,
      allowedExtensions: ['jpg', 'jpeg', 'png', 'webp'],
      allowMultiple: true,
      withData: false,
    );
    if (r == null || !mounted) return;
    if (r.files.length > 20)
      throw StateError('Selecciona como máximo 20 imágenes.');
    setState(() {
      auditing = true;
      auditResults = [];
      auditDone = 0;
      auditTotal = r.files.length;
      message = 'Auditoría estructural local en curso.';
    });
    final results = <String>[];
    for (final file in r.files) {
      if (!mounted) return;
      final index = results.length + 1;
      try {
        if (file.size > maxFileBytes ||
            await file.xFile.length() > maxFileBytes)
          throw StateError('Límite excedido');
        final bytes = await readBounded(file.xFile.openRead());
        final entry = await compute(auditBytes, bytes);
        results.add('Imagen $index: ${entry.summary}');
      } catch (_) {
        results.add('Imagen $index: no compatible o no accesible.');
      }
      if (!mounted) return;
      setState(() {
        auditResults = List.unmodifiable(results);
        auditDone = results.length;
      });
    }
    if (mounted)
      setState(
        () =>
            message =
                'Auditoría terminada. No modifica archivos ni verifica firmas.',
      );
  });
  void preview(Uint8List bytes, String title) {
    showDialog<void>(
      context: context,
      builder:
          (context) => Dialog.fullscreen(
            child: Scaffold(
              appBar: AppBar(title: Text(title)),
              body: InteractiveViewer(
                minScale: 0.5,
                maxScale: 4,
                child: Center(
                  child: Image.memory(
                    bytes,
                    cacheWidth: 1600,
                    fit: BoxFit.contain,
                  ),
                ),
              ),
            ),
          ),
    );
  }

  Future<void> process() => run(() async {
    final bytes = original, before = originalFingerprint;
    if (bytes == null || before == null) return;
    setState(() {
      output = null;
      message = 'Verificando fidelidad...';
    });
    final r = await compute(removePrivateExif, bytes);
    final after = await fingerprint(r.bytes);
    if (!before.same(after))
      throw StateError('Resultado rechazado: cambió la imagen decodificada.');
    if (!mounted) return;
    setState(() {
      output = r.bytes;
      message =
          r.removed == 0
              ? 'No se encontraron metadatos compatibles; copia idéntica.'
              : 'C2PA/TEXT/EXIF retirados. Resolución y píxeles decodificados idénticos. Sin recomprimir.';
    });
  });
  Future<void> save() => run(() async {
    final bytes = output, i = info;
    if (bytes == null || i == null) return;
    final location = await FilePicker.platform.saveFile(
      dialogTitle: 'Guardar una copia',
      fileName:
          'Limpiar-Metadatos-IA-${DateTime.now().millisecondsSinceEpoch}.${i.extension}',
      bytes: bytes,
    );
    if (!mounted) return;
    setState(
      () =>
          message =
              location == null ? 'Guardado cancelado.' : 'Copia exportada.',
    );
  });
  @override
  Widget build(BuildContext context) {
    final i = info, f = originalFingerprint;
    return Scaffold(
      appBar: AppBar(
        title: const Text('Limpiar Metadatos IA'),
        actions: [
          IconButton(
            onPressed: busy ? null : clearSession,
            tooltip: 'Cerrar sesión local',
            icon: const Icon(Icons.delete_outline),
          ),
        ],
      ),
      body: SafeArea(
        child: ListView(
          padding: const EdgeInsets.all(20),
          children: [
            Text(
              'Máxima fidelidad',
              style: Theme.of(context).textTheme.headlineMedium,
            ),
            const Text('Procesamiento local · Original intacto'),
            const SizedBox(height: 20),
            FilledButton.icon(
              onPressed: busy ? null : pick,
              icon: const Icon(Icons.add_photo_alternate_outlined),
              label: const Text('Seleccionar fotografía'),
            ),
            OutlinedButton.icon(
              onPressed: busy ? null : auditBatch,
              icon: const Icon(Icons.fact_check_outlined),
              label: const Text('Auditar lote (solo lectura)'),
            ),
            if (busy)
              LinearProgressIndicator(
                value:
                    auditing && auditTotal > 0 ? auditDone / auditTotal : null,
              ),
            if (original != null) ...[
              const SizedBox(height: 16),
              Row(
                children: [
                  Expanded(
                    child: Column(
                      children: [
                        const Text('Original'),
                        GestureDetector(
                          onTap: () => preview(original!, 'Original'),
                          child: Image.memory(
                            original!,
                            cacheWidth: 480,
                            height: 160,
                            fit: BoxFit.contain,
                          ),
                        ),
                      ],
                    ),
                  ),
                  const SizedBox(width: 8),
                  Expanded(
                    child: Column(
                      children: [
                        const Text('Resultado'),
                        if (output != null)
                          GestureDetector(
                            onTap: () => preview(output!, 'Resultado'),
                            child: Image.memory(
                              output!,
                              cacheWidth: 480,
                              height: 160,
                              fit: BoxFit.contain,
                            ),
                          )
                        else
                          const SizedBox(
                            height: 160,
                            child: Center(
                              child: Icon(Icons.image_outlined, size: 36),
                            ),
                          ),
                      ],
                    ),
                  ),
                ],
              ),
              Card(
                child: Padding(
                  padding: const EdgeInsets.all(16),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        '${i!.kind.name.toUpperCase()} · ${f!.width} × ${f.height} px',
                      ),
                      Text('EXIF: ${i.exifCount} segmento(s)'),
                      Text(
                        i.credentialsPossible
                            ? 'C2PA detectado: se eliminará al procesar.'
                            : 'C2PA: sin contenedor reconocido (no es una verificación criptográfica).',
                      ),
                      const Text('SynthID: no verificado.'),
                      if (i.complex)
                        const Text(
                          'Estructura especial: edición bloqueada para evitar pérdida de información.',
                        ),
                    ],
                  ),
                ),
              ),
              FilledButton(
                onPressed: (busy || i.complex) ? null : process,
                child: const Text('Limpiar Metadatos IA'),
              ),
              OutlinedButton.icon(
                onPressed: busy || output == null ? null : save,
                icon: const Icon(Icons.save_alt),
                label: const Text('Guardar copia'),
              ),
            ],
            if (auditResults.isNotEmpty) ...[
              const SizedBox(height: 16),
              Semantics(
                header: true,
                child: Text(
                  'Auditoría: $auditDone/$auditTotal',
                  style: Theme.of(context).textTheme.titleMedium,
                ),
              ),
              for (final line in auditResults)
                Padding(
                  padding: const EdgeInsets.symmetric(vertical: 4),
                  child: SelectableText(line),
                ),
              const Text(
                'No se han modificado archivos. La ausencia de un contenedor reconocido no prueba autenticidad.',
              ),
            ],
            const SizedBox(height: 16),
            Semantics(liveRegion: true, child: Text(message)),
            const SizedBox(height: 24),
            const Text(
              'Candidato 0.9 · No certifica autenticidad. SynthID no se elimina (requiere procesamiento de píxeles).',
            ),
          ],
        ),
      ),
    );
  }
}
