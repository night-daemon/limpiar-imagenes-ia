# Distribución y aceptación

## Estado del candidato
Android APK en modo release, con firma automática de prueba. El repositorio y sus Releases son públicos; el término histórico «privado» no constituye un control de acceso. No se contempla publicación en Google Play ni contratación de servicios de pago.

## Puertas de calidad del candidato experimental
- Formato Dart conforme al SDK fijado, Flutter analyze sin incidencias y todas las pruebas aprobadas.
- Fidelidad: dimensiones y SHA-256 del RGBA decodificado idénticos, sin tolerancia. Original intacto, sin recomprimir; limitaciones de color/HDR y formatos especiales se mantienen.
- Corpus sintético reproducible: igualdad, cambios de canal, alfa y dimensiones, entradas corruptas y truncadas; rechazo ante discrepancia.
- Límites de 24 MiB/12 MP, lectura acotada; no prometer latencia, memoria pico ni batería no medidas.
- APK no depurable en modo release, sin permisos de Internet, ubicación ni acceso global a almacenamiento; firma automática verificada y checksum SHA-256.
- Arranque e instalación sin red en emulador API 34. La aprobación de CI comprueba estos controles; no equivale a autorización de distribución de producción.

## Autorización de publicación
Por autorización expresa del propietario (2026-12-09), las únicas excepciones temporales de publicación para PR propios de @elmer-365 (ID 155704890) son #7, #8, #9 y #10. Se exige merge explícito por el propietario, asociación al commit exacto de main y pilot/smoke verdes, incluidos formato, linting, pruebas, compilación, firma, permisos y checksum. No equivalen a aprobación independiente. Los demás PR exigen autor distinto del propietario y su aprobación vigente del commit head exacto. Las excepciones históricas #2, #3, #5 y #6 no figuran en esta versión del workflow; no alteran sus ejecuciones anteriores ni reparan la publicación fallida de #4. La publicación se limita al push a main y no se modifica el ruleset ni su bypass. Revisar y retirar las excepciones al concluir #10; no extenderlas automáticamente.

## Firma, versionado y actualizaciones
Se conserva el applicationId com.onecleania.onecleania. El PR #7 incorpora un versionCode creciente basado en el número de ejecución de CI y BUILD_INFO.txt. La firma permanente y las pruebas de actualización en dispositivo se aplazan por decisión del titular. No se han generado claves de producción. Una actualización normal requiere un identificador compatible, el certificado de firma correspondiente y un versionCode adecuado. No se garantiza actualización sin reinstalar ni conservación de datos ante una reinstalación. No guardar claves, contraseñas ni archivos de firma en Git o logs. La firma estable exige custodia y respaldo.

## Límites y puertas pendientes de producción
JPEG, PNG y WebP estáticos compatibles; HEIC/HEIF, HDR y animación fuera de alcance. SynthID no verificado ni eliminado. El motor del PR #6 retira segmentos C2PA y texto PNG, en conflicto con el contrato previo de conservación de procedencia. No valida firmas de imágenes ni certifica autenticidad. Resolver ese conflicto y comprobar la conservación de procedencia antes de considerar un candidato apto para distribución pública. Las pruebas de fidelidad visual no sustituyen esa revisión.

Validación física, pruebas de actualización, rendimiento, auditoría de dependencias y licencias y política de privacidad definitiva siguen pendientes. No presentar como aprobados controles no ejecutados. Consultar [criterios de aceptación](CRITERIOS_ACEPTACION.md) y [política de seguridad](../SECURITY.md).

La distribución fuera de tiendas puede quedar sujeta a requisitos de Android y a condiciones de los servicios de alojamiento; verificar antes de ampliar el canal.
