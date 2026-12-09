# oneCleanIA
Aplicación de privacidad fotográfica de máxima fidelidad. Android primero, núcleo Dart reutilizable.

## Candidato v0.9
Selección de JPEG, PNG o WebP; inspección local; retiro conservador de EXIF en archivos simples; comparación y exportación de copia tras igualdad exacta de dimensiones y píxeles decodificados. Se conservan perfiles ICC y datos visuales; no se recomprime. No se modifica el original. Se bloquean imágenes con posibles credenciales, orientación especial, animaciones y estructuras ambiguas. No es una limpieza de todos los metadatos. No elimina ni verifica SynthID. C2PA: inspección de contenedores, no validación de firma ni eliminación.

Auditoría de hasta 20 imágenes en modo solo lectura, vista ampliable y cierre de sesión local. No se promete borrado seguro de cachés del sistema.

## APK
[Android CI](https://github.com/night-daemon/limpiar-imagenes-ia/actions/workflows/android.yml): abrir una ejecución exitosa y descargar el artefacto **oneCleanIA-private** (nueva CI). Descomprimir e instalar app-release.apk en Android. Comparar SHA256SUMS.txt antes de instalar. Modo release con firma automática de prueba, no firma comercial. Los candidatos anteriores siguen disponibles como APK debug.

Las compilaciones de PR integrados por el propietario y aprobadas por CI pueden publicarse como pre-releases en [Releases](https://github.com/night-daemon/limpiar-imagenes-ia/releases). No se requieren secretos ni clave del propietario para distribución privada. Si cambia el certificado, se necesita reinstalar; respaldar datos. Validación física y rendimiento no certificados; véase [docs/PRODUCCION.md](docs/PRODUCCION.md).

## Desarrollo
Flutter 3.29.3, JDK 17 y Android SDK. Generar host Android desde la plantilla fijada:
```bash
flutter create --no-pub --platforms=android --project-name onecleania --org com.onecleania /tmp/onecleania
cp -R /tmp/onecleania/android .
flutter pub get
flutter analyze
flutter test
flutter build apk --release
```
No subir imágenes privadas al repositorio. Véanse docs/CRITERIOS_ACEPTACION.md y docs/ESTADO.md. La CI debe aprobarse antes de considerar el candidato instalable. Licencia MIT propuesta para revisión del propietario; repositorio aún privado. Consulta [CONTRIBUTING.md](CONTRIBUTING.md) para las reglas de contribución, aprobación y publicación.
