# Evidencia de pruebas sintéticas
## Ejecución independiente local
Fecha: 2026-12-09. Se recuperó el validador independiente Python (oneCleanIA-quality-gate v0.1.0), sin modificar su motor. Se ejecutó su suite original y se añadió una prueba parametrizada de corpus sintético, mediante Pillow.
- 23 pruebas unittest aprobadas: 22 originales y una parametrizada con 80 subcasos.
- Corpus: JPEG/RGB, PNG/RGB, PNG/RGBA, WebP/RGB y WebP/RGBA; 4 tamaños (1x1, 17x31, 128x96 y 513x257); 4 tipos de comparación.
- 20 copias idénticas aceptadas, 40 cambios (píxeles o dimensiones) rechazados y 20 entradas truncadas detectadas. Hash del original comprobado en cada subcaso.
- Las pruebas originales comprueban, entre otros, orientación, ICC, transparencia, modo, límites y archivos corruptos.
## Pruebas del repositorio Flutter
Se añade test/synthetic_quality_test.dart: 8 pruebas (PNG sintético determinista, diferencia de un canal, alfa, dimensiones, entrada inválida, prefijos truncados de tres formatos, 256 entradas aleatorias con firma no admitida, CRC inválido). Estas pruebas deben ejecutarse en CI del commit que las contiene. Los resultados del validador Python no son evidencia de ejecución de Flutter.
## Criterios de cierre
Las pruebas sintéticas cierran únicamente las verificaciones que efectivamente pasan. No sustituyen firma de producción, validación de proveedores de documentos en Android físico, auditoría de dependencias y licencias ni mediciones de memoria/batería. No se declara soporte HEIC/HEIF, HDR o animación. SynthID fuera de alcance (no se elimina). C2PA/TEXT/EXIF: se eliminan sin recomprimir; las pruebas sintéticas deben verificar que el RGBA decodificado es idéntico antes/después. No se atribuye autenticidad por ausencia de señal.
