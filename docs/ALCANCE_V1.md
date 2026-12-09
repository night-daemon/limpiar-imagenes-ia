# Alcance aprobado
Producto Android-first de privacidad personal y control de fidelidad, sin integración de eliminación, reemplazo o evasión de SynthID ni C2PA. No incorporar interfaces especiales orientadas a dichos mecanismos. Mantener las protecciones de procedencia existentes.
## Funciones
- Seleccionar JPEG, PNG y WebP estáticos compatibles; inspección local y exportación conservadora cuando corresponda.
- Conservar originales; verificar igualdad de resolución y píxeles decodificados para operaciones existentes.
- Auditoría de lotes solo lectura y vista ampliable.
- Manejar fallos, cancelación y límites de recursos. La lectura limitada se comprueba sobre los bytes recibidos.
- Pruebas automatizadas, arranque sin red en emulador Android, control de permisos de la versión release y publicación de candidatos.
## Exclusiones y pendientes
- SynthID y C2PA: no se implementarán sus motores de eliminación o sustitución. El inspector no es una validación criptográfica.
- HEIC/HEIF, HDR y animación: no admitidos en esta versión; no se promete soporte.
- La firma estable, la validación física, las mediciones de recursos y una auditoría de dependencias y licencias siguen siendo puertas reales de producción.
- Las pruebas de arranque no equivalen a pruebas completas de proveedores de documentos ni de exportación en dispositivos físicos.
