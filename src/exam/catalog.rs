//! Los ejercicios del simulador y la biblioteca de módulos que pueden usar.
//!
//! Los textos van sin acentos donde terminan en código DOS (plantillas y
//! salidas esperadas); los enunciados sí llevan acentos porque sólo se ven en
//! la interfaz.

use super::{Case, Exercise, LibraryModule, Origin, Procedure};

const fn procedure(
    name: &'static str,
    summary: &'static str,
    params: &'static str,
    returns: &'static str,
) -> Procedure {
    Procedure { name, summary, params, returns }
}

pub const LIBRARY: &[LibraryModule] = &[
    LibraryModule {
        file: "STR_IO3.ASM",
        summary: "Leer y desplegar cadenas con el DOS. Como STR_IO2, pero el Enter no se despliega: el resultado queda en la misma línea («6/12 = 1/2»). Úsalo en lugar de STR_IO: así el simulador puede comprobar tu programa.",
        origin: Origin::Exam,
        procs: &[
            procedure("aputs", "Despliega una cadena terminada en 0.", "SI = cadena", "nada"),
            procedure(
                "agets",
                "Lee una cadena hasta [Enter] (no la incluye) y la termina en 0.",
                "DI = cadena destino (ES = DS)",
                "nada",
            ),
        ],
    },
    LibraryModule {
        file: "STRING.ASM",
        summary: "Cadenas terminadas en 0 (Tema 7). Necesita ES = DS.",
        origin: Origin::Guide,
        procs: &[
            procedure("astrlen", "Longitud de la cadena.", "SI = cadena", "CX = longitud"),
            procedure("astrupr", "Convierte la cadena a mayúsculas.", "SI = cadena", "SI = cadena"),
            procedure(
                "astrcat",
                "Concatena la cadena SI al final de la cadena DI.",
                "SI = origen, DI = destino",
                "nada",
            ),
            procedure("astrrev", "Invierte la cadena.", "SI = cadena", "SI = cadena"),
        ],
    },
    LibraryModule {
        file: "STRING2.ASM",
        summary: "Más procedimientos para cadenas terminadas en 0.",
        origin: Origin::Exam,
        procs: &[
            procedure(
                "astrchr",
                "Busca la primera aparición de un carácter.",
                "SI = cadena, AL = carácter",
                "CF = 0: DI = dirección del carácter\nCF = 1: no está",
            ),
            procedure("astrlwr", "Convierte la cadena a minúsculas.", "SI = cadena", "SI = cadena"),
        ],
    },
    LibraryModule {
        file: "ASCII_N.ASM",
        summary: "Conversiones cadena ↔ número (Tema 7). Usa STRING.",
        origin: Origin::Guide,
        procs: &[
            procedure(
                "aatoi",
                "Cadena → número con signo. La cadena debe tener sólo el número; puede terminar en d, b o h (base). La pasa a mayúsculas.",
                "SI = cadena",
                "AX = número",
            ),
            procedure(
                "aitoa",
                "Número sin signo → cadena en base 2, 10 o 16, con su sufijo (b, d o h).",
                "AX = número, BX = base, SI = cadena destino",
                "nada",
            ),
        ],
    },
    LibraryModule {
        file: "CADNUM.ASM",
        summary: "Sacar números de una cadena y desplegarlos.",
        origin: Origin::Exam,
        procs: &[
            procedure(
                "asacanum",
                "Lee el número decimal con signo que está en [SI] (salta los espacios de antes) y deja SI justo después. Sirve para «6/12», «34 7 -2» o «100C».",
                "SI = posición en la cadena",
                "CF = 0: AX = número, SI avanza\nCF = 1: no había número",
            ),
            procedure(
                "aputi",
                "Despliega un número con signo en decimal, sin sufijo (-17, 46368).",
                "AX = número",
                "nada (no cambia registros)",
            ),
        ],
    },
    LibraryModule {
        file: "FRACCION.ASM",
        summary: "Fracciones, con los parámetros del problema del Tema 6.",
        origin: Origin::Exam,
        procs: &[
            procedure("mcd", "Máximo común divisor (Euclides). Siempre positivo.", "AX = a, DX = b", "AX = mcd(a, b)"),
            procedure("mcm", "Mínimo común múltiplo de dos positivos.", "AX = a, DX = b", "DX:AX = mcm(a, b)"),
            procedure(
                "redfrac",
                "Reduce una fracción; el signo queda en el numerador.",
                "AX = numerador, DX = denominador",
                "AX = numerador, DX = denominador",
            ),
        ],
    },
    LibraryModule {
        file: "DOS_MAC.INC",
        summary: "Macros del DOS (Tema 8). Las incluyen STR_IO3 y CADNUM.",
        origin: Origin::Guide,
        procs: &[
            procedure("aputchar", "Macro: despliega un carácter. Cambia AH y AL.", "DL = carácter", "nada"),
            procedure("agetchar", "Macro: lee un carácter con eco. Cambia AH.", "nada", "AL = carácter"),
        ],
    },
];

