# language: es
@US01 @EP01 @AT-01 @AT-02
Característica: Subir un PDF para generar flashcards
  Como estudiante universitario
  Quiero subir el PDF de mi curso para que Retenlo genere automáticamente las flashcards
  Para estudiar sin tener que armarlas a mano

  Antecedentes:
    Dado que Valeria está en la pantalla "Nuevo set"

  @AT-01
  Escenario: Generación exitosa desde un PDF
    Dado que Valeria tiene el PDF "Contabilidad_Semana3.pdf" de 12 páginas con texto seleccionable
    Cuando lo sube
    Entonces Retenlo genera un set con una flashcard (pregunta y respuesta) por cada concepto clave
    Y el set queda guardado con el nombre del archivo

  @AT-02
  Escenario: PDF escaneado sin texto legible
    Dado que Valeria sube un PDF escaneado como imagen, sin texto seleccionable
    Cuando Retenlo intenta extraer el contenido
    Entonces muestra el mensaje "No pudimos leer texto en este archivo. Sube un PDF con texto seleccionable o pega tu texto"
    Y no se crea ningún set vacío

  @AT-01 @data-table
  Esquema del escenario: Generación exitosa con PDFs de distinta extensión
    Dado que Valeria tiene el archivo "<archivo>" de <paginas> páginas con texto seleccionable
    Cuando lo sube
    Entonces Retenlo muestra "Set generado" con una flashcard de pregunta y respuesta por cada concepto clave
    Y el set "<nombre_set>" queda guardado en "Mis sets"

    Ejemplos:
      | archivo                    | paginas | nombre_set             |
      | Formulario_Estadistica.pdf | 1       | Formulario_Estadistica |
      | Microeconomia_Tema2.pdf    | 5       | Microeconomia_Tema2    |
      | Contabilidad_Semana3.pdf   | 12      | Contabilidad_Semana3   |
      | Finanzas_Parcial.pdf       | 20      | Finanzas_Parcial       |

  @AT-02 @data-table
  Esquema del escenario: Rechazo controlado de PDFs sin texto seleccionable
    Dado que Valeria sube "<archivo>" de <paginas> páginas, que es un <condicion>
    Cuando Retenlo intenta extraer el contenido
    Entonces muestra el mensaje "No pudimos leer texto en este archivo. Sube un PDF con texto seleccionable o pega tu texto"
    Y ofrece las opciones "Subir otro PDF" y "Pegar mi texto"
    Y no se crea ningún set vacío en "Mis sets"

    Ejemplos:
      | archivo                  | paginas | condicion                                   |
      | Apuntes_escaneados.pdf   | 8       | PDF escaneado como imagen sin texto legible |
      | Documento_vacio.pdf      | 1       | PDF en blanco sin texto                     |
      | Pizarra_fotografiada.pdf | 10      | PDF de fotografías sin capa OCR             |

  @alterno
  Escenario: PDF protegido con contraseña
    Dado que Valeria sube un PDF protegido con contraseña
    Cuando Retenlo intenta abrirlo
    Entonces muestra "El PDF está protegido. Quita la contraseña y vuelve a subirlo"
    Y no se crea ningún set

  @alterno
  Escenario: Cancelar la carga antes de que termine
    Dado que Valeria subió un PDF y la barra de progreso va en 40 %
    Cuando presiona "Cancelar"
    Entonces la carga se detiene
    Y no se guarda ningún set

  @alterno
  Escenario: Subir un PDF con el nombre de un set que ya existe
    Dado que ya existe el set "Contabilidad_Semana3"
    Cuando Valeria sube otro PDF llamado "Contabilidad_Semana3.pdf"
    Entonces el nuevo set se guarda como "Contabilidad_Semana3 (2)"
    Y el set anterior no se modifica
