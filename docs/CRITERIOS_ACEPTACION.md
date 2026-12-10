# Criterios de aceptación
## Contrato del producto (alcance v1 revisado)
- El original jamás se escribe. Exportar solamente una copia a un destino elegido.
- Procesar localmente; no solicitar acceso a servidor ni enviar fotografías.
- JPEG, PNG y WebP estáticos y compatibles por firma; no confiar en extensiones.
- Límite de operación: 24 MiB / 12 MP. Rechazar, nunca reducir tamaño ni resolución.
- No recomprimir el contenido visual. La orientación especial, animación y estructuras complejas se bloquean. Las credenciales C2PA (APP11 con firma jumb/c2pa, caBX, chunk C2PA) y los chunks de texto PNG se eliminan sin tocar píxeles; los APP11 desconocidos se marcan complex y no se tocan.
- Aceptar sólo igualdad exacta del tamaño y huella SHA-256 de RGBA decodificado antes/después. Este control no sustituye una revisión de HDR, gestión de color y múltiples decodificadores.
- Eliminar credenciales de procedencia C2PA y chunks de texto; no afirmar que una imagen es auténtica por falta de credenciales. El inspector estructural no valida firmas.
- SynthID: excluido del alcance (no se elimina). C2PA: se elimina el contenedor, no se sustituye. No publicar resultados de eliminación de SynthID ni confundir la ausencia de una señal con autenticidad.
- APK privado: CI verde, hash del artefacto, firma automática verificada y arranque sin red en emulador. No requiere clave del propietario.
- Para publicar candidatos: lectura acotada, pruebas de regresión y arranque sin red en emulador.
- APK privado en modo release no depurable, sin permisos de red, ubicación ni gestión global de almacenamiento; comparación exacta de RGBA en corpus sintético. Validación física y mediciones se difieren por decisión del propietario; no se consideran aprobadas. Auditoría según PRODUCCION.md.
## Revisión
Cada cambio debe vincularse a estos criterios y aportar pruebas positivas, negativas y regresión. La revisión crítica es una perspectiva de ingeniería simulada, no una certificación independiente.
