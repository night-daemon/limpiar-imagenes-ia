# Identidad visual
Color principal #087F73, fondo oscuro #075950, blanco #FFFFFF y acento #C8F27D. Símbolo: fotografía estilizada, sin logotipos de Google ni sellos de autenticidad.
 
Fuentes editables: icon.svg (512×512) y feature-graphic.svg (1024×500). El overlay Android se copia al host generado en CI. Variantes del launcher: vector base y adaptive icon API 26+.
 
Los SVG se pueden exportar a PNG mediante Inkscape:
 
```sh
inkscape branding/icon.svg --export-filename=icon-512.png --export-width=512 --export-height=512
inkscape branding/feature-graphic.svg --export-filename=feature-1024x500.png --export-width=1024 --export-height=500
```
 
Para tienda, confirmar 32-bit PNG de icono, gráfico sin alfa, tamaño y capturas reales. No usar capturas simuladas como evidencia de funciones.
