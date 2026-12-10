# Estándar de calidad de ingeniería

## Contrato
El SDK Flutter 3.29.3 fijado en Android CI determina el formateador Dart y analizador usados. No se cambia el comportamiento ni la firma. La única modificación de autorización de publicación es la excepción temporal explícita descrita a continuación. Las reglas de lint iniciales son un subconjunto explícito de las incluidas en el analizador, sin añadir dependencias. Su ampliación (incluido flutter_lints completo) requiere revisión y evidencia separadas, no silenciar avisos indiscriminadamente.

## Desarrollo local
Con Flutter 3.29.3 y Git disponibles, ejecutar desde el repositorio:

```sh
flutter pub get
bash tool/install_hooks.sh
bash tool/quality.sh format
bash tool/quality.sh check
git diff
```

El comando format normaliza lib y test. Revisar y añadir al staging los cambios antes del commit. No ejecutar dart fix --apply indiscriminadamente: puede cambiar semántica. El hook local es voluntario de instalar, verifica formato y análisis, rechaza cambios Dart sin stage y no modifica ni añade archivos. No reemplaza CI. Para desinstalar, si se configuró mediante este script, usar git config --local --unset core.hooksPath. EditorConfig fija espacios, LF y newline final; dart format es la autoridad para Dart.

## CI obligatorio
Dentro de pilot, después de resolver dependencias y antes de compilar, verificar el formato con el SDK fijado. Se imprime el diff de formato si existe y el job falla; el checkout del runner es efímero y no se escribe al repositorio. El autor corrige y presenta un nuevo commit antes de la revisión. El análisis trata los infos como fallos, y las pruebas, compilación, firma, permisos y smoke existentes permanecen. No se añade un status check al ruleset: pilot ya es obligatorio.

## Autorización temporal de publicación
Por autorización expresa del propietario (2026-12-09), las únicas excepciones temporales de publicación para PR propios de @elmer-365 (ID 155704890) son #7, #8, #9 y #10. Se exige merge explícito por el propietario, asociación al commit exacto de main y pilot/smoke verdes, incluidos formato, linting, pruebas, compilación, firma, permisos y checksum. No equivalen a aprobación independiente. Los demás PR exigen autor distinto del propietario y su aprobación vigente del commit head exacto. Las excepciones históricas #2, #3, #5 y #6 no figuran en esta versión del workflow; no alteran sus ejecuciones anteriores ni reparan la publicación fallida de #4. La publicación se limita al push a main y no se modifica el ruleset ni su bypass. Revisar y retirar las excepciones al concluir #10; no extenderlas automáticamente.

## Aceptación
- Todo Dart en lib/ y test/ debe pasar dart format sin cambios.
- flutter analyze --fatal-infos sin diagnósticos.
- Todas las pruebas existentes pasan, APK válido y smoke verde.
- El diff de normalización no incluye cambios de comportamiento; revisar las modificaciones y los resultados CI.
- La publicación continúa sujeta a la política vigente de autorización. No se hace auto-commit tras la aprobación.
- Los cambios de formato se mantienen separados de funcionalidades.
- El código de scripts debe pasar bash -n (sh -n para el hook).
