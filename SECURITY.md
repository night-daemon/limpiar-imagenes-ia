# Política de seguridad — Limpiar Metadatos IA

## Estado
Proyecto experimental. No se garantiza una versión de producción ni soporte de versiones históricas. No introducir fotografías reales de terceros, credenciales, claves privadas, archivos de firma o datos personales en issues, PR, logs o repositorio.

## Reporte responsable
Utiliza el canal privado de GitHub Security Advisories si está habilitado. Si no está disponible, solicita un canal privado al mantenedor mediante un issue sin detalles explotables ni información sensible. Incluye versión, commit, descripción e instrucciones reproducibles con datos sintéticos cuando corresponda. No publicar secretos ni muestras privadas.

## Manejo de secretos
Si se expone una credencial, revocarla o rotarla según su tipo; eliminarla de un commit posterior no basta. Notificar al titular. Para claves de firma de aplicaciones, evaluar el impacto en continuidad de identidad antes de cualquier sustitución. No subir claves al repositorio ni compartirlas por chat. Los patrones de .gitignore son una medida preventiva, no un escáner de secretos.

## Mantenimiento
Dependabot propone actualizaciones de Dart y GitHub Actions; cada PR requiere revisión, pruebas y las reglas de gobernanza vigentes. Confirmar disponibilidad de secret scanning, push protection y alertas en Settings. No se garantiza que detecten todos los secretos o vulnerabilidades. Las pruebas de fidelidad visual no certifican procedencia, autenticidad ni firmas de imágenes.
