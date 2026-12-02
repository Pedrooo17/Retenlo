# language: es
@US02 @EP01 @AT-03 @AT-04
Característica: Pegar el texto de mis apuntes para generar flashcards
  Como estudiante universitario
  Quiero pegar o escribir el texto de mis apuntes
  Para generar flashcards cuando no tengo el material en PDF

  Esquema del escenario: Validar cantidad de palabras al generar flashcards desde texto pegado
    Dado que Valeria Quispe ingresa un texto de <palabras> palabras (<caso>) en el cuadro "Pega tus apuntes"
    Cuando presiona "Generar"
    Entonces la aplicación <resultado>

  Ejemplos:
    | palabras | caso                   | resultado                                                                                                   |
    | 800      | texto extenso válido   | genera un set de flashcards a partir del texto pegado                                                       |
    | 50       | borde inferior válido  | genera un set de flashcards a partir del texto pegado                                                       |
    | 49       | borde inferior inválido| muestra "Agrega al menos 50 palabras para generar tarjetas útiles" y no genera ningún set                  |
    | 15       | texto corto inválido   | muestra "Agrega al menos 50 palabras para generar tarjetas útiles" y no genera ningún set                  |
    | 0        | texto vacío inválido   | muestra "Agrega al menos 50 palabras para generar tarjetas útiles" y no genera ningún set                  |

  Esquema del escenario: Corregir apuntes demasiado cortos agregando contenido hasta alcanzar el mínimo
    Dado que Valeria Quispe recibió "Agrega al menos 50 palabras para generar tarjetas útiles" con <palabras_iniciales> palabras
    Cuando completa sus apuntes en "Pega tus apuntes" hasta alcanzar <palabras_finales> palabras y presiona "Generar"
    Entonces Retenlo genera el set de flashcards a partir del texto pegado

  Ejemplos:
    | palabras_iniciales | palabras_finales |
    | 49                 | 65               |
    | 0                  | 120              |
    | 20                 | 50               |
