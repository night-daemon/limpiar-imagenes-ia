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

## Candidato 0.9
- v0.5: CI #4 aprobada (16 pruebas), PR #1 fusionado en main; APK disponible.
- Nuevo alcance acordado: sin motores de eliminación/reemplazo de SynthID y C2PA. Véase ALCANCE_V1.md.
- Lectura acotada sobre flujo de bytes y pruebas de regresión, interfaz y arranque sin red en emulador añadidos. CI pendiente.
- La publicación de candidatos exige arranque exitoso en emulador. La firma comprueba permisos del APK release y certificado; todavía requiere ejecución con secretos del propietario.
- No se ha certificado Android físico, HEIC/HEIF, auditoría integral ni rendimiento.

## Decisión de distribución privada (2026-12-09)
- CI #8, commit fb345cc: 30 pruebas Flutter aprobadas, análisis sin incidencias y APK debug compilado. Emulador pendiente al comprobar.
- Se elimina el flujo de firma manual en esta rama. Nueva CI construye en modo release con firma automática de prueba, verifica manifiesto, firma y checksum; ejecución pendiente.
- Se retiran firma comercial y validación física como puertas de distribución privada; riesgo de reinstalación entre versiones y rendimiento físico no medido. Auditoría de dependencias pendiente.
