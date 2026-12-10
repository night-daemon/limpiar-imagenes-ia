# Estándar de calidad de ingeniería

## Contrato
El SDK Flutter 3.29.3 fijado en Android CI determina el formateador Dart y analizador usados. No se cambia el comportamiento, la autorización, la firma ni el pipeline de publicación. Las reglas de lint iniciales son un subconjunto explícito de las incluidas en el analizador, sin añadir dependencias. Su ampliación (incluido flutter_lints completo) requiere revisión y evidencia separadas, no silenciar avisos indiscriminadamente.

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

## Aceptación
- Todo Dart en lib/ y test/ debe pasar dart format sin cambios.
- flutter analyze --fatal-infos sin diagnósticos.
- Todas las pruebas existentes pasan, APK válido y smoke verde.
- El diff de normalización no incluye cambios de comportamiento; revisar las modificaciones y los resultados CI.
- La publicación continúa sujeta a la política vigente de autorización. No se hace auto-commit tras la aprobación.
- Los cambios de formato se mantienen separados de funcionalidades.
- El código de scripts debe pasar bash -n (sh -n para el hook).
