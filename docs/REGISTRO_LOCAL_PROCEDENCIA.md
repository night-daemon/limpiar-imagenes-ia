# Registro local de procedencia (SHA-256)

## Alcance
Componente Dart de lectura que registra una declaración de origen proporcionada por el usuario y consulta si un archivo tiene exactamente la misma huella SHA-256. No es un detector SynthID, no identifica contenido generado por IA y no valida credenciales C2PA. Una coincidencia solo acredita coincidencia de huella con una declaración local, no su veracidad. Un archivo desconocido no permite concluir que carezca de marcas ni que sea auténtico.

## Contrato
- Sin API, red, dependencias nuevas ni modificación de archivos o píxeles.
- Registro en memoria durante la vida de la instancia; sin persistencia ni exportación de datos.
- Estados: registered / unknown. La fuente es una declaración del usuario, no una inferencia.
- Registrar nuevamente la misma huella sustituye la declaración.
- forget y clear permiten eliminar registros.
- Rechaza registros vacíos y etiquetas vacías o mayores de 120 unidades UTF-16.
- Se reutiliza crypto, ya presente en pubspec.yaml.
- No se integra aún en pantallas ni en el flujo de procesamiento; módulo reutilizable y pruebas solamente.
- No se implementa localización, eliminación ni neutralización de marcas.

## Aceptación
Pruebas de vector SHA-256 conocido, coincidencia, desconocido, bytes diferentes, no mutación, reemplazo, validación, borrado y aislamiento entre instancias. Deben aprobarse en Flutter CI junto con las pruebas existentes. No declarar validación hasta verificar la ejecución del PR.

La distribución del APK y la integración en main se mantienen sujetas al ruleset y al visto bueno del propietario. No se modifica el workflow de publicación.
