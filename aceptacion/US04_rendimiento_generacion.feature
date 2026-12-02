# language: es
@US04 @EP01 @AT-07 @NFR
Característica: Generar el set de flashcards en menos de 30 segundos
  Como estudiante universitario
  Quiero que Retenlo genere mi set de flashcards en menos de 30 segundos por documento
  Para no interrumpir mi sesión de estudio

  Esquema del escenario: Tiempo esperado de generación según extensión del documento en red 4G estable
    Dado que Valeria Quispe sube "<archivo>" de <paginas> páginas bajo <condicion_red>
    Cuando solicita generar el set de flashcards
    Entonces el set completo debe mostrarse en menos de <limite_segundos> segundos

  Ejemplos:
    | archivo                 | paginas | condicion_red      | limite_segundos |
    | Microeconomia_Tema2.pdf | 5       | conexión 4G estable| 30              |
    | Contabilidad_Sem4.pdf   | 10      | conexión 4G estable| 30              |
    | Macroeconomia_U2.pdf    | 15      | conexión 4G estable| 30              |
    | Finanzas_Parcial.pdf    | 20      | conexión 4G estable| 30              |

  Esquema del escenario: Cumplimiento porcentual esperado en prueba de carga por lotes
    Dado un lote de prueba de <total_docs> documentos PDF de entre <min_pag> y <max_pag> páginas en <condicion_red>
    Cuando se mide el tiempo entre la subida del archivo y la visualización del set
    Entonces al menos <min_cumplen> de <total_docs> documentos (<porcentaje_min> %) deben generarse en menos de <limite_segundos> segundos

  Ejemplos:
    | total_docs | min_pag | max_pag | condicion_red       | min_cumplen | porcentaje_min | limite_segundos |
    | 20         | 5       | 20      | conexión 4G estable | 19          | 95             | 30              |
    | 20         | 10      | 20      | conexión 4G estable | 19          | 95             | 30              |
