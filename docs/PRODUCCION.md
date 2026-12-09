# Distribución privada y aceptación
## Decisión 2026-12-09
El propietario descarta firma comercial y pruebas físicas como puertas obligatorias para la distribución privada. No hay publicación en Google Play, ni se requiere configurar secretos. Android exige firmar todo APK: se usa la firma automática de prueba de la plantilla Flutter, con compilación en modo release. No es una firma de identidad comercial ni garantiza actualización sobre una instalación anterior. Si cambia el certificado será necesaria una instalación limpia; respaldar datos antes de desinstalar. No guardar claves en el repositorio.
## Puertas obligatorias para el candidato privado
- Flutter analyze sin incidencias y todas las pruebas aprobadas.
- Fidelidad: dimensiones y SHA-256 del RGBA decodificado idénticos, sin tolerancia. Original intacto, sin recomprimir; limitaciones de color/HDR y formatos especiales se mantienen.
- Corpus sintético reproducible: igualdad, cambios de canal, alfa y dimensiones, entradas corruptas y truncadas; rechazo ante discrepancia.
- Límites de 24 MiB/12 MP, lectura acotada; no prometer latencia, memoria pico ni batería no medidas.
- APK no depurable en modo release, sin permisos de Internet, ubicación ni acceso global a almacenamiento; firma automática verificada y checksum SHA-256.
- Arranque e instalación sin red en emulador API 34. Publicación privada en GitHub Releases tras aprobar CI.
## Riesgo residual aceptado
Prueba física y mediciones de rendimiento se difieren; las pruebas sintéticas no certifican compatibilidad, consumo ni velocidad en dispositivos reales. Auditoría de dependencias y licencias se mantiene separada; no afirmar certificación de seguridad integral. Una distribución comercial exigiría firma estable bajo custodia del propietario y validación física.
## Alcance
JPEG, PNG y WebP estáticos compatibles. HEIC/HEIF, HDR y animación fuera de alcance. SynthID y eliminación/sustitución de C2PA excluidos; se preservan protecciones existentes. No certifica autenticidad.
