# language: es
@US02 @EP01 @AT-03 @AT-04
Característica: Pegar el texto de mis apuntes para generar flashcards
  Como estudiante universitario
  Quiero pegar o escribir el texto de mis apuntes
  Para generar flashcards cuando no tengo el material en PDF

  @AT-03
  Escenario: Generación desde texto pegado
    Dado que Valeria tiene 800 palabras de apuntes copiadas de su cuaderno digital
    Cuando las pega en el cuadro "Pega tus apuntes" y presiona "Generar"
    Entonces Retenlo genera un set de flashcards a partir de ese texto

  @AT-04
  Escenario: Texto demasiado corto
    Dado que el cuadro de texto contiene menos de 50 palabras
    Cuando Valeria presiona "Generar"
    Entonces la app muestra "Agrega al menos 50 palabras para generar tarjetas útiles"
    Y no genera ningún set

  @AT-03 @AT-04 @data-table
  Esquema del escenario: Validación de la cantidad de palabras del texto pegado
    Dado que Valeria ingresa un texto de <palabras> palabras (<caso>) en el cuadro "Pega tus apuntes"
    Cuando presiona "Generar"
    Entonces la aplicación <resultado>

    Ejemplos:
      | palabras | caso                    | resultado                                                                                 |
      | 800      | texto extenso válido    | genera un set de flashcards a partir del texto pegado                                     |
      | 50       | borde inferior válido   | genera un set de flashcards a partir del texto pegado                                     |
      | 49       | borde inferior inválido | muestra "Agrega al menos 50 palabras para generar tarjetas útiles" y no genera ningún set |
      | 15       | texto corto inválido    | muestra "Agrega al menos 50 palabras para generar tarjetas útiles" y no genera ningún set |
      | 0        | texto vacío inválido    | muestra "Agrega al menos 50 palabras para generar tarjetas útiles" y no genera ningún set |

  @alterno @data-table
  Esquema del escenario: Corregir apuntes demasiado cortos hasta alcanzar el mínimo
    Dado que Valeria recibió "Agrega al menos 50 palabras para generar tarjetas útiles" con <palabras_iniciales> palabras
    Cuando completa sus apuntes hasta alcanzar <palabras_finales> palabras y presiona "Generar"
    Entonces Retenlo genera el set de flashcards a partir del texto pegado

    Ejemplos:
      | palabras_iniciales | palabras_finales |
      | 49                 | 65               |
      | 0                  | 120              |
      | 20                 | 50               |

  @alterno
  Escenario: Texto sin contenido de estudio
    Dado que Valeria pega 60 palabras que son solo números y símbolos
    Cuando presiona "Generar"
    Entonces la app muestra "No encontramos conceptos para estudiar en este texto"
    Y no genera ningún set

  @alterno
  Escenario: Borrar el texto pegado
    Dado que Valeria pegó 300 palabras en el cuadro de texto
    Cuando presiona "Borrar todo"
    Entonces el cuadro queda vacío
    Y el contador de palabras vuelve a 0
