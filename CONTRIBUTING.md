# Contribuir a oneCleanIA

## Modelo de gobernanza
El repositorio oficial admite propuestas por fork y pull request. @elmer-365 es el único propietario de código y responsable del visto bueno (VB). Las revisiones técnicas de otras personas son consultivas; no sustituyen su aprobación. Solo el propietario realiza el merge oficial. No se permite push directo a main, force push ni eliminación de main.

## Flujo
1. Crear un fork (cuando el repositorio sea público), o una rama autorizada, desde main.
2. Hacer cambios acotados y documentar los criterios de aceptación afectados.
3. Con Flutter 3.29.3, ejecutar `flutter pub get`, `bash tool/quality.sh format` y `bash tool/quality.sh check`. Instalar el pre-commit con `bash tool/install_hooks.sh`. Revisar y stagear el formato antes del PR. Añadir pruebas positivas, negativas y de regresión.
4. Abrir PR contra main. No incluir fotografías privadas, claves, secretos ni datos personales.
5. CI valida formato Dart, análisis con lints, pruebas, APK y arranque en emulador. El propietario revisa el diff y emite Approve en GitHub. Si cambia el código se requiere nuevo VB.
6. El propietario integra mediante squash merge. CI recompila main y publica el APK validado en Releases; no publica APK de PR ni de push directo sin PR.
7. Las propuestas se crean con identidad distinta de @elmer-365 para que el propietario pueda aprobarlas. GitHub no permite aprobar un PR propio.

## Activación administrativa (pendiente)
- Revisar y aceptar la licencia MIT propuesta y confirmar derechos sobre los archivos e historial; hacer auditoría de secretos antes de cambiar visibilidad.
- Publicar el repositorio cuando lo autorice el propietario. En el plan actual GitHub rechaza rulesets del repositorio privado; se requiere repo público o plan compatible.
- En Settings > Branches o Rules > Rulesets: proteger main; exigir PR, una revisión, revisión de code owners, invalidar aprobaciones obsoletas, conversaciones resueltas y checks pilot y smoke (confirmar nombres exactos en CI). Exigir rama actualizada; bloquear force push y eliminación; aplicar también a administradores sin bypass ordinario. Si el plan ofrece restricción de push, limitar a @elmer-365 sin bypass de PR. Mantener permiso de escritura limitado y sin cuentas compartidas.
- En Settings > Actions: permisos de workflow de lectura por defecto; no autorizar escritura ni secretos para PR de forks; aprobación de workflows de colaboradores externos; no habilitar que Actions apruebe PR.
- El PR #2 se abrió bajo la misma identidad del propietario antes de esta política. Requiere su revisión y merge manual explícitos como bootstrap, después de CI verde; no simular autoaprobación. Activar CODEOWNERS y protección de main antes de abrir contribuciones externas.
- La comprobación de publicación verifica el PR fusionado y su autor de merge; para contribuciones externas exige además aprobación vigente del propietario. No sustituye protección nativa de GitHub. Administradores con capacidad de modificar reglas conservan esa capacidad.

## Alcance y calidad
Aplican docs/CRITERIOS_ACEPTACION.md y docs/ALCANCE_V1.md. No se integran mecanismos de eliminación/sustitución de SynthID ni C2PA. La firma automática de prueba y la licencia de software son cuestiones diferentes.

El estándar de formato, linting y hooks locales se documenta en [Calidad de ingeniería](docs/CALIDAD_INGENIERIA.md).
