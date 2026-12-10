# Preparación de Limpiar Metadatos IA para Google Play

Estado: ARCHIVADO como referencia histórica; por decisión expresa del titular no se publicará en Google Play ni se incurre en gastos de registro. La lista de tienda no constituye un backlog activo. Véase [ADR 0001](ADR/0001-COSTO-CERO.md). Los riesgos de procedencia descritos abajo siguen vigentes independientemente del canal.

## Identidad
- Marca y nombre visible: Limpiar Metadatos IA (20 caracteres).
- Repositorio: night-daemon/limpiar-imagenes-ia, MIT.
- Categoría prevista: Fotografía. Idioma base: español.
- Identificador Android existente: com.onecleania.onecleania. No cambiarlo inadvertidamente.
- Recursos originales: branding/icon.svg, branding/feature-graphic.svg y overlay Android. El icono es vectorial, con variantes adaptativa y heredada.

## Actualizaciones y firma
El APK candidato se genera con una firma de prueba. El certificado de otro runner puede no coincidir con el instalado. Para permitir actualizaciones normales se requiere conservar el mismo applicationId y el certificado de firma (o linaje compatible), con un versionCode creciente. Se añade un versionCode de candidato basado en 1000 + GITHUB_RUN_NUMBER; no es por sí solo una garantía de actualización. No reiniciar la numeración de producción ni mezclar secuencias sin coordinar.
Antes de una primera publicación, el propietario debe decidir una clave de firma estable, separada de la clave de carga, con custodia y respaldo. No almacenar material de firma en Git ni en logs. Play App Signing gestiona la firma de las entregas de Play; la clave de carga no sustituye el certificado de firma de la app instalada. La primera transición desde una firma de prueba distinta puede necesitar desinstalar y reinstalar una vez, previo respaldo.
Google Play gestiona actualizaciones según configuración del usuario. La API Play Core de actualizaciones en la aplicación es una opción futura para instalaciones de Play; no equivale a actualización silenciosa de APK de GitHub. No introducir Internet ni REQUEST_INSTALL_PACKAGES para un autoactualizador de APK. No se configura una clave o se sube un AAB en este PR.

## Bloqueo de publicación pública
El código base del PR #6 incluye eliminación de segmentos C2PA/TEXT en privacy.dart, y la interfaz anuncia eliminación. Esto contradice el contrato anterior de preservación y las notas anteriores. Una prueba de píxeles no valida firmas ni procedencia. Antes de crear un paquete de tienda se requiere una versión con privacidad legítima y garantías de procedencia, pruebas de conservación y documentación/ficha fieles; no ocultar esa conducta ni declarar compatibilidad sin evidencia. El PR de identidad no modifica el motor ni certifica el candidato.
 
## Checklist de tienda (verificar de nuevo antes de enviar)
- [ ] Cuenta de Play Console verificada, titular, correo de soporte y datos reales.
- [ ] Revisión de alcance, permisos, dependencias, licencias y comportamiento real; no afirmar autenticidad o conservación no comprobadas.
- [ ] Migrar herramienta de compilación a una versión compatible con target/compile SDK 36 (requisito vigente para apps móviles nuevas y actualizaciones); probar Android 16 y compatibilidad física.
- [ ] Verificar compatibilidad con páginas de memoria de 16 KB de bibliotecas nativas, alineación del AAB/APK y prueba en dispositivo/emulador de 16 KB.
- [ ] Firma de producción y carga configuradas por el propietario; producir AAB firmado; pruebas de instalación y actualización N→N+1.
- [ ] Icono de ficha PNG 512×512, gráfico 1024×500 sin transparencia, al menos dos capturas reales de la versión aprobada.
- [ ] Política de privacidad pública, accesible por URL y dentro de la app; datos de contacto. Completar Data safety después de auditar la versión y SDK reales; incluso sin recopilación debe completarse.
- [ ] Clasificación de contenido, público objetivo, anuncios, acceso a app y demás declaraciones de Play Console, según corresponda.
- [ ] Pruebas internas y, si cuenta personal creada después del 13 de noviembre de 2023, prueba cerrada con al menos 12 participantes inscritos 14 días continuos; solicitar acceso a producción.
- [ ] Revisión de Play y publicación explícita por el propietario.

## Ficha propuesta para una versión aprobada
Nombre: Limpiar Metadatos IA
Descripción breve: Inspección de imágenes, privacidad fotográfica y gestión local de metadatos.
Descripción larga: Herramienta experimental de fotografía para Android. Permite seleccionar imágenes, inspeccionar su formato y estructura y consultar resultados de auditoría local. El código fuente se publica bajo licencia MIT. No certifica autenticidad ni identifica SynthID. La disponibilidad y funciones se deben confirmar con la versión enviada a revisión.
No presentar el candidato actual como certificado ni como producto disponible en Play. Capturas únicamente de la versión aprobada.

## Fuentes oficiales
- https://support.google.com/googleplay/android-developer/answer/11926878
- https://developer.android.com/google/play/app-updates
- https://developer.android.com/studio/publish/app-signing
- https://developer.android.com/guide/playcore/in-app-updates
- https://developer.android.com/guide/practices/page-sizes
- https://support.google.com/googleplay/android-developer/answer/6112435
- https://support.google.com/googleplay/android-developer/answer/9866151
- https://support.google.com/googleplay/android-developer/answer/14151465
- https://support.google.com/googleplay/android-developer/answer/9859455
- https://support.google.com/googleplay/android-developer/answer/10787469