const IO: &str = "STR_IO3.ASM";
const STRING: &str = "STRING.ASM";
const STRING2: &str = "STRING2.ASM";
const ASCII_N: &str = "ASCII_N.ASM";
const CADNUM: &str = "CADNUM.ASM";
const FRACCION: &str = "FRACCION.ASM";

const fn case(input: &'static [&'static str], expected: &'static [&'static str]) -> Case {
    Case { input, expected }
}

pub const EXERCISES: &[Exercise] = &[
    // ---------------- Nivel 1: cadenas ----------------
    Exercise {
        id: "EX01",
        level: 1,
        title: "Invertir una cadena",
        statement: "Lee una cadena y despliega \" = \" seguido de la cadena invertida. La inversión la hace el procedimiento invierte, en el módulo INVIERTE.",
        example: "hola mundo = odnum aloh",
        module: "INVIERTE.ASM",
        procs: &[procedure(
            "invierte",
            "Invierte una cadena terminada en 0 en su lugar.",
            "SI = cadena",
            "SI = cadena (invertida)",
        )],
        library: &[IO, STRING],
        hints: &[
            "astrrev de STRING ya invierte una cadena, pero en el examen se pide que escribas tu propio procedimiento. Sí puedes usar astrlen para saber dónde termina.",
            "Usa dos índices: uno al inicio y otro en el último carácter. Intercambia y acércalos hasta que se crucen.",
        ],
        cases: &[
            case(&["hola mundo"], &["= odnum aloh"]),
            case(&["Ensamblador"], &["= rodalbmasnE"]),
            case(&["a"], &["= a"]),
            case(&["anita lava"], &["= aval atina"]),
        ],
        match_case: true,
    },
    Exercise {
        id: "EX02",
        level: 1,
        title: "Palíndromo",
        statement: "Lee una frase y despliega \" = SI es palindromo\" o \" = NO es palindromo\". No cuentan los espacios ni las mayúsculas. La decisión la toma el procedimiento espalin, en el módulo PALIN.",
        example: "Anita lava la tina = SI es palindromo",
        module: "PALIN.ASM",
        procs: &[procedure(
            "espalin",
            "Dice si la cadena es palíndromo (sin contar espacios ni mayúsculas).",
            "SI = cadena",
            "AX = 1 si es palíndromo, 0 si no",
        )],
        library: &[IO, STRING],
        hints: &[
            "Con astrupr pasas todo a mayúsculas y ya no importa si escribieron «Anita» o «anita».",
            "Compara el primer carácter con el último, el segundo con el penúltimo… Si en un extremo hay un espacio, salta sólo ese índice y vuelve a comparar.",
        ],
        cases: &[
            case(&["Anita lava la tina"], &["= SI es palindromo"]),
            case(&["hola"], &["= NO es palindromo"]),
            case(&["reconocer"], &["= SI es palindromo"]),
            case(&["ab"], &["= NO es palindromo"]),
        ],
        match_case: false,
    },
    Exercise {
        id: "EX03",
        level: 1,
        title: "Tipo título",
        statement: "Lee una frase y despliega \" = \" seguido de la frase con la primera letra de cada palabra en mayúscula y las demás en minúscula. La conversión la hace el procedimiento atitulo, en el módulo TITULO.",
        example: "hOLA mundo cruel = Hola Mundo Cruel",
        module: "TITULO.ASM",
        procs: &[procedure(
            "atitulo",
            "Primera letra de cada palabra en mayúscula, las demás en minúscula.",
            "SI = cadena",
            "SI = cadena (convertida)",
        )],
        library: &[IO, STRING, STRING2],
        hints: &[
            "astrlwr (STRING2, no viene en el PDF) pasa toda la cadena a minúsculas; después sólo tienes que subir algunas letras.",
            "Una letra va en mayúscula si el carácter anterior es un espacio o si es la primera de la cadena. Guarda el carácter anterior en un registro.",
            "Entre 'a' y 'A' hay 20h: restar 'a'-'A' convierte a mayúscula.",
        ],
        cases: &[
            case(&["hola mundo cruel"], &["= Hola Mundo Cruel"]),
            case(&["hOLA mUNDO"], &["= Hola Mundo"]),
            case(&["ensamblador 8086"], &["= Ensamblador 8086"]),
        ],
        match_case: true,
    },
    Exercise {
        id: "EX04",
        level: 1,
        title: "Contar vocales, consonantes y dígitos",
        statement: "Lee una cadena y despliega cuántas vocales, consonantes y dígitos tiene, con el formato \" = 4 vocales, 5 consonantes, 4 digitos\". El conteo lo hace el procedimiento cuenta, en el módulo CUENTA.",
        example: "Hola Mundo 2026 = 4 vocales, 5 consonantes, 4 digitos",
        module: "CUENTA.ASM",
        procs: &[procedure(
            "cuenta",
            "Cuenta las vocales, consonantes y dígitos de la cadena.",
            "SI = cadena",
            "AX = vocales, BX = consonantes,\nCX = digitos",
        )],
        library: &[IO, STRING2, CADNUM],
        hints: &[
            "aputi (CADNUM, no viene en el PDF) despliega un número en decimal sin sufijo: con él escribes cada conteo.",
            "Para saber si una letra es vocal, ten una cadena 'AEIOUaeiou' y búscala con astrchr (STRING2): si CF = 0, es vocal.",
            "Una letra es consonante si está entre 'A' y 'Z' (o 'a' y 'z') y no es vocal. Lo demás (espacios, signos) no se cuenta.",
        ],
        cases: &[
            case(&["Hola Mundo 2026"], &["= 4 vocales, 5 consonantes, 4 digitos"]),
            case(&["AEIOU xyz"], &["= 5 vocales, 3 consonantes, 0 digitos"]),
            case(&["123"], &["= 0 vocales, 0 consonantes, 3 digitos"]),
        ],
        match_case: false,
    },
    Exercise {
        id: "EX05",
        level: 1,
        title: "Contar palabras",
        statement: "Lee una frase y despliega cuántas palabras tiene. Las palabras están separadas por uno o más espacios (también puede haber espacios al inicio y al final). Despliega \" = 1 palabra\" si es una y \" = N palabras\" si no. El conteo lo hace el procedimiento cuentapal, en el módulo PALABRAS.",
        example: "el gato   come = 3 palabras",
        module: "PALABRAS.ASM",
        procs: &[procedure("cuentapal", "Cuenta las palabras de la cadena.", "SI = cadena", "CX = numero de palabras")],
        library: &[IO, CADNUM],
        hints: &[
            "aputi (CADNUM, no viene en el PDF) despliega el número de palabras.",
            "Cuenta los inicios de palabra: un carácter que no es espacio y cuyo anterior sí es espacio (o es el primero de la cadena).",
        ],
        cases: &[
            case(&["el gato come"], &["= 3 palabras"]),
            case(&["  muchos   espacios  aqui "], &["= 3 palabras"]),
            case(&["uno"], &["= 1 palabra"]),
            case(&[""], &["= 0 palabras"]),
        ],
        match_case: false,
    },
    Exercise {
        id: "EX06",
        level: 1,
        title: "Cifrado César",
        statement: "La entrada es \"texto,desplazamiento\". Despliega \" = \" seguido del texto cifrado: cada letra se recorre ese número de lugares en el alfabeto, dando la vuelta de la Z a la A (y de la z a la a); los demás caracteres no cambian. El desplazamiento puede ser negativo o mayor que 26. Si falta la coma, despliega \" = error: falta la coma\". El cifrado lo hace el procedimiento cesar, en el módulo CESAR.",
        example: "HOLA,3 = KROD",
        module: "CESAR.ASM",
        procs: &[procedure(
            "cesar",
            "Cifra la cadena recorriendo cada letra d lugares.",
            "SI = cadena, AX = desplazamiento d",
            "SI = cadena (cifrada)",
        )],
        library: &[IO, STRING2, CADNUM],
        hints: &[
            "astrchr (STRING2) te da la dirección de la coma. Pon un 0 ahí para cortar el texto y lee el desplazamiento con asacanum (CADNUM) a partir del carácter siguiente.",
            "Lleva primero el desplazamiento al rango 0..25: el residuo de idiv entre 26, y si queda negativo súmale 26.",
            "Para cada letra: resta la base ('A' o 'a'), suma d, si llega a 26 réstale 26 y vuelve a sumar la base.",
        ],
        cases: &[
            case(&["HOLA,3"], &["= KROD"]),
            case(&["xyz,2"], &["= zab"]),
            case(&["Hola Mundo,1"], &["= Ipmb Nvoep"]),
            case(&["KROD,-3"], &["= HOLA"]),
            case(&["abc,29"], &["= def"]),
            case(&["sin coma"], &["= error: falta la coma"]),
        ],
        match_case: true,
    },
    // ---------------- Nivel 2: cadena → número → cadena ----------------
    Exercise {
        id: "EX07",
        level: 2,
        title: "Reducir una fracción (Euclides)",
        statement: "Lee una fracción \"a/b\" y despliega \" = \" y la fracción reducida a su mínima expresión, con el signo en el numerador. Si el denominador es 0, despliega \" = error: denominador 0\". El módulo EUCLIDES tiene mcd (algoritmo de Euclides) y redfrac, como en el Tema 6.",
        example: "6/12 = 1/2",
        module: "EUCLIDES.ASM",
        procs: &[
            procedure(
                "mcd",
                "Máximo común divisor por el algoritmo de Euclides:\nwhile(b != 0) { r = a % b; a = b; b = r; }",
                "AX = a, DX = b",
                "AX = mcd(a, b) (positivo)",
            ),
            procedure(
                "redfrac",
                "Reduce la fracción dividiendo entre el mcd.",
                "AX = numerador, DX = denominador",
                "AX = numerador, DX = denominador",
            ),
        ],
        library: &[IO, CADNUM],
        hints: &[
            "asacanum (CADNUM, no viene en el PDF) lee el numerador y deja SI en la '/'. Avanza SI una posición y vuelve a llamarlo para el denominador.",
            "Para desplegar el resultado: aputi(numerador), luego la cadena \"/\" y aputi(denominador).",
            "mcd trabaja con valores absolutos (neg si son negativos). En redfrac divide el numerador con idiv (tiene signo) y el denominador con div.",
        ],
        cases: &[
            case(&["6/12"], &["= 1/2"]),
            case(&["10/4"], &["= 5/2"]),
            case(&["7/13"], &["= 7/13"]),
            case(&["100/25"], &["= 4/1"]),
            case(&["-6/8"], &["= -3/4"]),
            case(&["5/0"], &["= error: denominador 0"]),
        ],
        match_case: false,
    },
    Exercise {
        id: "EX08",
        level: 2,
        title: "Operaciones con fracciones",
        statement: "Lee \"a/b op c/d\" (op es + - * o /, puede haber espacios alrededor) y despliega \" = \" y el resultado reducido. El módulo ARITFRAC tiene addfrac, subfrac, mulfrac y divfrac con los parámetros del problema del Tema 6. Si op no es válido despliega \" = error: operacion\".",
        example: "1/2 + 1/3 = 5/6",
        module: "ARITFRAC.ASM",
        procs: &[
            procedure(
                "addfrac",
                "a/b + c/d = (a*d + c*b) / (b*d), reducida.",
                "AX = a, DX = b, BX = c, CX = d",
                "AX = numerador, DX = denominador",
            ),
            procedure(
                "subfrac",
                "a/b - c/d, reducida.",
                "AX = a, DX = b, BX = c, CX = d",
                "AX = numerador, DX = denominador",
            ),
            procedure(
                "mulfrac",
                "a/b * c/d = (a*c) / (b*d), reducida.",
                "AX = a, DX = b, BX = c, CX = d",
                "AX = numerador, DX = denominador",
            ),
            procedure(
                "divfrac",
                "(a/b) / (c/d) = (a*d) / (b*c), reducida.",
                "AX = a, DX = b, BX = c, CX = d",
                "AX = numerador, DX = denominador",
            ),
        ],
        library: &[IO, CADNUM, FRACCION],
        hints: &[
            "FRACCION (no viene en el PDF) ya tiene mcd, mcm y redfrac: cada operación sólo calcula numerador y denominador y llama a redfrac.",
            "Lee a, salta la '/', lee b; salta los espacios y toma el carácter de la operación; lee c, salta la '/', lee d. asacanum salta solo los espacios de antes de cada número.",
            "subfrac es addfrac con c negado, y divfrac es mulfrac con c y d intercambiados. Usa imul: los numeradores pueden ser negativos.",
        ],
        cases: &[
            case(&["1/2 + 1/3"], &["= 5/6"]),
            case(&["3/4 - 1/4"], &["= 1/2"]),
            case(&["2/3 * 3/4"], &["= 1/2"]),
            case(&["1/2 / 1/4"], &["= 2/1"]),
            case(&["1/4 - 3/4"], &["= -1/2"]),
        ],
        match_case: false,
    },
    Exercise {
        id: "EX09",
        level: 2,
        title: "MCD y MCM",
        statement: "Lee dos enteros positivos separados por un espacio y despliega \" = mcd X, mcm Y\". El módulo MCDMCM tiene mcd (algoritmo de Euclides) y mcm.",
        example: "12 18 = mcd 6, mcm 36",
        module: "MCDMCM.ASM",
        procs: &[
            procedure("mcd", "Máximo común divisor (Euclides).", "AX = a, DX = b", "AX = mcd(a, b)"),
            procedure("mcm", "Mínimo común múltiplo: a / mcd(a, b) * b.", "AX = a, DX = b", "DX:AX = mcm(a, b)"),
        ],
        library: &[IO, CADNUM],
        hints: &[
            "Llama dos veces a asacanum (CADNUM): la segunda empieza donde terminó la primera y salta el espacio sola.",
            "Divide antes de multiplicar (a / mcd * b) para que el producto no se desborde. mcm puede llamar a mcd.",
        ],
        cases: &[
            case(&["12 18"], &["= mcd 6, mcm 36"]),
            case(&["7 5"], &["= mcd 1, mcm 35"]),
            case(&["100 75"], &["= mcd 25, mcm 300"]),
            case(&["9 9"], &["= mcd 9, mcm 9"]),
        ],
        match_case: false,
    },
    Exercise {
        id: "EX10",
        level: 2,
        title: "Año bisiesto",
        statement: "Lee un año y despliega \" = bisiesto\" o \" = no bisiesto\". Un año es bisiesto si es divisible entre 4 pero no entre 100, a menos que sea divisible entre 400 (problema 1 del Tema 5). La decisión la toma esbisiesto, en el módulo BISIESTO.",
        example: "2024 = bisiesto",
        module: "BISIESTO.ASM",
        procs: &[procedure("esbisiesto", "Dice si el año es bisiesto.", "AX = año", "AX = 1 si es bisiesto, 0 si no")],
        library: &[IO, CADNUM],
        hints: &[
            "asacanum (CADNUM) convierte el año tecleado a número.",
            "Revisa primero la división entre 400, luego entre 100 y al final entre 4. Para 4 basta con test ax, 3.",
        ],
        cases: &[
            case(&["2024"], &["= bisiesto"]),
            case(&["1900"], &["= no bisiesto"]),
            case(&["2000"], &["= bisiesto"]),
            case(&["2023"], &["= no bisiesto"]),
        ],
        match_case: false,
    },
    Exercise {
        id: "EX11",
        level: 2,
        title: "Fibonacci",
        statement: "Lee n (0 ≤ n ≤ 23) y despliega \" = \" y el n-ésimo número de Fibonacci: Fib(0) = 0, Fib(1) = 1 y Fib(n) = Fib(n-1) + Fib(n-2) (problema 2 del Tema 5). El cálculo lo hace fibonacci, en el módulo FIB.",
        example: "10 = 55",
        module: "FIB.ASM",
        procs: &[procedure("fibonacci", "Calcula el n-ésimo número de Fibonacci.", "AX = n", "AX = Fib(n)")],
        library: &[IO, CADNUM],
        hints: &[
            "asacanum lee n y aputi despliega el resultado (los dos de CADNUM).",
            "No hace falta recursión: con un ciclo que guarde los dos anteriores basta. Para n = 0 y n = 1 regresa n.",
        ],
        cases: &[case(&["10"], &["= 55"]), case(&["0"], &["= 0"]), case(&["1"], &["= 1"]), case(&["23"], &["= 28657"])],
        match_case: false,
    },
    Exercise {
        id: "EX12",
        level: 2,
        title: "Centígrados ↔ Fahrenheit",
        statement: "Lee una temperatura con su unidad: un entero seguido de C o F (mayúscula o minúscula). Si es C, la convierte a Fahrenheit; si es F, a centígrados. Despliega \" = \" y el resultado con su unidad en mayúscula, con división entera. Si la unidad no es C ni F, despliega \" = error: unidad\". El módulo TEMPERA tiene cenfahr y fahrcen.",
        example: "100C = 212F\n212f = 100C",
        module: "TEMPERA.ASM",
        procs: &[
            procedure(
                "cenfahr",
                "F = C * 9 / 5 + 32 (con signo).",
                "AX = grados centigrados",
                "AX = grados Fahrenheit",
            ),
            procedure(
                "fahrcen",
                "C = (F - 32) * 5 / 9 (con signo).",
                "AX = grados Fahrenheit",
                "AX = grados centigrados",
            ),
        ],
        library: &[IO, CADNUM],
        hints: &[
            "asacanum (CADNUM) lee el número (con su signo) y deja SI en la unidad: el carácter [SI] es la C o la F.",
            "Para aceptar mayúscula y minúscula, apaga el bit 5 de la unidad (and al, 11011111b) y compara con 'C' y 'F'.",
            "Las temperaturas pueden ser negativas: usa imul e idiv.",
        ],
        cases: &[
            case(&["100C"], &["= 212F"]),
            case(&["-40C"], &["= -40F"]),
            case(&["212F"], &["= 100C"]),
            case(&["50f"], &["= 10C"]),
            case(&["37c"], &["= 98F"]),
            case(&["0F"], &["= -17C"]),
            case(&["25K"], &["= error: unidad"]),
        ],
        match_case: false,
    },
    Exercise {
        id: "EX13",
        level: 2,
        title: "Un número en tres bases y sus bits en 1",
        statement: "Lee un número sin signo en decimal (200 o 200d), binario (11001000b) o hexadecimal (C8h) y despliega \" = \" y el número en las tres bases, y cuántos bits en 1 tiene. El conteo lo hace cuentabits, en el módulo BITS.",
        example: "200 = 200d = 11001000b = C8h, 3 bits en 1",
        module: "BITS.ASM",
        procs: &[procedure(
            "cuentabits",
            "Cuenta los bits en 1 de una palabra.",
            "AX = numero",
            "CX = numero de bits en 1",
        )],
        library: &[IO, ASCII_N, STRING, CADNUM],
        hints: &[
            "aatoi (ASCII_N) entiende los sufijos d, b y h; aitoa escribe el número en la base que le pidas, ya con su sufijo.",
            "Escribe un pequeño procedimiento en tu programa principal que haga aitoa + aputs con la base en BX: lo usas tres veces.",
            "Recorre los 16 bits con shr ax, 1 y suma el acarreo con adc.",
        ],
        cases: &[
            case(&["200"], &["= 200d = 11001000b = C8h, 3 bits en 1"]),
            case(&["FFh"], &["= 255d = 11111111b = FFh, 8 bits en 1"]),
            case(&["0"], &["= 0d = 0b = 0h, 0 bits en 1"]),
            case(&["101b"], &["= 5d = 101b = 5h, 2 bits en 1"]),
        ],
        match_case: false,
    },
    Exercise {
        id: "EX14",
        level: 2,
        title: "Factores primos",
        statement: "Lee un entero n (1 ≤ n ≤ 32767) y despliega \" = \" y sus factores primos de menor a mayor separados por '*'. Si n es 1, despliega \" = 1\". La descomposición la hace factoriza, en el módulo FACTOR, que deja los factores en un arreglo.",
        example: "84 = 2*2*3*7",
        module: "FACTOR.ASM",
        procs: &[procedure(
            "factoriza",
            "Descompone n en factores primos, de menor a mayor.",
            "AX = n, DI = arreglo de palabras",
            "CX = numero de factores (0 si n = 1)",
        )],
        library: &[IO, CADNUM],
        hints: &[
            "asacanum lee n y aputi despliega cada factor (CADNUM).",
            "Prueba d = 2, 3, 4…: mientras d divida a n, guárdalo y divide n entre d; si no, d++. Termina cuando n llega a 1.",
            "Al desplegar, pon '*' antes de cada factor menos el primero.",
        ],
        cases: &[
            case(&["84"], &["= 2*2*3*7"]),
            case(&["97"], &["= 97"]),
            case(&["360"], &["= 2*2*2*3*3*5"]),
            case(&["1"], &["= 1"]),
        ],
        match_case: false,
    },
    // ---------------- Nivel 3: arreglos ----------------
    Exercise {
        id: "EX15",
        level: 3,
        title: "Mayor, menor y suma de una lista",
        statement: "Lee una lista de hasta 20 enteros con signo separados por espacios y despliega \" = mayor X, menor Y, suma Z\". Si no hay números, despliega \" = error: no hay datos\". El módulo ESTAD tiene mayor, menor y suma.",
        example: "34 7 -2 21 = mayor 34, menor -2, suma 60",
        module: "ESTAD.ASM",
        procs: &[
            procedure(
                "mayor",
                "El mayor del arreglo (con signo).",
                "BX = arreglo, CX = numero de datos",
                "AX = el mayor",
            ),
            procedure(
                "menor",
                "El menor del arreglo (con signo).",
                "BX = arreglo, CX = numero de datos",
                "AX = el menor",
            ),
            procedure("suma", "La suma del arreglo.", "BX = arreglo, CX = numero de datos", "AX = la suma"),
        ],
        library: &[IO, CADNUM],
        hints: &[
            "Para pasar la cadena al arreglo, llama a asacanum (CADNUM) en un ciclo: cada vez lee el siguiente número; cuando regresa CF = 1 ya no hay más.",
            "Compara con signo: jl/jg, no jb/ja.",
        ],
        cases: &[
            case(&["34 7 -2 21"], &["= mayor 34, menor -2, suma 60"]),
            case(&["5"], &["= mayor 5, menor 5, suma 5"]),
            case(&["-1 -5 -3"], &["= mayor -1, menor -5, suma -9"]),
            case(&[""], &["= error: no hay datos"]),
        ],
        match_case: false,
    },
    Exercise {
        id: "EX16",
        level: 3,
        title: "Ordenar una lista",
        statement: "Lee una lista de hasta 20 enteros con signo separados por espacios y despliega \" = \" y la lista ordenada de menor a mayor, separada por espacios. El ordenamiento lo hace ordena, en el módulo ORDENA.",
        example: "34 7 21 3 = 3 7 21 34",
        module: "ORDENA.ASM",
        procs: &[procedure(
            "ordena",
            "Ordena el arreglo de menor a mayor (con signo).",
            "BX = arreglo, CX = numero de datos",
            "nada (el arreglo queda ordenado)",
        )],
        library: &[IO, CADNUM],
        hints: &[
            "Lee los números con asacanum en un ciclo hasta que regrese CF = 1, y despliégalos con aputi (CADNUM).",
            "Ordenamiento por selección: para cada posición i busca el menor de datos[i..n-1] y lo intercambias con datos[i] (como en EJ13 de la guía).",
        ],
        cases: &[
            case(&["34 7 21 3"], &["= 3 7 21 34"]),
            case(&["5 -1 0"], &["= -1 0 5"]),
            case(&["9 8 7 6 5 4 3 2 1"], &["= 1 2 3 4 5 6 7 8 9"]),
        ],
        match_case: false,
    },
    Exercise {
        id: "EX17",
        level: 3,
        title: "Búsqueda binaria interactiva",
        statement: "Problema 1 del Tema 8 (DEMO_OB2). El programa pide \"Datos: \" y lee una lista de hasta 20 enteros, la ordena y entra en un ciclo: pide \"Dato a buscar: \" y despliega \" = posicion P\" (en el arreglo ya ordenado, contando desde 0) o \" = no se encuentra\"; luego pregunta \"Otro? (s/n): \" y termina cuando la respuesta empieza con n o N. El módulo ORD_BBIN tiene ordena y bbinaria; bbinaria regresa la primera ocurrencia.",
        example: "Datos: 5 1 9 3 7\nDato a buscar: 7 = posicion 3\nOtro? (s/n): s\nDato a buscar: 4 = no se encuentra\nOtro? (s/n): n",
        module: "ORD_BBIN.ASM",
        procs: &[
            procedure(
                "ordena",
                "Ordena el arreglo de menor a mayor (con signo).",
                "BX = arreglo, CX = numero de datos",
                "nada (el arreglo queda ordenado)",
            ),
            procedure(
                "bbinaria",
                "Búsqueda binaria de la primera ocurrencia de llave.",
                "AX = llave, BX = arreglo,\nCX = numero de datos",
                "AX = posicion (desde 0) o -1",
            ),
        ],
        library: &[IO, CADNUM],
        hints: &[
            "Lee la lista con asacanum en un ciclo (CADNUM). Para cada pregunta usa agets y vuelve a llamar a asacanum.",
            "Para la primera ocurrencia: izq = 0, der = n; mientras izq < der, medio = (izq + der) / 2; si datos[medio] < llave, izq = medio + 1, si no der = medio. Al final revisa si datos[izq] == llave.",
            "Como STR_IO3 no despliega el Enter, empieza cada pregunta con CR, LF (13, 10) para pasar a la siguiente línea.",
        ],
        cases: &[
            case(&["5 1 9 3 7", "7", "s", "4", "n"], &["= posicion 3", "= no se encuentra"]),
            case(
                &["10 20 30", "10", "s", "30", "s", "25", "N"],
                &["= posicion 0", "= posicion 2", "= no se encuentra"],
            ),
            case(&["2 2 2 1", "2", "n"], &["= posicion 1"]),
        ],
        match_case: false,
    },
    Exercise {
        id: "EX18",
        level: 3,
        title: "Calculadora en tres bases",
        statement: "Problema 2 del Tema 8 (CALCULA2). Lee \"dato1 op dato2\" con un espacio a cada lado de op (+ - * /); los datos son palabras sin signo en decimal, binario (b) o hexadecimal (h). Despliega \" = \" y el resultado en las tres bases. Si se divide entre 0 despliega \" = error: division entre 0\" y si la operación no es válida \" = error: operacion\". El módulo CALCULA tiene sscan y sprint, como en el Tema 7.",
        example: "36h + 156d = 210d = 11010010b = D2h",
        module: "CALCULA.ASM",
        procs: &[
            procedure(
                "sscan",
                "Saca de la cadena los dos datos y la operación.",
                "SI = cadena",
                "AX = dato1, BX = dato2,\nCX = operacion",
            ),
            procedure(
                "sprint",
                "Forma la cadena \"n en decimal = n en binario = n en hex\".",
                "AX = n, SI = cadena destino",
                "nada (la cadena queda en [SI])",
            ),
        ],
        library: &[IO, ASCII_N, STRING],
        hints: &[
            "aatoi (ASCII_N) necesita una cadena que sólo tenga el número: en sscan pon un 0 en el espacio que sigue a dato1 y llama a aatoi; dato2 empieza dos caracteres después de la operación.",
            "En sprint usa aitoa tres veces (bases 10, 2 y 16) y astrcat (STRING) para agregar \" = \" entre ellas.",
            "El programa principal hace la operación según CL. Revisa que el divisor no sea 0 antes de div.",
        ],
        cases: &[
            case(&["36h + 156d"], &["= 210d = 11010010b = D2h"]),
            case(&["100 - 1"], &["= 99d = 1100011b = 63h"]),
            case(&["1010b * 11b"], &["= 30d = 11110b = 1Eh"]),
            case(&["FFh / 10h"], &["= 15d = 1111b = Fh"]),
            case(&["5 / 0"], &["= error: division entre 0"]),
        ],
        match_case: false,
    },
];
