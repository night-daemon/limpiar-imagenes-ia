# Identidad visual — Limpiar Metadatos IA
Color principal #087F73, fondo oscuro #075950, blanco #FFFFFF y acento #C8F27D. Símbolo: fotografía estilizada y código, sin logotipos de Google ni sellos de autenticidad. Eslogan: Tus imágenes, tu privacidad.
 
Fuentes editables: icon.svg (512×512) y feature-graphic.svg (1024×500). El overlay Android se copia al host generado en CI. Variantes del launcher: vector base y adaptive icon API 26+.
 
Los SVG se pueden exportar a PNG mediante Inkscape:
 
```sh
inkscape branding/icon.svg --export-filename=icon-512.png --export-width=512 --export-height=512
inkscape branding/feature-graphic.svg --export-filename=feature-1024x500.png --export-width=1024 --export-height=500
```
 
## Recursos de comunicación
Los originales SVG de esta carpeta son los recursos versionados de la identidad. Las propuestas gráficas PNG adicionales se revisan por separado; no son capturas de la aplicación. No presentan evidencia de seguridad, autenticidad ni certificación.

La decisión de costo cero archiva la publicación en Google Play. Las piezas de comunicación solo deben describir el proyecto experimental y solicitar revisión y contribuciones, sin presentar un candidato como producto certificado ni promocionar la eliminación de marcas de procedencia. Véase [política de seguridad](../SECURITY.md) y [ADR 0001](../docs/ADR/0001-COSTO-CERO.md).
