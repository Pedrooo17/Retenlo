# language: es
@US03 @EP01 @AT-05 @AT-06
Característica: Progreso de generación y validación de archivos
  Como estudiante universitario
  Quiero ver el avance de la generación y un mensaje claro si mi archivo no se puede procesar
  Para saber si debo esperar o cambiar el archivo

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

  Esquema del escenario: Elegir un nuevo archivo válido tras un rechazo de carga
    Dado que Valeria Quispe recibió el mensaje de rechazo para "<archivo_rechazado>" de <peso_invalido> MB
    Cuando selecciona "<archivo_valido>" de <peso_valido> MB y confirma la carga
    Entonces la aplicación permite cargar el nuevo archivo y muestra "Generando tus flashcards..."

  Ejemplos:
    | archivo_rechazado      | peso_invalido | archivo_valido           | peso_valido |
    | instalador.exe         | 4             | Contabilidad_Semana3.pdf | 12          |
    | Apuntes_Pizarra.jpg    | 3             | Microeconomia_Tema2.pdf  | 5           |
    | Diapositivas_Ciclo.pdf | 21            | Resumen_Parcial.pdf      | 20          |
