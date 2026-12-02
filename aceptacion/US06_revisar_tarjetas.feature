# language: es
@US06 @EP02 @AT-09 @AT-10
Característica: Revisar las tarjetas con su fragmento de origen
  Como estudiante universitario
  Quiero revisar las tarjetas generadas y ver el fragmento de mis apuntes del que sale cada una
  Para confiar en el contenido antes de estudiarlo

  @AT-09
  Escenario: Revisión de un set generado desde un PDF
    Dado que Valeria generó un set de 15 tarjetas a partir de un PDF
    Cuando abre la pantalla "Revisar set"
    Entonces ve cada tarjeta con su pregunta y su respuesta
    Y puede abrir el fragmento original con su número de página

  @AT-10
  Escenario: Tarjeta generada desde texto pegado
    Dado que una tarjeta fue generada a partir de texto pegado, sin páginas
    Cuando Valeria abre el detalle de esa tarjeta
    Entonces la app muestra el fragmento del texto pegado, sin número de página

  @AT-09 @data-table
  Esquema del escenario: Revisión de tarjetas generadas desde un PDF con enlace a su página de origen
    Dado que Valeria generó un set de <total_tarjetas> tarjetas desde "<archivo_pdf>"
    Cuando abre la pantalla "Revisar set" y selecciona el detalle de la tarjeta <nro_tarjeta>
    Entonces ve la pregunta, la respuesta y el enlace "Ver fragmento · pág. <pagina>"
    Y al abrirlo visualiza el fragmento original de la página <pagina> de "<archivo_pdf>"

    Ejemplos:
      | archivo_pdf              | total_tarjetas | nro_tarjeta | pagina |
      | Contabilidad_Semana3.pdf | 15             | 1           | 1      |
      | Contabilidad_Semana3.pdf | 15             | 6           | 4      |
      | Contabilidad_Semana3.pdf | 15             | 15          | 12     |

  @AT-10 @data-table
  Esquema del escenario: Revisión de tarjetas generadas desde texto pegado sin número de página
    Dado que Valeria generó el set "<nombre_set>" de <total_tarjetas> tarjetas a partir de texto pegado
    Cuando abre la pantalla "Revisar set" y selecciona el detalle de la tarjeta <nro_tarjeta>
    Entonces ve el fragmento del texto pegado con la etiqueta "Origen: texto pegado (sin número de página)"

    Ejemplos:
      | nombre_set          | total_tarjetas | nro_tarjeta |
      | Apuntes_Macro_Tema1 | 10             | 1           |
      | Apuntes_Macro_Tema1 | 10             | 5           |
      | Resumen_Derecho_Lab | 8              | 4           |

  @data-table
  Esquema del escenario: Origen que se muestra en cada tarjeta
    Dado que una tarjeta fue generada desde <origen>
    Cuando Valeria abre el detalle de esa tarjeta
    Entonces la app muestra <etiqueta>

    Ejemplos:
      | origen             | etiqueta                                      |
      | PDF, página 4      | "Ver fragmento · pág. 4"                      |
      | PDF, páginas 4 a 5 | "Ver fragmento · págs. 4-5"                   |
      | PDF, página 12     | "Ver fragmento · pág. 12"                     |
      | texto pegado       | "Origen: texto pegado (sin número de página)" |

  @alterno
  Escenario: Fragmento que abarca dos páginas
    Dado que una tarjeta se generó con un fragmento que empieza en la página 4 y termina en la 5
    Cuando Valeria abre el detalle de esa tarjeta
    Entonces la app muestra el fragmento completo con el origen "págs. 4-5"

  @alterno
  Escenario: Set sin tarjetas
    Dado que Retenlo no encontró conceptos clave en el material
    Cuando Valeria abre la pantalla "Revisar set"
    Entonces la app muestra "Este set no tiene tarjetas"
    Y ofrece "Subir otro PDF" y "Pegar mi texto"
