# Estado del proyecto
## Base verificada
- v0.1: Android CI #3 exitosa (commit ba0e840). APK debug publicado como artefacto.
## Candidato 0.5
- EXIF: implementación conservadora para archivos simples con orientación normal; no elimina todos los metadatos privados.
- Auditoría estructural por lotes, vista ampliable y cierre de sesión: código y pruebas añadidos; pendientes de CI y prueba física.
- C2PA: detección estructural y eliminación del contenedor (APP11 con firma jumb/c2pa, caBX, chunk C2PA). No validación criptográfica ni sustitución.
- SynthID: no verificado ni eliminado.
- HEIC/HEIF, HDR, archivos animados y estructuras especiales: fuera de alcance.
- CI/CD: publicación de pre-release debug tras CI verde en main; firma de producción separada, requiere secretos seguros del propietario.
- Pruebas físicas, rendimiento, validación criptográfica y auditoría de seguridad: pendientes.
- No declarar versión estable hasta superar las puertas de docs/PRODUCCION.md.

## Candidato 0.9
- v0.5: CI #4 aprobada (16 pruebas), PR #1 fusionado en main; APK disponible.
- Nuevo alcance acordado: eliminación sin pérdida de C2PA (APP11 con firma jumb/c2pa, caBX, chunk C2PA), chunks de texto PNG y EXIF con orientación normal. SynthID no se elimina. Véase ALCANCE_V1.md.
- Lectura acotada sobre flujo de bytes y pruebas de regresión, interfaz y arranque sin red en emulador añadidos. CI pendiente.
- La publicación de candidatos exige arranque exitoso en emulador. La firma comprueba permisos del APK release y certificado; todavía requiere ejecución con secretos del propietario.
- No se ha certificado Android físico, HEIC/HEIF, auditoría integral ni rendimiento.

## Decisión de distribución privada (2026-12-09)
- CI #8, commit fb345cc: 30 pruebas Flutter aprobadas, análisis sin incidencias y APK debug compilado. Emulador pendiente al comprobar.
- Se elimina el flujo de firma manual en esta rama. Nueva CI construye en modo release con firma automática de prueba, verifica manifiesto, firma y checksum; ejecución pendiente.
- Se retiran firma comercial y validación física como puertas de distribución privada; riesgo de reinstalación entre versiones y rendimiento físico no medido. Auditoría de dependencias pendiente.

## Separación de CI y distribución (2026-12-10)
- PR de dependencias #8–#11 fusionados. La ejecución main 48711544155 completó pilot y smoke; prerelease falló por ausencia de aprobación formal. Otras dos ejecuciones main fallaron por HTTP 429 de Maven.
- Cambio propuesto: CI sin publicación automática, control de lockfile y flujo manual de distribución bloqueado. La validación del cambio requiere CI verde. No se modifican el motor ni las reglas de protección; procedencia y firma siguen pendientes.
