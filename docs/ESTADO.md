# Estado del proyecto
Reconstrucción del piloto tras no recuperar el ZIP anterior. Flutter/Dart compartido; núcleo de inspección separado de UI y evaluación de calidad. Sin backend ni GPU.
- EXIF: implementación conservadora para archivos simples con orientación normal; no elimina todos los metadatos privados.
- C2PA: detección estructural conservadora y protección del archivo. No validación criptográfica ni eliminación.
- SynthID: no implementado ni validado.
- HEIC/HEIF, HDR, archivos animados y estructuras especiales: fuera de alcance del piloto.
- CI: pendiente de resultado. APK de depuración solo para pruebas, no para producción ni Google Play.
- Pruebas físicas: pendientes.
- La orientación, transparencia y perfiles de color son requisitos. Las pruebas sintéticas no son una certificación de fidelidad de todos los formatos.
