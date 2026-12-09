# Estado del proyecto
## Base verificada
- v0.1: Android CI #3 exitosa (commit ba0e840). APK debug publicado como artefacto.
## Candidato 0.5
- EXIF: implementación conservadora para archivos simples con orientación normal; no elimina todos los metadatos privados.
- Auditoría estructural por lotes, vista ampliable y cierre de sesión: código y pruebas añadidos; pendientes de CI y prueba física.
- C2PA: detección estructural conservadora y protección del archivo. No validación criptográfica ni eliminación.
- SynthID: no verificado ni eliminado.
- HEIC/HEIF, HDR, archivos animados y estructuras especiales: fuera de alcance.
- CI/CD: publicación de pre-release debug tras CI verde en main; firma de producción separada, requiere secretos seguros del propietario.
- Pruebas físicas, rendimiento, validación criptográfica y auditoría de seguridad: pendientes.
- No declarar versión estable hasta superar las puertas de docs/PRODUCCION.md.
