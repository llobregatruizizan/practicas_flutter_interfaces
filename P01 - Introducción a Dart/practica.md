# P01 - Introducción a Dart

# 1. Instalación y configuración del entorno

Para realizar esta práctica he utilizado Windows 11 y Visual Studio Code, con las extensiones de Flutter y Dart.

Las versiones instaladas son:

- Flutter: 3.47.8.
- Dart: 3.13.7.

# Problemas encontrados

Inicialmente, Visual Studio Code no encontraba el SDK de Dart y la terminal no reconocía los comandos de Flutter ni de Dart.

Para solucionarlo, añadí la carpeta bin de Flutter a la variable de entorno PATH de Windows. (Con ayuda de IA obviamente)

Después, detecté que el SDK de Dart estaba incompleto. Eliminé la carpeta cache de Flutter y ejecuté flutter doctor para descargar y regenerar los archivos necesarios. (Con ayuda de IA también)

Finalmente, comprobé la instalación mediante dart --version.

# 2. Tutorial

# Lección 1

En esta primera lección he creado un proyecto de consola en Dart llamado cli dentro de la carpeta dartpedia.

He ejecutado el proyecto mediante el comando dart run y posteriormente he modificado el archivo bin/cli.dart para mostrar el mensaje "Hello, Dart!".

He aprendido que la función main es el punto de entrada de un programa de Dart y que la función print permite mostrar información por consola.



# Lección 2

En esta lección he añadido interactividad a la aplicación mediante tres comandos:

- `version`: muestra la versión de la aplicación.
- `help`: muestra los comandos disponibles.
- `search`: permite buscar un artículo de forma simulada.

He utilizado estructuras condicionales para identificar los argumentos recibidos por la función main y he creado las funciones printUsage y searchWikipedia.

También he utilizado la librería dart:io para permitir que el usuario introduzca datos por teclado

Durante esta lección he trabajado con constantes, listas, interpolación de cadenas y control de valores nulos.

# Problemas encontrados

Al intentar ejecutar el programa mediante dart run version, Dart interpretaba version como el nombre de un archivo o paquete.

Para solucionarlo, he indicado explícitamente el archivo que quiero ejecutar mediante el comando dart run bin/cli.dart version. (Con ayuda de IA)

# Lección 3

En esta lección he sustituido la búsqueda simulada de artículos por una búsqueda real utilizando la API de Wikipedia.

Primero he añadido la dependencia http al archivo ejecutado el comando dart pub get.

Después he creado la función getWikipediaArticle, encargada de realizar una petición HTTP y devolver el contenido de la respuesta.

He modificado la función searchWikipedia para utilizar programación asíncrona.

También he añadido una validación para evitar realizar búsquedas cuando el usuario no introduce ningún título.

Por último, he cambiado el comando search por wikipedia y he comprobado el funcionamiento.


# Lección 4

En esta lección he reorganizado la estructura del proyecto.

He creado un nuevo paquete llamado command_runner.

Dentro del paquete he implementado la clase CommandRunner, que recibe los argumentos de la aplicación.

También he utilizado export para exponer la clase a otros paquetes.

Posteriormente, he añadido command_runner como dependencia local.

He simplificado el archivo cli.dart para delegar la gestión de los argumentos en la nueva clase.

La funcionalidad de búsqueda en Wikipedia ha sido eliminada.

# Lección 5

En esta lección he trabajado con la programación orientada a objetos.

He creado un archivo llamado arguments.dart dentro del paquete command_runner.

En este archivo he definido la enumeración OptionType, que permite distinguir entre flags y opciones que reciben valores.

También he creado la clase Option, encargada de representar las características de una opción de la aplicación.

He utilizado constructores con parámetros nombrados, atributos final, parámetros opcionales y un getter para generar los mensajes de ayuda.

Posteriormente, he creado la clase ArgResults para almacenar y consultar los argumentos procesados por la aplicación mediante un Map.

He exportado las nuevas clases desde command_runner.dart para poder utilizarlas en el proyecto cli.

Finalmente, he modificado el método main para crear un objeto Option y comprobar el funcionamiento de sus atributos y del getter usage.

### Lección 6

En esta lección he trabajado con la herencia y las clases abstractas en Dart.

He creado la clase abstracta CliElement para establecer las características comunes de las opciones y los comandos.

Posteriormente, he modificado la clase Option para que herede de CliElement y he creado la clase abstracta Command.

También he modificado ArgResults para almacenar objetos de tipo Command en lugar de cadenas de texto.

He ampliado la clase CommandRunner para permitir el registro, identificación y ejecución de comandos mediante un Map.

