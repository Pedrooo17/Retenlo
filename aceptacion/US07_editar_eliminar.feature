# language: es
@US07 @EP02 @AT-11 @AT-12 @AT-13
Característica: Editar o eliminar una tarjeta generada
  Como estudiante universitario
  Quiero editar o eliminar una tarjeta generada
  Para corregir los errores de la IA y estudiar solo con contenido correcto

  @AT-11
  Escenario: Editar una respuesta incorrecta
    Dado que la tarjeta "¿Qué es el activo corriente?" tiene una respuesta incorrecta
    Cuando Valeria edita la respuesta y presiona "Guardar"
    Entonces aparece "Tarjeta guardada"
    Y la tarjeta muestra la respuesta corregida dentro del set

  @AT-12
  Escenario: Eliminar una tarjeta
    Dado que Valeria no quiere estudiar una tarjeta del set
    Cuando presiona "Eliminar" y confirma el mensaje "¿Eliminar tarjeta?"
    Entonces la tarjeta desaparece del set
    Y no vuelve a aparecer en los repasos

  @AT-13
  Escenario: Cancelar la eliminación
    Dado que Valeria presionó "Eliminar" en una tarjeta
    Cuando elige "Cancelar" en el mensaje de confirmación
    Entonces la tarjeta se mantiene sin cambios en el set

  @AT-11 @data-table
  Esquema del escenario: Edición de pregunta o respuesta en una tarjeta generada
    Dado que la tarjeta tiene la pregunta "<pregunta_inicial>" y la respuesta "<respuesta_inicial>"
    Cuando Valeria ingresa la pregunta "<pregunta_nueva>" y la respuesta "<respuesta_nueva>" y presiona "Guardar"
    Entonces la aplicación <resultado>

    Ejemplos:
      | pregunta_inicial             | respuesta_inicial           | pregunta_nueva               | respuesta_nueva                                          | resultado                                                                       |
      | ¿Qué es el activo corriente? | Bienes de largo plazo       | ¿Qué es el activo corriente? | Bienes y derechos que se convierten en efectivo en un año | muestra "Tarjeta guardada" y actualiza la respuesta dentro del set              |
      | ¿Qué mide el VAN?            | Valor histórico del activo  | ¿Qué es el VAN en finanzas?  | Valor presente de los flujos futuros menos la inversión   | muestra "Tarjeta guardada" y guarda ambos cambios en el set                    |
      | ¿Qué es el pasivo corriente? | Obligaciones a corto plazo  | ¿Qué es el pasivo corriente? |                                                          | no guarda, muestra "La respuesta no puede estar vacía" y mantiene la anterior  |
      | ¿Qué es la liquidez?         | Capacidad de pago inmediato |                              | Capacidad de pago inmediato                              | no guarda, muestra "La pregunta no puede estar vacía" y mantiene la anterior   |

  @AT-12 @AT-13 @data-table
  Esquema del escenario: Confirmación o cancelación al eliminar una tarjeta del set
    Dado que Valeria presiona "Eliminar" en una tarjeta del set "<nombre_set>" y ve "¿Eliminar tarjeta?"
    Cuando elige la acción "<accion>" en el diálogo de confirmación
    Entonces <resultado>

    Ejemplos:
      | nombre_set           | accion   | resultado                                                                  |
      | Contabilidad_Semana3 | Eliminar | la tarjeta desaparece del set y no vuelve a aparecer en sesiones de repaso |
      | Finanzas_Parcial     | Eliminar | la tarjeta desaparece del set y no vuelve a aparecer en sesiones de repaso |
      | Contabilidad_Semana3 | Cancelar | el diálogo se cierra y la tarjeta permanece sin cambios dentro del set     |
      | Microeconomia_Tema2  | Cancelar | el diálogo se cierra y la tarjeta permanece sin cambios dentro del set     |

  @alterno
  Escenario: Descartar los cambios de una edición
    Dado que Valeria cambió la respuesta de una tarjeta sin guardar
    Cuando presiona "Cancelar"
    Entonces la tarjeta conserva su respuesta original

  @alterno @data-table
  Esquema del escenario: Eliminar tarjetas de sets de distinto tamaño
    Dado que el set tiene <antes> tarjetas
    Cuando Valeria elimina una tarjeta y confirma
    Entonces el set queda con <despues> tarjetas
    Y la app muestra <mensaje>

    Ejemplos:
      | antes | despues | mensaje                       |
      | 15    | 14      | "Tarjeta eliminada"           |
      | 2     | 1       | "Tarjeta eliminada"           |
      | 1     | 0       | "Este set quedó sin tarjetas" |
