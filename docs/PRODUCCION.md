# Liberación y operación
## Candidato 0.5
Auditoría estructural por lotes (máximo 20 archivos), lectura secuencial, eliminación de referencias de imágenes de la sesión y vista ampliable. No procesa credenciales de forma destructiva. No garantiza ausencia de SynthID ni de procedencia.
## Distribución
Android CI construye y comprueba el APK de depuración. El flujo de publicación crea una pre-release privada versionada por commit tras pasar análisis y pruebas, desde main. El APK de depuración es para pruebas; no confundirlo con producción.
## Firma estable
El flujo manual Android signed release requiere los secretos ANDROID_KEYSTORE_BASE64, ANDROID_STORE_PASSWORD, ANDROID_KEY_ALIAS, ANDROID_KEY_PASSWORD y ANDROID_CERT_SHA256 (SHA-256 del certificado público sin separadores, hexadecimal). Guardarlos en el entorno protegido android-production de GitHub. No enviar contraseñas por chat ni guardar claves en Git. El almacén y su copia de seguridad deben quedar bajo control del propietario.
El flujo comprueba el certificado del APK final y genera el artefacto firmado; no publica una versión estable automáticamente. Un APK firmado con otra clave no actualiza el APK debug instalado. Usar instalación limpia y respaldar cualquier dato necesario.
## Puertas de lanzamiento
- CI verde, corpus real de imágenes, pruebas de regresión y verificación visual.
- Verificar Android en dispositivos físicos (al menos un equipo de recursos modestos y uno reciente), permisos y selección/exportación por proveedor de documentos, operación sin red, rotación, falta de almacenamiento, cancelar diálogo y archivos malformados.
- Medir memoria, tiempo y consumo energético en el dispositivo. Registrar resultados, sin estimaciones presentadas como mediciones.
- Auditoría de dependencias, permisos, licencias y firma.
- C2PA: inspección estructural, no validación criptográfica. SynthID: no verificado. HEIC/HEIF y HDR fuera de alcance mientras no haya un decodificador y pruebas fiables.
- La auditoría no constituye una certificación forense ni afirma autenticidad.
