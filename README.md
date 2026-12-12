# Limpiar Metadatos IA
Aplicación de privacidad fotográfica de máxima fidelidad. Android primero, núcleo Dart reutilizable.

## Candidato v0.9
Selección de JPEG, PNG o WebP; inspección local; retiro conservador de EXIF en archivos simples; comparación y exportación de copia tras igualdad exacta de dimensiones y píxeles decodificados. Se conservan perfiles ICC y datos visuales; no se recomprime. No se modifica el original. El candidato actual es experimental: el motor incorporado en el PR #6 también retira segmentos C2PA y texto PNG. La conservación de procedencia y estructuras especiales requiere revisión antes de una distribución pública. No certifica autenticidad ni verifica SynthID. Consultar el bloqueo de publicación en [Distribución y aceptación](docs/PRODUCCION.md).

Auditoría de hasta 20 imágenes en modo solo lectura, vista ampliable y cierre de sesión local. No se promete borrado seguro de cachés del sistema.

## Distribución
Proyecto de código abierto bajo licencia MIT. Google Play queda fuera del alcance actual. Los candidatos históricos son públicos y experimentales; no se consideran versiones de producción. Véase [distribución y aceptación](docs/PRODUCCION.md) y [seguridad](SECURITY.md).

## APK
[Android CI](https://github.com/night-daemon/limpiar-metadatos-ia/actions/workflows/android.yml): abrir una ejecución exitosa y descargar el artefacto **oneCleanIA-private** (nueva CI). Descomprimir e instalar app-release.apk en Android. Comparar SHA256SUMS.txt antes de instalar. Modo release con firma automática de prueba, no firma comercial. BUILD_INFO.txt identifica el commit y el versionCode de candidatos generados con la nueva CI. Los candidatos anteriores siguen disponibles como APK debug.

Las compilaciones de PR integrados por el propietario y aprobadas por CI pueden publicarse como pre-releases en [Releases](https://github.com/night-daemon/limpiar-metadatos-ia/releases). La firma de prueba no requiere claves del propietario; no equivale a firma permanente. Si cambia el certificado, se necesita reinstalar; respaldar datos. Validación física y rendimiento no certificados; véase [docs/PRODUCCION.md](docs/PRODUCCION.md).

## Identidad
![Identidad visual de Limpiar Metadatos IA](branding/feature-graphic.svg)

[Recursos de identidad](branding/README.md)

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

## Preguntas frecuentes sobre metadatos (FAQ)

- **¿Qué son los metadatos EXIF, la ubicación y la fecha?**  
  Son datos incrustados dentro del archivo de imagen (por ejemplo, `EXIF: modelo = Cámara Ficticia X1`, `fecha = 2026-01-15 10:30`, `GPS = 19.4326, -99.1332`). Pueden revelar dónde, cuándo y con qué dispositivo se tomó una foto, por lo que afectan a la **privacidad**.
- **¿Qué son los perfiles de color (ICC)?**  
  Información técnica (`ICC`) que indica cómo interpretar los colores de la imagen para que se vea fielmente en distintas pantallas. No identifican a la persona ni el lugar, y se conservan para mantener la calidad visual.
- **¿Qué son las credenciales de procedencia (por ejemplo, C2PA)?**  
  Son marcas o manifiestos pensados para describir el origen o historial de edición de un archivo (**autenticidad**). A diferencia de EXIF, no buscan describir datos personales de cámara, aunque algunos flujos experimentales pueden retirarlos junto con otros segmentos.
- **¿El inspector valida firmas o detecta SynthID?**  
  No. El inspector funciona en modo **solo lectura estructural**: muestra qué bloques o etiquetas están presentes en el archivo, pero **no valida firmas criptográficas** ni identifica marcas de agua invisibles como **SynthID**.
- **¿Qué garantías y límites tiene la limpieza?**  
  La herramienta busca retirar metadatos comunes sin recomprimir ni alterar el archivo original, pero **no promete eliminación universal** de todo rastro en cualquier formato ni certifica autenticidad. Tampoco borra copias previas en cachés del sistema o servicios externos.
