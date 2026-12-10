# Alcance aprobado
Producto Android-first de privacidad personal y control de fidelidad, Producto Android-first de privacidad personal y control de fidelidad. Elimina sin pérdida C2PA (JPEG APP11 con firma jumb/c2pa, PNG caBX, WebP C2PA), chunks de texto PNG (iTXt/zTXt/tEXt) y EXIF con orientación normal, sin recomprimir píxeles. No elimina SynthID (requiere procesamiento de píxeles, fuera de alcance). El inspector no es una validación criptográfica.
## Funciones
- Seleccionar JPEG, PNG y WebP estáticos compatibles; inspección local y exportación conservadora cuando corresponda.
- Conservar originales; verificar igualdad de resolución y píxeles decodificados para operaciones existentes.
- Auditoría de lotes solo lectura y vista ampliable.
- Manejar fallos, cancelación y límites de recursos. La lectura limitada se comprueba sobre los bytes recibidos.
- Pruebas automatizadas, arranque sin red en emulador Android, control de permisos de la versión release y publicación de candidatos.
## Exclusiones y pendientes
- SynthID: no se implementa su eliminación (requiere regeneración de píxeles). C2PA: se elimina el contenedor, no se sustituye ni se valida criptográficamente. No se afirma autenticidad por ausencia de credenciales. El inspector no es una validación criptográfica.
- HEIC/HEIF, HDR y animación: no admitidos en esta versión; no se promete soporte.
- Distribución privada con firma automática de prueba, sin secretos del propietario. Se difieren validación física y mediciones por decisión del propietario; no equivalen a pruebas aprobadas. Auditoría de dependencias y licencias pendiente de evidencia.
- Las pruebas de arranque no equivalen a pruebas completas de proveedores de documentos ni de exportación en dispositivos físicos.
