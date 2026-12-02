# language: es
@US06 @EP02 @AT-09 @AT-10
Característica: Revisar las tarjetas con su fragmento de origen
  Como estudiante universitario
  Quiero revisar las tarjetas generadas y ver el fragmento de mis apuntes del que sale cada una
  Para confiar en el contenido antes de estudiarlo

  Esquema del escenario: Revisión de tarjetas generadas desde un PDF con enlace a su página de origen
    Dado que Valeria Quispe generó un set de <total_tarjetas> tarjetas desde "<archivo_pdf>"
    Cuando abre la pantalla "Revisar set" y selecciona el detalle de la tarjeta <nro_tarjeta>
    Entonces ve la pregunta, la respuesta y el enlace "Ver fragmento · pág. <pagina>"
    Y al abrirlo visualiza el fragmento original de la página <pagina> de "<archivo_pdf>"

  Ejemplos:
    | archivo_pdf              | total_tarjetas | nro_tarjeta | pagina |
    | Contabilidad_Semana3.pdf | 15             | 1           | 1      |
    | Contabilidad_Semana3.pdf | 15             | 6           | 4      |
    | Contabilidad_Semana3.pdf | 15             | 15          | 12     |

  Esquema del escenario: Revisión de tarjetas generadas desde texto pegado sin número de página
    Dado que Valeria Quispe generó el set "<nombre_set>" de <total_tarjetas> tarjetas a partir de texto pegado
    Cuando abre la pantalla "Revisar set" y selecciona el detalle de la tarjeta <nro_tarjeta>
    Entonces ve el fragmento correspondiente del texto pegado con la etiqueta "Origen: texto pegado (sin número de página)"

  Ejemplos:
    | nombre_set           | total_tarjetas | nro_tarjeta |
    | Apuntes_Macro_Tema1  | 10             | 1           |
    | Apuntes_Macro_Tema1  | 10             | 5           |
    | Resumen_Derecho_Lab  | 8              | 4           |
