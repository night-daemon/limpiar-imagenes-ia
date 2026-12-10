# ADR 0001 — Autonomía tecnológica y costo cero

Estado: decisión aceptada por el titular; controles de implementación pendientes de validación.
 
## Decisión
- Código fuente abierto bajo MIT, con Flutter/Dart y herramientas gratuitas.
- No publicar en Google Play ni contratar cuentas, certificados, servicios o infraestructura de pago. Cualquier excepción requiere aprobación expresa y nueva ADR.
- Separar integridad del APK, identidad del firmante, autorización de publicación y procedencia de imágenes. Ninguna sustituye a las demás.
- Mantener identificadores Android estables. La firma permanente es una propuesta futura bajo custodia del titular, no una capacidad implementada.
- GitHub es el alojamiento de código actual. Los artefactos y Releases en un repositorio público no deben describirse como privados. No se promete distribución ilimitada sin revisar requisitos de Android, cuotas y condiciones vigentes.
- Dependabot propone actualizaciones revisables; no se autoriza merge automático. Proteger secretos y archivos de firma, aplicar mínimo privilegio y documentar incidentes.
 
## Puertas de aceptación
Antes de una versión apta para distribución pública se requiere resolver el conflicto del motor actual con las garantías de procedencia; verificar conservación de credenciales, calidad, seguridad, privacidad y comportamiento en dispositivos reales. La firma de prueba y el incremento del versionCode no garantizan continuidad de identidad. Cualquier futura firma estable exige custodia, respaldo, identidad autorizada y prueba N a N+1. La eliminación de credenciales no queda aprobada por esta ADR.
 
## Consecuencias
Se archiva el plan Google Play. Se mantiene el PR #7 en borrador y no se genera material de firma ni se cambia la autorización de publicación. Las dependencias y servicios gratuitos pueden cambiar de condiciones; evaluar antes de habilitar cualquier componente facturable.
