# language: es
@US13 @EP03 @AT-17 @AT-18 @NFR
Característica: Usar Retenlo en Android, iOS y navegador web
  Como estudiante universitario
  Quiero usar Retenlo desde mi celular Android, mi iPhone o el navegador de mi laptop
  Para estudiar desde el dispositivo que tenga a la mano

  @AT-17
  Escenario: Android
    Dado que Valeria tiene un celular con Android 10 o superior
    Cuando instala Retenlo y recorre el flujo de subir, revisar y repasar
    Entonces completa el flujo sin errores

  @AT-18
  Escenario: iOS y navegador web
    Dado que un estudiante usa un iPhone con iOS 15 o superior, o Chrome o Safari actualizados en su laptop
    Cuando inicia sesión en Retenlo
    Entonces ve las mismas funciones y sus mismos sets que en su celular Android

  @AT-17 @AT-18 @data-table
  Esquema del escenario: Plataformas y versiones compatibles
    Dado que un estudiante usa <plataforma> en su versión <version>
    Cuando recorre el flujo de subir, revisar y repasar
    Entonces el resultado es <resultado>

    Ejemplos:
      | plataforma | version        | resultado                            |
      | Android    | 10             | flujo completo sin errores           |
      | Android    | 14             | flujo completo sin errores           |
      | iOS        | 15             | flujo completo sin errores           |
      | iOS        | 17             | flujo completo sin errores           |
      | Chrome     | última versión | flujo completo sin errores           |
      | Safari     | última versión | flujo completo sin errores           |
      | Android    | 9              | mensaje de dispositivo no compatible |
      | iOS        | 14             | mensaje de dispositivo no compatible |

  @AT-18 @data-table
  Esquema del escenario: Continuidad y sincronización de sets entre dispositivos
    Dado que Valeria creó el set "<nombre_set>" desde su celular con Android 10 o superior
    Cuando inicia sesión con la misma cuenta en "<plataforma_destino>" (<navegador_o_so>)
    Entonces visualiza el set "<nombre_set>" sincronizado con las mismas tarjetas y funciones

    Ejemplos:
      | nombre_set           | plataforma_destino | navegador_o_so     |
      | Contabilidad_Semana3 | iPhone             | iOS 15 o superior  |
      | Contabilidad_Semana3 | Laptop Windows     | Chrome actualizado |
      | Finanzas_Parcial     | MacBook            | Safari actualizado |

  @alterno
  Escenario: Versión del sistema no compatible
    Dado que un estudiante tiene un celular con Android 9 o iOS 14
    Cuando intenta instalar o abrir Retenlo
    Entonces la app muestra "Tu dispositivo no cumple los requisitos mínimos"
    Y la app indica "Android 10 o superior, o iOS 15 o superior"

  @alterno
  Escenario: Continuar un repaso en otro dispositivo
    Dado que Valeria repasó 10 tarjetas en su celular Android
    Cuando inicia sesión en Chrome en su laptop
    Entonces ve esas 10 respuestas registradas y la fecha de su próximo repaso
