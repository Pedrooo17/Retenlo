# language: es
@US20 @EP05 @AT-14 @AT-15 @AT-16 @NFR
Característica: Proteger apuntes y datos personales (seguridad y privacidad)
  Como estudiante universitario
  Quiero que mis apuntes y mis datos personales estén protegidos y sean solo míos
  Para subir mi material con tranquilidad

  @AT-14
  Escenario: Protección de los archivos
    Dado que Valeria sube un PDF a Retenlo
    Cuando el archivo se transmite y se almacena
    Entonces viaja por HTTPS (TLS 1.2 o superior)
    Y se guarda cifrado

  @AT-15
  Escenario: Acceso solo del propietario
    Dado que otro usuario autenticado conoce el enlace de un set de Valeria
    Cuando intenta abrirlo sin ser su propietario
    Entonces el sistema responde "No tienes acceso" (código 403)
    Y no muestra ningún contenido del set

  @AT-16
  Escenario: Consentimiento y política de privacidad
    Dado que Valeria va a crear su cuenta
    Cuando llega al paso de registro
    Entonces la app le muestra la política de privacidad conforme a la Ley N.° 29733
    Y solo crea la cuenta después de que Valeria acepta, registrando su consentimiento

  @AT-14 @data-table
  Esquema del escenario: Transmisión segura y cifrado en reposo de los archivos
    Dado que Valeria sube "<archivo>" mediante "<protocolo>" con "<version_tls>"
    Cuando el sistema procesa la transmisión y el almacenamiento del archivo
    Entonces el resultado esperado es "<resultado_esperado>"

    Ejemplos:
      | archivo                  | protocolo | version_tls | resultado_esperado                                           |
      | Contabilidad_Semana3.pdf | HTTPS     | TLS 1.3     | transmisión aceptada y archivo almacenado cifrado            |
      | Finanzas_Parcial.pdf     | HTTPS     | TLS 1.2     | transmisión aceptada y archivo almacenado cifrado            |
      | Resumen_Curso.pdf        | HTTPS     | TLS 1.1     | conexión rechazada por protocolo menor a TLS 1.2             |
      | Apuntes_Ciclo.pdf        | HTTPS     | TLS 1.0     | conexión rechazada por protocolo menor a TLS 1.2             |
      | Apuntes_Privados.pdf     | HTTP      | Sin TLS     | conexión rechazada por canal inseguro sin exponer el archivo |

  @AT-15 @data-table
  Esquema del escenario: Acceso a un set según quién lo abre
    Dado que el set "set-101" pertenece a Valeria
    Cuando <usuario> intenta abrir el enlace del set "set-101"
    Entonces el sistema responde con el código <codigo> y <resultado>

    Ejemplos:
      | usuario                                    | codigo | resultado                                         |
      | Valeria, la propietaria, con sesión activa | 200    | muestra las tarjetas del set                      |
      | otro usuario autenticado                   | 403    | muestra "No tienes acceso" sin contenido del set  |
      | una persona sin sesión iniciada            | 401    | pide iniciar sesión sin mostrar contenido del set |

  @AT-16 @data-table
  Esquema del escenario: Consentimiento informado conforme a la Ley N.° 29733
    Dado que Valeria llega al paso de registro donde se muestra la política de privacidad
    Cuando <decision> y confirma el formulario de registro
    Entonces la aplicación <resultado>

    Ejemplos:
      | decision                          | resultado                                                      |
      | acepta la política de privacidad  | crea la cuenta y registra el consentimiento con fecha y hora   |
      | rechaza la política de privacidad | no crea la cuenta                                              |
      | deja sin marcar el consentimiento | no crea la cuenta y solicita aceptar la política de privacidad |

  @alterno
  Escenario: Valeria no acepta la política de privacidad
    Dado que Valeria está en el paso de registro y ve la política de privacidad
    Cuando presiona "No acepto"
    Entonces la app no crea la cuenta
    Y no se registra ningún dato personal
