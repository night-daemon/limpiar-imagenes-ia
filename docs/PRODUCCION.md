# Distribución privada y aceptación
## Decisión 2026-12-09
El propietario descarta firma comercial y pruebas físicas como puertas obligatorias para la distribución privada. No hay publicación en Google Play, ni se requiere configurar secretos. Android exige firmar todo APK: se usa la firma automática de prueba de la plantilla Flutter, con compilación en modo release. No es una firma de identidad comercial ni garantiza actualización sobre una instalación anterior. Si cambia el certificado será necesaria una instalación limpia; respaldar datos antes de desinstalar. No guardar claves en el repositorio.
## Puertas obligatorias para el candidato privado
- Formato Dart conforme al SDK fijado, Flutter analyze sin incidencias y todas las pruebas aprobadas.
- Fidelidad: dimensiones y SHA-256 del RGBA decodificado idénticos, sin tolerancia. Original intacto, sin recomprimir; limitaciones de color/HDR y formatos especiales se mantienen.
- Corpus sintético reproducible: igualdad, cambios de canal, alfa y dimensiones, entradas corruptas y truncadas; rechazo ante discrepancia.
- Límites de 24 MiB/12 MP, lectura acotada; no prometer latencia, memoria pico ni batería no medidas.
- APK no depurable en modo release, sin permisos de Internet, ubicación ni acceso global a almacenamiento; firma automática verificada y checksum SHA-256.
- Arranque e instalación sin red en emulador API 34. Publicación privada en GitHub Releases tras aprobar CI.
## Autorización de publicación
Por autorización expresa del propietario (2026-12-09), las únicas excepciones temporales de publicación para PR propios de @elmer-365 (ID 155704890) son #7, #8, #9 y #10. Se exige merge explícito por el propietario, asociación al commit exacto de main y pilot/smoke verdes, incluidos formato, linting, pruebas, compilación, firma, permisos y checksum. No equivalen a aprobación independiente. Los demás PR exigen autor distinto del propietario y su aprobación vigente del commit head exacto. Las excepciones históricas #2, #3, #5 y #6 no figuran en esta versión del workflow; no alteran sus ejecuciones anteriores ni reparan la publicación fallida de #4. La publicación se limita al push a main y no se modifica el ruleset ni su bypass. Revisar y retirar las excepciones al concluir #10; no extenderlas automáticamente.
## Riesgo residual aceptado
Prueba física y mediciones de rendimiento se difieren; las pruebas sintéticas no certifican compatibilidad, consumo ni velocidad en dispositivos reales. Auditoría de dependencias y licencias se mantiene separada; no afirmar certificación de seguridad integral. Una distribución comercial exigiría firma estable bajo custodia del propietario y validación física.
## Alcance
JPEG, PNG y WebP estáticos compatibles. HEIC/HEIF, HDR y animación fuera de alcance. SynthID excluido (no se elimina). C2PA: se elimina el contenedor (APP11 con firma jumb/c2pa, caBX, chunk C2PA) y los chunks de texto PNG; no se sustituye ni se valida criptográficamente. No certifica autenticidad.

## Evolución a distribución pública (propuesta anterior, sustituida por ADR 0001)
El cambio de marca mantiene el applicationId. El candidato incorpora un versionCode derivado de la ejecución CI y BUILD_INFO.txt. La firma de prueba permanece solo para candidatos. La migración a firma estable, AAB, API objetivo y actualizaciones por tienda se gestiona según [GOOGLE_PLAY.md](GOOGLE_PLAY.md), con revisión de procedencia obligatoria antes de distribución pública.

## Decisión vigente: costo cero
La publicación en Google Play y el AAB para tienda quedan fuera del alcance actual. Se mantienen los controles CI y la firma de prueba; la firma permanente y la entrega de nuevas versiones no están habilitadas por esta decisión. La revisión del comportamiento de procedencia y la validación de actualizaciones siguen pendientes. Los Releases de este repositorio público son accesibles públicamente. Véase [ADR 0001](ADR/0001-COSTO-CERO.md).
