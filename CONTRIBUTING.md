# Contribuir a Limpiar Metadatos IA

## Modelo de gobernanza
El repositorio oficial admite propuestas por fork y pull request. @elmer-365 es el único propietario de código y responsable del visto bueno (VB). Las revisiones técnicas de otras personas son consultivas; no sustituyen su aprobación. Solo el propietario realiza el merge oficial. No se permite push directo a main, force push ni eliminación de main.

## Flujo
1. Crear un fork o una rama autorizada desde main.
2. Hacer cambios acotados y documentar los criterios de aceptación afectados.
3. Con Flutter 3.29.3, ejecutar `flutter pub get`, `bash tool/quality.sh format` y `bash tool/quality.sh check`. Instalar el pre-commit con `bash tool/install_hooks.sh`. Revisar y stagear el formato antes del PR. Añadir pruebas positivas, negativas y de regresión.
4. Abrir PR contra main. No incluir fotografías privadas, claves, secretos ni datos personales.
5. CI valida formato Dart, análisis con lints, pruebas, APK y arranque en emulador. El propietario revisa el diff y emite Approve en GitHub para PR de terceros. Si cambia el código se requiere nuevo VB.
6. El propietario integra mediante squash merge. CI recompila y valida main, sin crear Releases.
7. Como regla general, las propuestas se crean con identidad distinta de @elmer-365 para que el propietario pueda aprobarlas. GitHub no permite aprobar un PR propio.

## Distribución independiente
Las excepciones temporales de publicación #7–#10 han vencido y se retiran del flujo activo. No se crean nuevas excepciones. El workflow release.yml es manual, de solo lectura y bloquea cualquier intento de distribución mientras persistan las condiciones de aceptación pendientes. Las reglas de protección de main no cambian. Los PR propios no se consideran aprobaciones independientes.

## Controles administrativos
- Mantener el repositorio público bajo licencia MIT y revisar derechos y secretos de las contribuciones.
- En Settings > Branches o Rules > Rulesets: proteger main; exigir PR, una revisión, revisión de code owners, invalidar aprobaciones obsoletas, conversaciones resueltas y checks pilot y smoke (confirmar nombres exactos en CI). Exigir rama actualizada; bloquear force push y eliminación; aplicar también a administradores sin bypass ordinario. Si el plan ofrece restricción de push, limitar a @elmer-365 sin bypass de PR. Mantener permiso de escritura limitado y sin cuentas compartidas.
- En Settings > Actions: permisos de workflow de lectura por defecto; no autorizar escritura ni secretos para PR de forks; aprobación de workflows de colaboradores externos; no habilitar que Actions apruebe PR.
- No simular autoaprobación ni sustituir las protecciones nativas de GitHub. La futura autorización de publicación debe comprobar el commit exacto, la revisión y la aceptación del producto.

## Alcance y calidad
Aplican docs/CRITERIOS_ACEPTACION.md y docs/ALCANCE_V1.md. No se integran mecanismos de eliminación/sustitución de SynthID ni C2PA. La firma automática de prueba y la licencia de software son cuestiones diferentes.

El estándar de formato, linting y hooks locales se documenta en [Calidad de ingeniería](docs/CALIDAD_INGENIERIA.md).
