# language: es
@US07 @EP02 @AT-11 @AT-12 @AT-13
Característica: Editar o eliminar una tarjeta generada
  Como estudiante universitario
  Quiero editar o eliminar una tarjeta generada
  Para corregir los errores de la IA y estudiar solo con contenido correcto

  Esquema del escenario: Edición de pregunta o respuesta en una tarjeta generada
    Dado que la tarjeta tiene la pregunta "<pregunta_inicial>" y la respuesta "<respuesta_inicial>"
    Cuando Valeria Quispe ingresa la pregunta "<pregunta_nueva>" y la respuesta "<respuesta_nueva>" y presiona "Guardar"
    Entonces la aplicación <resultado>

  Ejemplos:
    | pregunta_inicial            | respuesta_inicial            | pregunta_nueva              | respuesta_nueva                                    | resultado                                                             |
    | ¿Qué es el activo corriente?| Bienes de largo plazo        | ¿Qué es el activo corriente?| Bienes y derechos convertibles en efectivo en <= 1 año| muestra "Tarjeta guardada" y actualiza la respuesta dentro del set   |
    | ¿Qué mide el VAN?           | Valor histórico del activo   | ¿Qué es el VAN en finanzas? | Valor presente neto de los flujos futuros menos la inversión | muestra "Tarjeta guardada" y guarda ambos cambios en el set          |
    | ¿Qué es el pasivo corriente?| Obligaciones a corto plazo   | ¿Qué es el pasivo corriente?|                                                    | no guarda la tarjeta, mantiene la respuesta previa y pide completarla |
    | ¿Qué es la liquidez?        | Capacidad de pago inmediato  |                             | Capacidad de pago inmediato                        | no guarda la tarjeta, mantiene la pregunta previa y pide completarla  |

  Esquema del escenario: Confirmación o cancelación al eliminar una tarjeta del set
    Dado que Valeria Quispe presiona "Eliminar" en una tarjeta del set "<nombre_set>" y ve "¿Eliminar tarjeta?"
    Cuando elige la acción "<accion>" en el diálogo de confirmación
    Entonces <resultado>

  Ejemplos:
    | nombre_set           | accion   | resultado                                                                     |
    | Contabilidad_Semana3 | Eliminar | la tarjeta desaparece del set y no vuelve a aparecer en sesiones de repaso    |
    | Finanzas_Parcial     | Eliminar | la tarjeta desaparece del set y no vuelve a aparecer en sesiones de repaso    |
    | Contabilidad_Semana3 | Cancelar | el diálogo se cierra y la tarjeta permanece sin cambios dentro del set        |
    | Microeconomia_Tema2  | Cancelar | el diálogo se cierra y la tarjeta permanece sin cambios dentro del set        |
