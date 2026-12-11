# Primeros pasos para contribuir

¡Gracias por tu interés en Limpiar Metadatos IA! Este es un proyecto experimental de código abierto bajo licencia MIT. Su objetivo es ayudar a las personas a conocer la información que contienen sus imágenes y proteger la privacidad sin perder calidad visual ni alterar el original. No necesitas ser especialista ni tener permisos de escritura para contribuir.

## 1. Elige una contribución

- Consulta [tareas iniciales](https://github.com/night-daemon/limpiar-metadatos-ia/issues?q=is%3Aissue+is%3Aopen+label%3A%22good+first+issue%22) o [tareas abiertas](https://github.com/night-daemon/limpiar-metadatos-ia/issues?q=is%3Aissue+is%3Aopen+label%3A%22help+wanted%22).
- Comenta en el issue qué te gustaría abordar para evitar trabajo duplicado. Puedes aportar documentación, pruebas, accesibilidad o revisión técnica.
- Para ideas y preguntas, utiliza Discussions cuando esté habilitado; para problemas reproducibles y tareas concretas, utiliza Issues.

## 2. Prepara tu entorno

Git, Flutter 3.29.3 (Dart 3.7.2), un editor de tu preferencia y Bash (Git Bash en Windows). JDK 17 y Android SDK son necesarios para las pruebas Android, no para contribuciones exclusivamente documentales. No se requieren cuentas de pago, claves de firma ni acceso a secretos.

Crea un fork en GitHub y clónalo en tu equipo. Desde su rama main crea una rama descriptiva para tu tarea.

## 3. Conoce el repositorio

| Ruta | Propósito |
| --- | --- |
| lib/main.dart | Interfaz Flutter |
| lib/core/ | Inspección, límites de recursos y lógica de imágenes |
| test/ | Pruebas automatizadas |
| docs/ | Alcance, calidad y criterios de aceptación |
| tool/ | Scripts de calidad local |
| .github/ | Flujos CI y gobernanza |

## 4. Valida tu cambio

Para contribuciones Dart, ejecuta desde el repositorio con el SDK fijado:

```bash
flutter pub get
bash tool/quality.sh format
bash tool/quality.sh check
git diff
```

Puedes instalar el hook local descrito en [Calidad de ingeniería](CALIDAD_INGENIERIA.md). No actualices el SDK ni las dependencias como parte de un cambio no relacionado. No alteres el lockfile sin justificación. Los fallos de infraestructura deben documentarse; no omitas pruebas ni desactives controles para que CI pase.

## 5. Envía tu Pull Request

- Haz cambios pequeños y relacionados con un issue.
- Describe el problema, el cambio y las pruebas ejecutadas. Referencia el número del issue.
- Abre el PR desde tu fork hacia main. Los checks pilot y smoke y la revisión del mantenedor son parte del proceso; no necesitas permisos administrativos.
- El mantenedor revisa y decide la integración. Una contribución no implica autorización de distribución.

## Límites y seguridad

Utiliza exclusivamente datos de prueba sintéticos o materiales autorizados sin datos personales. No publiques fotografías privadas, credenciales ni claves. El estado experimental actual incluye un conflicto con la conservación de credenciales de procedencia ([issue #13](https://github.com/night-daemon/limpiar-metadatos-ia/issues/13)); la prioridad es resolverlo, no implementar evasión o eliminación de marcas de procedencia. No se certifica autenticidad ni se verifica SynthID. La validación de CI no equivale a aprobación de una versión para distribución.

Consulta [CONTRIBUTING.md](../CONTRIBUTING.md), [SECURITY.md](../SECURITY.md) y [Distribución y aceptación](PRODUCCION.md) para las reglas completas.
