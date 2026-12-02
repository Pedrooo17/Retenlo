# language: es
@US01 @EP01 @AT-01 @AT-02
Característica: Subir un PDF para generar flashcards
  Como estudiante universitario
  Quiero subir el PDF de mi curso para que Retenlo genere automáticamente las flashcards
  Para estudiar sin tener que armarlas a mano

  Esquema del escenario: Generación exitosa de flashcards desde un PDF con texto seleccionable
    Dado que Valeria Quispe tiene el archivo "<archivo>" de <paginas> páginas con texto seleccionable
    Cuando lo sube en la pantalla "Nuevo set"
    Entonces Retenlo genera un set con una flashcard de pregunta y respuesta por cada concepto clave
    Y muestra "Set generado" guardando "<nombre_set>" en "Mis sets"

  Ejemplos:
    | archivo                    | paginas | nombre_set             |
    | Contabilidad_Semana3.pdf   | 12      | Contabilidad_Semana3   |
    | Microeconomia_Tema2.pdf    | 5       | Microeconomia_Tema2    |
    | Finanzas_Parcial.pdf       | 20      | Finanzas_Parcial       |
    | Formulario_Estadistica.pdf | 1       | Formulario_Estadistica |

  Esquema del escenario: Manejo controlado de PDFs sin texto seleccionable
    Dado que Valeria Quispe sube "<archivo>" de <paginas> páginas con "<condicion>"
    Cuando Retenlo intenta extraer el contenido del documento
    Entonces muestra "No pudimos leer texto en este archivo. Sube un PDF con texto seleccionable o pega tu texto"
    Y habilita las opciones "Subir otro PDF" y "Pegar mi texto" sin crear ningún set vacío en "Mis sets"

  Ejemplos:
    | archivo                 | paginas | condicion                                    |
    | Apuntes_escaneados.pdf  | 8       | PDF escaneado como imagen sin texto legible  |
    | Documento_vacio.pdf     | 1       | PDF en blanco sin texto                      |
    | Pizarra_fotografiada.pdf| 10      | PDF de fotografías sin capa OCR              |
