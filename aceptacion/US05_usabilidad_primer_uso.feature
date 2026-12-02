# language: es
@US05 @EP01 @AT-08 @NFR
Característica: Empezar a estudiar en menos de un minuto sin crear cuenta
  Como estudiante universitario que usa Retenlo por primera vez
  Quiero ver mi primera flashcard en menos de un minuto y sin crear una cuenta
  Para probar la aplicación sin perder tiempo

  @AT-08
  Escenario: Primer uso en modo invitado
    Dado que Valeria abre Retenlo por primera vez
    Cuando sube un PDF y espera el set
    Entonces ve su primera flashcard en menos de 60 segundos y en no más de 4 toques
    Y la app no le pide registrarse

  @AT-08
  Escenario: Medición con usuarios
    Dado que 5 estudiantes prueban el flujo por primera vez
    Cuando se cronometra cada intento
    Entonces al menos 4 de los 5 (80 %) lo completan en menos de 60 segundos y sin ayuda

  @AT-08 @data-table
  Esquema del escenario: Primer uso en modo invitado sin solicitud de registro
    Dado que Valeria abre Retenlo por primera vez con el archivo "<archivo>" de <paginas> páginas
    Cuando recorre el flujo para subir su material y generar el set en modo invitado
    Entonces visualiza su primera flashcard en menos de <limite_segundos> segundos y en como máximo <max_toques> toques
    Y la aplicación no le solicita registrarse ni iniciar sesión

    Ejemplos:
      | archivo                  | paginas | limite_segundos | max_toques |
      | Microeconomia_Tema2.pdf  | 5       | 60              | 4          |
      | Contabilidad_Semana3.pdf | 12      | 60              | 4          |
      | Guia_Rapida_Repaso.pdf   | 3       | 60              | 4          |

  @AT-08 @data-table
  Esquema del escenario: Criterio de cumplimiento de cada intento
    Dado que un estudiante prueba el flujo por primera vez
    Cuando tarda <segundos> segundos, usa <toques> toques y <ayuda> pidió ayuda
    Entonces el intento <resultado>

    Ejemplos:
      | segundos | toques | ayuda | resultado |
      | 45       | 3      | no    | cumple    |
      | 59       | 4      | no    | cumple    |
      | 60       | 4      | no    | no cumple |
      | 40       | 5      | no    | no cumple |
      | 50       | 3      | sí    | no cumple |

  @alterno
  Escenario: Valeria decide registrarse después de probar
    Dado que Valeria estudió un set en modo invitado
    Cuando presiona "Guardar mi progreso" y crea su cuenta
    Entonces el set y sus respuestas se conservan en su nueva cuenta
