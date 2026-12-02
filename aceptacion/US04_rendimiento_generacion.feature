# language: es
@US04 @EP01 @AT-07 @NFR
Característica: Generar el set de flashcards en menos de 30 segundos
  Como estudiante universitario
  Quiero que Retenlo genere mi set de flashcards en menos de 30 segundos por documento
  Para no interrumpir mi sesión de estudio

  @AT-07
  Escenario: Documento de 10 páginas
    Dado que Valeria sube un PDF de 10 páginas con conexión 4G estable
    Cuando solicita generar el set
    Entonces el set completo se muestra en menos de 30 segundos

  @AT-07
  Escenario: Cumplimiento medido en la prueba de carga
    Dado que se prueban 20 documentos de entre 5 y 20 páginas
    Cuando se mide el tiempo entre la subida y la visualización del set
    Entonces al menos el 95 % de los documentos (19 de 20) se genera en menos de 30 segundos

  @AT-07 @data-table
  Esquema del escenario: Tiempo esperado de generación según extensión del documento en red 4G estable
    Dado que Valeria sube "<archivo>" de <paginas> páginas con <condicion_red>
    Cuando solicita generar el set de flashcards
    Entonces el set completo debe mostrarse en menos de <limite_segundos> segundos

    Ejemplos:
      | archivo                 | paginas | condicion_red       | limite_segundos |
      | Microeconomia_Tema2.pdf | 5       | conexión 4G estable | 30              |
      | Contabilidad_Sem4.pdf   | 10      | conexión 4G estable | 30              |
      | Macroeconomia_U2.pdf    | 15      | conexión 4G estable | 30              |
      | Finanzas_Parcial.pdf    | 20      | conexión 4G estable | 30              |

  @AT-07 @data-table
  Esquema del escenario: Cumplimiento porcentual esperado en prueba de carga por lotes
    Dado un lote de <total_docs> documentos PDF de entre <min_pag> y <max_pag> páginas con <condicion_red>
    Cuando se mide el tiempo entre la subida del archivo y la visualización del set
    Entonces al menos <min_cumplen> de <total_docs> documentos (<porcentaje_min> %) se generan en menos de <limite_segundos> segundos

    Ejemplos:
      | total_docs | min_pag | max_pag | condicion_red       | min_cumplen | porcentaje_min | limite_segundos |
      | 20         | 5       | 20      | conexión 4G estable | 19          | 95             | 30              |
      | 20         | 10      | 20      | conexión 4G estable | 19          | 95             | 30              |

  @alterno
  Escenario: Conexión lenta
    Dado que Valeria sube un PDF de 10 páginas con una conexión de menos de 1 Mbps
    Cuando solicita generar el set
    Entonces la app muestra "Tu conexión es lenta, la generación puede tardar más"
    Y mantiene visible la barra de progreso hasta que el set esté listo
