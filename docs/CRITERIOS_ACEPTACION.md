# Criterios de aceptación
## Contrato del piloto 0.1
- El original jamás se escribe. Exportar solamente una copia a un destino elegido.
- Procesar localmente; no solicitar acceso a servidor ni enviar fotografías.
- JPEG, PNG y WebP estáticos y compatibles por firma; no confiar en extensiones.
- Límite de piloto: 24 MiB / 12 MP. Rechazar, nunca reducir tamaño ni resolución.
- No recomprimir el contenido visual. La orientación especial, animación, estructuras complejas y posibles credenciales se bloquean.
- Aceptar sólo igualdad exacta del tamaño y huella SHA-256 de RGBA decodificado antes/después. Este control no sustituye una revisión de HDR, gestión de color y múltiples decodificadores.
- Conservar credenciales de procedencia y no afirmar que una imagen es auténtica por falta de credenciales. El inspector estructural no valida firmas.
- SynthID: no implementado, no verificado. No publicar resultados de eliminación ni confundir la ausencia de una señal con autenticidad.
- APK: CI verde, hash del artefacto, prueba manual en Android físico antes de etiquetar versión estable.
## Revisión
Cada cambio debe vincularse a estos criterios y aportar pruebas positivas, negativas y regresión. La revisión crítica es una perspectiva de ingeniería simulada, no una certificación independiente.
