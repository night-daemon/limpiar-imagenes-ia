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
Android CI conserva los checks pilot y smoke y verifica la estabilidad de pubspec.lock. No crea Releases. release.yml se ejecuta únicamente de forma manual, con permisos de lectura y un bloqueo explícito; no contiene pasos de publicación. Se retiran las excepciones históricas #7–#10 sin ampliar bypasses ni modificar rulesets. Una futura habilitación requiere revisión del producto, evidencia de CI del commit exacto, autorización expresa y revisión de firma; no se considera aprobada por este cambio. Los errores históricos no se reescriben.

## Firma, versionado y actualizaciones
Se conserva el applicationId com.onecleania.onecleania. El PR #7 incorpora un versionCode creciente basado en el número de ejecución de CI y BUILD_INFO.txt. La firma permanente y las pruebas de actualización en dispositivo se aplazan por decisión del titular. No se han generado claves de producción. Una actualización normal requiere un identificador compatible, el certificado de firma correspondiente y un versionCode adecuado. No se garantiza actualización sin reinstalar ni conservación de datos ante una reinstalación. No guardar claves, contraseñas ni archivos de firma en Git o logs. La firma estable exige custodia y respaldo.

## Límites y puertas pendientes de producción
JPEG, PNG y WebP estáticos compatibles; HEIC/HEIF, HDR y animación fuera de alcance. SynthID no verificado ni eliminado. El motor del PR #6 retira segmentos C2PA y texto PNG, en conflicto con el contrato previo de conservación de procedencia. No valida firmas de imágenes ni certifica autenticidad. Resolver ese conflicto y comprobar la conservación de procedencia antes de considerar un candidato apto para distribución pública. Las pruebas de fidelidad visual no sustituyen esa revisión.

Validación física, pruebas de actualización, rendimiento, auditoría de dependencias y licencias y política de privacidad definitiva siguen pendientes. No presentar como aprobados controles no ejecutados. Consultar [criterios de aceptación](CRITERIOS_ACEPTACION.md) y [política de seguridad](../SECURITY.md).

La distribución fuera de tiendas puede quedar sujeta a requisitos de Android y a condiciones de los servicios de alojamiento; verificar antes de ampliar el canal.