Después, he creado el archivo help_command.dart, que contiene la clase HelpCommand. Esta clase hereda de Command y permite mostrar información sobre el uso de la aplicación.

Finalmente, he modificado cli.dart para registrar HelpCommand y comprobar su funcionamiento desde la terminal.

# Lección 7

En esta lección he implementado la gestión de errores y excepciones de la aplicación.

He creado un archivo llamado exceptions.dart, en el que he definido una excepción personalizada llamada ArgumentException que hereda de FormatException.

Posteriormente, he modificado la clase CommandRunner para incorporar un bloque try/catch y una función onError.

También he ampliado el método parse para validar los argumentos introducidos por el usuario.

Las validaciones implementadas permiten detectar:

- Comandos inexistentes.
- Introducción de varios comandos.
- Opciones desconocidas.
- Opciones que requieren un valor.
- Exceso de argumentos posicionales.

Además, he solucionado el error que se producía al ejecutar la aplicación sin argumentos.

Finalmente, he modificado cli.dart para gestionar las excepciones y mostrar mensajes de error comprensibles por consola.


# Lección 8

En esta lección he trabajado con enumeraciones avanzadas y extensiones en Dart.

He creado un archivo llamado console.dart dentro del paquete command_runner.

En este archivo he definido la enumeración ConsoleColor, que contiene diferentes colores representados mediante valores RGB.

También he implementado métodos para modificar el color del texto y del fondo de la terminal mediante secuencias ANSI.

Posteriormente, he creado la extensión TextRenderUtils sobre el tipo String, añadiendo funcionalidades para colorear textos y dividir cadenas largas en varias líneas.

He exportado console.dart desde command_runner.dart para poder utilizar sus funcionalidades desde otros archivos.

Finalmente, he modificado el archivo command_runner_example.dart y he creado la clase PrettyEcho, que hereda de Command y permite mostrar palabras alternando diferentes colores.

He comprobado su funcionamiento ejecutando distintas frases desde la terminal.


# Lección 9

En esta lección he mejorado la presentación y el funcionamiento de la aplicación de consola.

He modificado la clase HelpCommand para mostrar información más detallada sobre los comandos y sus opciones.

He utilizado StringBuffer para construir cadenas de texto de forma eficiente.

También he implementado el funcionamiento de la flag verbose y de la opción command, permitiendo consultar información general o específica de un comando.

Posteriormente, he añadido el callback onOutput a la clase CommandRunner para personalizar la gestión de los resultados.

He modificado el método run para utilizar este callback cuando esté disponible.

Finalmente, he actualizado cli.dart para utilizar la función write desarrollada en la lección anterior y mostrar los mensajes de error en rojo.

He comprobado el funcionamiento mediante diferentes combinaciones de comandos y argumentos.


# Lección 10

En esta lección he trabajado con el tratamiento de datos JSON.

He creado un nuevo paquete llamado wikipedia.

También he configurado un workspace para gestionar conjuntamente los paquetes cli, command_runner y wikipedia.

Dentro del nuevo paquete he creado las siguientes clases:

- TitlesSet
- Summary
- Article
- SearchResult
- SearchResults

He utilizado constructores factory y métodos fromJson para transformar datos JSON en objetos.

También he utilizado pattern matching para comprobar la estructura y los tipos de los datos recibidos.

Finalmente, he creado un archivo de ejemplo.

# Lección 11

En esta lección he trabajado con las pruebas unitarias en Dart.

He comprobado que el paquete test está incluido dentro de las dependencias de desarrollo del proyecto wikipedia.

He creado una carpeta llamada test_data que contiene tres archivos JSON con datos de prueba.

También he creado el archivo model_test.dart.

He utilizado la función group para organizar las pruebas, test para definirlas y expect para comprobar los resultados obtenidos.

Finalmente, he ejecutado el comando dart test para verificar que las tres pruebas funcionan.

# Lección 12

En esta lección he trabajado con peticiones HTTP y la integración de una API externa.

He añadido la dependencia http al paquete wikipedia.

Posteriormente, he creado una carpeta llamada api dentro de lib/src, con los siguientes archivos:

- summary.dart.
- search.dart.
- get_article.dart.

He utilizado Uri.https para construir las URLs y añadir parámetros a las peticiones.

También he implementado la comprobación de los códigos de respuesta HTTP y la gestión de errores mediante HttpException.

He utilizado bloques try/finally para garantizar el cierre del cliente HTTP.

Las respuestas JSON se transforman en objetos utilizando los modelos desarrollados en las lecciones anteriores.

Finalmente, he exportado las nuevas funciones desde wikipedia.dart.


