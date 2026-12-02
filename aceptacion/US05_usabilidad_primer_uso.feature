# language: es
@US05 @EP01 @AT-08 @NFR
Característica: Empezar a estudiar en menos de un minuto sin crear cuenta
  Como estudiante universitario que usa Retenlo por primera vez
  Quiero ver mi primera flashcard en menos de un minuto y sin crear una cuenta
  Para probar la aplicación sin perder tiempo

  Esquema del escenario: Primer uso en modo invitado sin solicitud de registro
    Dado que Valeria Quispe abre Retenlo por primera vez con el archivo "<archivo>" de <paginas> páginas
    Cuando recorre el flujo para subir su material y generar el set en modo invitado
    Entonces visualiza su primera flashcard en menos de <limite_segundos> segundos y en como máximo <max_toques> toques
    Y la aplicación no le solicita registrarse ni iniciar sesión

  Ejemplos:
    | archivo                  | paginas | limite_segundos | max_toques |
    | Microeconomia_Tema2.pdf  | 5       | 60              | 4          |
    | Contabilidad_Semana3.pdf | 12      | 60              | 4          |
    | Guia_Rapida_Repaso.pdf   | 3       | 60              | 4          |

  Esquema del escenario: Criterio de éxito en prueba de usabilidad cronometrada con estudiantes
    Dado una muestra de <total_estudiantes> estudiantes universitarios que usan Retenlo por primera vez (<modalidad>)
    Cuando se cronometra cada intento desde abrir la aplicación hasta ver la primera flashcard
    Entonces al menos <min_completan> de <total_estudiantes> (<porcentaje_min> %) deben completarlo en menos de <limite_segundos> segundos, en <= <max_toques> toques y sin ayuda

  Ejemplos:
    | total_estudiantes | modalidad                   | min_completan | porcentaje_min | limite_segundos | max_toques |
    | 5                 | modo invitado sin registro  | 4             | 80             | 60              | 4          |
    | 5                 | modo invitado con PDF local | 4             | 80             | 60              | 4          |
