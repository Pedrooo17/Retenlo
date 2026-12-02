# language: es
@US03 @EP01 @AT-05 @AT-06
Característica: Progreso de generación y validación de archivos
  Como estudiante universitario
  Quiero ver el avance de la generación y un mensaje claro si mi archivo no se puede procesar
  Para saber si debo esperar o cambiar el archivo

  @AT-05
  Escenario: Avance de la generación
    Dado que Valeria subió un PDF válido
    Cuando Retenlo está generando el set
    Entonces se muestra una barra de progreso con el texto "Generando tus flashcards..." hasta que el set esté listo

  @AT-06
  Escenario: Archivo no admitido
    Dado que Valeria intenta subir un archivo .exe o un PDF de más de 20 MB
    Cuando confirma la carga
    Entonces la app rechaza el archivo y muestra "Formato no admitido o archivo mayor a 20 MB"
    Y le permite elegir otro archivo

  @AT-05 @AT-06 @data-table
  Esquema del escenario: Validar el formato y tamaño del archivo al confirmar la carga
    Dado que Valeria Quispe selecciona el archivo "<archivo>" de <peso_mb> MB
    Cuando confirma la carga en Retenlo
    Entonces la aplicación <resultado>

  Ejemplos:
    | archivo                  | peso_mb | resultado                                                                  |
    | Contabilidad_Semana3.pdf | 12      | muestra la barra de progreso "Generando tus flashcards..."                 |
    | Resumen_Parcial.pdf      | 20      | muestra la barra de progreso "Generando tus flashcards..."                 |
    | Diapositivas_Ciclo.pdf   | 21      | rechaza el archivo y muestra "Formato no admitido o archivo mayor a 20 MB" |
    | instalador.exe           | 4       | rechaza el archivo y muestra "Formato no admitido o archivo mayor a 20 MB" |
    | Apuntes_Pizarra.jpg      | 3       | rechaza el archivo y muestra "Formato no admitido o archivo mayor a 20 MB" |
    | Resumen_Final.pdf        | 20.1    | rechaza el archivo y muestra "Formato no admitido o archivo mayor a 20 MB" |
    | Informe_Grupal.docx      | 2       | rechaza el archivo y muestra "Formato no admitido o archivo mayor a 20 MB" |

  @alterno @data-table
  Esquema del escenario: Elegir un nuevo archivo válido tras un rechazo de carga
    Dado que Valeria Quispe recibió el mensaje de rechazo para "<archivo_rechazado>" de <peso_invalido> MB
    Cuando selecciona "<archivo_valido>" de <peso_valido> MB y confirma la carga
    Entonces la aplicación permite cargar el nuevo archivo y muestra "Generando tus flashcards..."

  Ejemplos:
    | archivo_rechazado      | peso_invalido | archivo_valido           | peso_valido |
    | instalador.exe         | 4             | Contabilidad_Semana3.pdf | 12          |
    | Apuntes_Pizarra.jpg    | 3             | Microeconomia_Tema2.pdf  | 5           |
    | Diapositivas_Ciclo.pdf | 21            | Resumen_Parcial.pdf      | 20          |

  @alterno
  Escenario: Se pierde la conexión durante la generación
    Dado que Valeria subió un PDF válido y la generación va en 60 %
    Cuando se pierde la conexión a internet
    Entonces la app muestra "Se perdió la conexión. Revisa tu red e inténtalo de nuevo"
    Y ofrece el botón "Reintentar"

  @alterno
  Escenario: Cancelar la generación en curso
    Dado que Retenlo está generando el set
    Cuando Valeria presiona "Cancelar"
    Entonces la generación se detiene
    Y no se guarda ningún set parcial
