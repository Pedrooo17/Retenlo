# language: es
@US13 @EP03 @AT-17 @AT-18 @NFR
Característica: Usar Retenlo en Android, iOS y navegador web
  Como estudiante universitario
  Quiero usar Retenlo desde mi celular Android, mi iPhone o el navegador de mi laptop
  Para estudiar desde el dispositivo que tenga a la mano

  Esquema del escenario: Flujo principal funcional y sin errores en distintas plataformas
    Dado que el estudiante accede a Retenlo desde "<plataforma>" con versión "<version_entorno>"
    Cuando recorre el flujo completo de subir un PDF, revisar el set y repasar tarjetas
    Entonces completa todo el flujo sin errores y visualiza las mismas funciones del producto

  Ejemplos:
    | plataforma         | version_entorno     |
    | Android            | Android 10          |
    | Android            | Android 14          |
    | iOS                | iOS 15              |
    | iOS                | iOS 17              |
    | Navegador Web      | Chrome actualizado  |
    | Navegador Web      | Safari actualizado  |

  Esquema del escenario: Continuidad y sincronización de sets entre dispositivos
    Dado que Valeria Quispe creó el set "<nombre_set>" desde su celular con Android 10 o superior
    Cuando inicia sesión con la misma cuenta en "<plataforma_destino>" (<navegador_o_so>)
    Entonces visualiza el set "<nombre_set>" sincronizado con las mismas tarjetas y funciones

  Ejemplos:
    | nombre_set           | plataforma_destino | navegador_o_so            |
    | Contabilidad_Semana3 | iPhone             | iOS 15 o superior         |
    | Contabilidad_Semana3 | Laptop Windows     | Chrome actualizado        |
    | Finanzas_Parcial     | MacBook            | Safari actualizado        |
