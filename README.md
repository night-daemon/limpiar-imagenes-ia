# Limpiar Metadatos IA
Aplicación de privacidad fotográfica de máxima fidelidad. Android primero, núcleo Dart reutilizable.

## Candidato v0.9
Selección de JPEG, PNG o WebP; inspección local; retiro conservador de EXIF en archivos simples; comparación y exportación de copia tras igualdad exacta de dimensiones y píxeles decodificados. Se conservan perfiles ICC y datos visuales; no se recomprime. No se modifica el original. El candidato actual es experimental: el motor incorporado en el PR #6 también retira segmentos C2PA y texto PNG. La conservación de procedencia y estructuras especiales requiere revisión antes de una distribución pública. No certifica autenticidad ni verifica SynthID. Consultar el bloqueo de publicación en [Decisiones de distribución y seguridad](docs/ADR/0001-COSTO-CERO.md).

Auditoría de hasta 20 imágenes en modo solo lectura, vista ampliable y cierre de sesión local. No se promete borrado seguro de cachés del sistema.

## Estrategia de distribución
Por decisión del titular, el proyecto utiliza herramientas gratuitas y no realizará publicación en Google Play. No se autoriza un gasto sin nueva decisión expresa. La disponibilidad de candidatos históricos en un repositorio público no implica distribución privada ni certificación para producción. Véase [política de seguridad](SECURITY.md).

## APK
[Android CI](https://github.com/night-daemon/limpiar-imagenes-ia/actions/workflows/android.yml): abrir una ejecución exitosa y descargar el artefacto **oneCleanIA-private** (nueva CI). Descomprimir e instalar app-release.apk en Android. Comparar SHA256SUMS.txt antes de instalar. Modo release con firma automática de prueba, no firma comercial. BUILD_INFO.txt identifica el commit y el versionCode de candidatos generados con la nueva CI. Los candidatos anteriores siguen disponibles como APK debug.

Las compilaciones de PR integrados por el propietario y aprobadas por CI pueden publicarse como pre-releases en [Releases](https://github.com/night-daemon/limpiar-imagenes-ia/releases). No se requieren secretos ni clave del propietario para distribución privada. Si cambia el certificado, se necesita reinstalar; respaldar datos. Validación física y rendimiento no certificados; véase [docs/PRODUCCION.md](docs/PRODUCCION.md).

## Identidad
![Identidad visual de Limpiar Metadatos IA](branding/feature-graphic.svg)

[Recursos de identidad](branding/README.md) · [Propuesta de metadatos del repositorio](docs/IDENTIDAD_REPOSITORIO.md)

Nombre comercial: **Limpiar Metadatos IA**. Se conservan los identificadores técnicos del proyecto (`onecleania`, `com.onecleania.onecleania`) y el nombre del artefacto CI `oneCleanIA-private` por compatibilidad.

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
No subir imágenes privadas al repositorio. Véanse docs/CRITERIOS_ACEPTACION.md y docs/ESTADO.md. La CI debe aprobarse antes de considerar el candidato instalable. Repositorio público bajo licencia MIT. Consulta [CONTRIBUTING.md](CONTRIBUTING.md) para las reglas de contribución, aprobación y publicación.
