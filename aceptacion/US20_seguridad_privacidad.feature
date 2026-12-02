# language: es
@US20 @EP05 @AT-14 @AT-15 @AT-16 @NFR
Característica: Proteger apuntes y datos personales (seguridad y privacidad)
  Como estudiante universitario
  Quiero que mis apuntes y mis datos personales estén protegidos y sean solo míos
  Para subir mi material con tranquilidad

  Esquema del escenario: Transmisión segura y cifrado en reposo de los archivos
    Dado que Valeria Quispe sube "<archivo>" mediante el protocolo "<protocolo>" con versión "<version_tls>"
    Cuando el sistema procesa la transmisión y el almacenamiento del archivo
    Entonces el resultado esperado de transporte y reposo es "<resultado_esperado>"

  Ejemplos:
    | archivo                  | protocolo | version_tls | resultado_esperado                                                 |
    | Contabilidad_Semana3.pdf | HTTPS     | TLS 1.2     | transmisión aceptada por HTTPS y archivo almacenado cifrado        |
    | Finanzas_Parcial.pdf     | HTTPS     | TLS 1.3     | transmisión aceptada por HTTPS y archivo almacenado cifrado        |
    | Apuntes_Privados.pdf     | HTTP      | Sin TLS     | conexión rechazada por canal inseguro sin exponer el archivo       |
    | Resumen_Curso.pdf        | HTTPS     | TLS 1.1     | conexión rechazada por protocolo obsoleto menor a TLS 1.2          |

  Esquema del escenario: Control de acceso estricto del propietario del set
    Dado que el set "<set_id>" pertenece a Valeria Quispe
    Cuando "<usuario_solicitante>" intenta acceder al enlace del set "<set_id>"
    Entonces el sistema responde con código <codigo_http> y "<resultado_acceso>"

  Ejemplos:
    | set_id  | usuario_solicitante        | codigo_http | resultado_acceso                                          |
    | set-101 | Valeria Quispe (propietaria)| 200        | muestra las tarjetas del set de su propiedad              |
    | set-101 | Otro estudiante autenticado| 403         | muestra "No tienes acceso" sin revelar contenido del set  |
    | set-101 | Usuario no autenticado     | 403         | muestra "No tienes acceso" sin revelar contenido del set  |

  Esquema del escenario: Consentimiento informado conforme a la Ley N.° 29733
    Dado que Valeria Quispe llega al paso de registro donde se muestra la política de privacidad (Ley N.° 29733)
    Cuando "<decision_consentimiento>" y confirma el formulario de registro
    Entonces la aplicación "<resultado_registro>"

  Ejemplos:
    | decision_consentimiento             | resultado_registro                                            |
    | acepta la política de privacidad    | crea la cuenta y registra el consentimiento con fecha y hora  |
    | rechaza la política de privacidad   | no crea la cuenta y mantiene el registro bloqueado            |
    | deja sin marcar el consentimiento   | no crea la cuenta y solicita aceptar la política de privacidad|
