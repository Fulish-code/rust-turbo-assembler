# Rust Turbo Assembler

<p align="center"><img src="assets/icon-256.png" alt="Ícono de Rust Turbo Assembler" width="128"></p>

**Instalar:** [Linux](#instalar-linux) · [macOS](#instalar-macos-intel-y-apple-silicon) ·
[Windows](#instalar-windows-1011) — en Linux y macOS es pegar una línea en la Terminal;
en Windows, [⬇ descargar el instalador](https://github.com/Fulish-code/rust-turbo-assembler/releases/latest/download/rust-tasm-windows-setup.exe).

Port multiplataforma (Linux, macOS y Windows) del **GUI Turbo Assembler** de Lakhya Jyoti Nath
([ljnath/GUI-Turbo-Assembler](https://github.com/ljnath/GUI-Turbo-Assembler)),
reescrito desde cero en **Rust** con [egui](https://github.com/emilk/egui).

Igual que el original, ejecuta las herramientas reales de Borland de 16 bits
(**TASM 4.1, TLINK 7.1 y Turbo Debugger 5.0**) dentro de **DOSBox**. Así,
el ensamblado, el enlazado y la depuración con TD funcionan exactamente como en
Windows.

## Cómo funciona

Escribe tu programa en el editor (con colores para la sintaxis de TASM) y usa los
botones de la barra: **Ensamblar** (TASM), **Construir** (TLINK), **▶ Ejecutar** y
**TD** (Turbo Debugger). La ventana *Salida* muestra los mensajes de las herramientas;
un clic en un error te lleva a su línea.

![El editor con el programa «Hola mundo» recién construido](capturas/editor.png)

Al **ejecutar**, el programa corre en una ventana de DOSBox:

![El programa despliega «Hola mundo»](capturas/hola-mundo.png)

Con **TD** se abre el Turbo Debugger real con tu código fuente: F8 avanza una
instrucción, F7 entra a los procedimientos, Alt+F5 muestra la pantalla del programa y
*View › Variables* muestra las variables.

![Turbo Debugger depurando HOLA.ASM, a punto de ejecutar int 21h](capturas/td.png)

El programa «Hola mundo» está en **📝 Códigos TASM › Hola mundo**, junto con los
programas del manual por capítulo.

## Instalar (Linux)

Abre una **Terminal**, pega esta línea y presiona Enter:

```bash
curl -fsSL https://raw.githubusercontent.com/Fulish-code/rust-turbo-assembler/main/instalar.sh | bash
```

Eso es todo. El instalador:

- descarga el programa ya compilado (funciona en Ubuntu 20.04+, Debian 11+, Mint, Fedora, Arch…);
- incluye Turbo Assembler, Turbo Linker, Turbo Debugger y los manuales;
- instala **DOSBox Staging** si no lo tienes, sin pedir contraseña. En
  sistemas anteriores a Ubuntu 22.04 / Debian 12 (por ejemplo Ubuntu 20.04 o
  Debian 11) DOSBox Staging no funciona: ahí el instalador usa el DOSBox de tu
  sistema y **sí te pide tu contraseña** una vez para instalarlo;
- crea el acceso en el menú de aplicaciones, con su ícono, y te pregunta si
  quieres también un **ícono en el Escritorio**.

No necesita permisos de administrador. Para desinstalar:

```bash
curl -fsSL https://raw.githubusercontent.com/Fulish-code/rust-turbo-assembler/main/instalar.sh | bash -s -- --quitar
```

**Sin internet:** descarga `rust-tasm-linux-x86_64.tar.gz` de la página de
[Releases](https://github.com/Fulish-code/rust-turbo-assembler/releases),
descomprímelo y ejecuta `./instalar.sh` dentro de la carpeta.

## Instalar (macOS, Intel y Apple Silicon)

Abre la app **Terminal** (Aplicaciones › Utilidades › Terminal), pega esta línea y presiona Enter:

```bash
curl -fsSL https://raw.githubusercontent.com/Fulish-code/rust-turbo-assembler/main/instalar-macos.sh | bash
```

El instalador:

- instala la app, con su ícono, en tu carpeta Aplicaciones (sin pedir contraseña);
- incluye Turbo Assembler, Turbo Linker, Turbo Debugger y los manuales;
- descarga **DOSBox Staging** si no lo tienes (en macOS 11 usa la versión 0.82.2,
  la última compatible) y comprueba que arranque;
- te pregunta si quieres un **ícono en el Escritorio** y abre el programa al terminar.

Después búscalo en Launchpad como "Rust Turbo Assembler". Requiere macOS 11 o superior.
Para desinstalar:

```bash
curl -fsSL https://raw.githubusercontent.com/Fulish-code/rust-turbo-assembler/main/instalar-macos.sh | bash -s -- --quitar
```


## Instalar (Windows 10/11)

1. Descarga [**rust-tasm-windows-setup.exe**](https://github.com/Fulish-code/rust-turbo-assembler/releases/latest/download/rust-tasm-windows-setup.exe).
2. Ábrelo. Si Windows muestra "Windows protegió su PC", haz clic en
   **Más información › Ejecutar de todas formas** (el instalador no está firmado).
3. Sigue los pasos. El instalador te pregunta si quieres un **acceso directo en
   el Escritorio**; siempre crea uno en el menú Inicio.

Incluye Turbo Assembler, Turbo Linker, Turbo Debugger, los manuales y
**DOSBox Staging**: no hay que instalar nada más. Se instala en tu carpeta de
usuario sin pedir contraseña de administrador. Para desinstalar: Configuración ›
Aplicaciones › Rust Turbo Assembler › Desinstalar.

## Compilar desde el código

```bash
cargo run --release      # Rust 1.85+
./empaquetar.sh          # crea dist/rust-tasm-linux-x86_64.tar.gz (requiere zig + cargo-zigbuild)
./empaquetar-macos.sh    # crea dist/rust-tasm-macos.zip (en macOS)
./empaquetar-windows.ps1 # crea dist/rust-tasm-windows-setup.exe (en Windows, requiere Inno Setup 6)
cargo test -- --include-ignored   # incluye pruebas con DOSBox real
```

El programa busca `BIN/` (herramientas Turbo) y `docs/` (manuales) junto al
ejecutable o en una carpeta superior, y DOSBox en el PATH o en `dosbox-staging/`
(Linux) o `dosbox\` (Windows) junto al ejecutable. Al subir una etiqueta `vX.Y.Z`,
GitHub Actions compila los tres sistemas, prueba los instaladores y adjunta los
paquetes a la versión.

## Funciones (las mismas del original)

| Original (GUI Turbo Assembler 5.x) | Aquí |
|---|---|
| Editor con números de línea, resaltado, deshacer/rehacer | ✔ (TASM/MASM, 8086–486, x87) |
| Pestañas acoplables, diseño guardado | ✔ (egui_dock) |
| Ensamblar / Construir / Ejecutar / Depurar (TD) | ✔ mismos mensajes y preguntas ("¿guardar y continuar?", "no se ha ensamblado…") |
| Ensamblado silencioso (sin ventana) | ✔ DOSBox sin ventana; si no se puede, abre la ventana sola |
| Assembly Launcher ("Press any key to exit…") | ✔ (opción en Preferencias) |
| Ventana de salida con errores | ✔ y además: clic en un error → salta a la línea; línea marcada en el editor |
| Terminal con historial | ✔ (TASM, TLINK, TD, DIR… dentro de DOSBox) |
| Buscar/Reemplazar, Ir a línea, comentar, mover líneas, mayúsculas/minúsculas, zoom | ✔ |
| Archivos recientes (20), restaurar sesión, arrastrar y soltar | ✔ |
| Propiedades de archivo, abrir carpeta, imprimir | ✔ (imprimir abre una vista lista para imprimir en el navegador) |
| Temas Azul / Oscuro / Claro + editor claro/oscuro | ✔ |
| Idiomas (EN, FR, DE, PL, RU, HI, ZH-HANT) | ✔ los mismos `.lang` + **español** |
| Argumentos personalizados de TASM/TLINK | ✔ (predeterminados `/zi` y `/v` para depurar) |
| Reglas de nombre DOS (8 caracteres, sin espacios) | ✔ y además: los nombres largos o con acentos se convierten solos (`programa1.asm` → `PROGRAMA.ASM` para DOS; el `.EXE` queda como `PROGRAMA1.EXE`) |
| Acentos en TD | ✔ los comentarios en UTF-8 se pasan a la página de DOS (437), así TD muestra «ó» y no «├│» |
| Programación modular | ✔ un programa con `extrn` se enlaza solo con los módulos de su carpeta que lo exportan con `public` (p. ej. `TLINK PRINCIPA MODULO`); un módulo secundario o un `.INC` explica desde qué programa se usa |
| Ejemplos | ✔ 8 ejemplos comentados en español, en el modo IDEAL del manual |
| Manual de TASM | ✔ botón **📖 Manual TASM** (completo, con los 9 capítulos, o por capítulo) |
| Buscar actualizaciones | ✔ botón **🔄 Actualizar**: consulta la última Release de GitHub y, si hay una nueva, la instala con el mismo instalador (Linux/macOS) o abre el `setup.exe` (Windows) |
| Programas del manual | ✔ botón **📝 Códigos TASM**: los programas, procedimientos y macros del manual por capítulo, probados con TASM 4.1 (se copian a `Documentos/Ejemplos_Manual` para editarlos) |
| Guía de estudio | ✔ **📖 Manual TASM › 📘 Guía de estudio**: los Temas 4 a 9 en una página HTML (sintaxis, ejemplos explicados, errores comunes, referencia rápida y ejercicios con soluciones). Sus programas, probados con TASM 4.1, están en **📝 Códigos TASM › 📘 Guía de estudio** (se copian a `Documentos/Guia_de_estudio`; los de varios módulos se enlazan solos) |
| Simulador de examen | ✔ botón **🎓 Examen**: 31 ejercicios en tres niveles (cadenas, cadenas y números, arreglos) como los del examen, 13 de ellos sacados de las prácticas y tareas del curso (bits, nibles, paridad, rotaciones, restas sucesivas, productos de 32 bits…): leer una cadena, analizarla y desplegar el resultado en la misma línea (`6/12 = 1/2`), con el algoritmo en un módulo aparte. Cada uno trae enunciado, la interfaz de los procedimientos, pistas (los módulos que puedes usar, incluidos los que no vienen en el PDF: `STR_IO3`, `CADNUM`, `STRING2` y `FRACCION`), cronómetro, solución y **Comprobar**, que ejecuta el programa con varios casos de prueba en DOSBox (se trabaja en `Documentos/Examen`) |
| Tabla ASCII | ✔ botón **🔣 ASCII**: los 256 códigos (0-127 y 128-255 de la página 437) con su valor decimal y hexadecimal; un clic copia el carácter o el número |

No se portaron porque dependen de servidores del autor original: buscar
actualizaciones, donaciones y estadísticas de uso. El modo de 32 bits
(TASM32/TLINK32/TD32) tampoco, porque son programas de Windows y no de DOS.

## Atajos

`Alt+F9` ensamblar · `F6` construir · `F9` ensamblar y construir ·
`Ctrl+F9` ensamblar, construir y ejecutar · `Shift+F9` ejecutar · `F8` depurar con TD ·
`Ctrl+F/H/G` buscar/reemplazar/ir a línea · `Ctrl+/` comentar · `Alt+↑/↓` mover líneas.

## Estructura

```
src/
  main.rs        arranque, ventana, ícono
  app.rs         interfaz: menús, barra, pestañas, diálogos, flujo de acciones
  editor.rs      editor de código (números de línea, marcas, operaciones)
  highlight.rs   resaltado de sintaxis TASM
  toolchain.rs   TASM → TLINK → ejecutar → TD; lectura de errores; módulos e .INC
  stage.rs       copia de trabajo para DOS: nombres 8.3 y acentos en la página 437
  dosbox.rs      detección y ejecución de DOSBox (C: BIN, D: copia de trabajo, E: intercambio)
  config.rs      preferencias y sesión (~/.config/rust-tasm)
  i18n.rs        idiomas (.lang del original)
  exam.rs        simulador de examen: plantillas y corrección (exam/catalog.rs: ejercicios)
  app/exam_panel.rs  pestaña Examen
  ascii.rs       tabla ASCII
  theme.rs       temas Azul/Oscuro/Claro
  update.rs      botón Actualizar (última Release de GitHub + instalador)
  devshot.rs     capturas de pantalla para pruebas (RTASM_SHOT=archivo.png)
assets/          ícono (PNG 1024/256 px, .ico de Windows)
windows/         script de Inno Setup del instalador de Windows
BIN/             TASM, TLINK, TD (+ RTM, DPMI16BI, TDHELP) de Borland
docs/            manual de TASM en PDF, sus programas (docs/Ejemplos_Manual)
                 la guía de estudio (docs/Guia_de_estudio) y el examen
                 (docs/Examen: biblioteca nueva y soluciones)
locales/         idiomas
examples/        programas de ejemplo
capturas/        imágenes de este README
```

## Licencia

GPL-3.0, igual que el original. Turbo Assembler, Turbo Linker y Turbo Debugger
son © Borland International y se incluyen tal como venían en el GUI Turbo
Assembler original.

---

Desarrollado por **Fulish-code**. Herramientas utilizadas: Rust, egui, DOSBox Staging e Inno Setup.

[Claude](https://claude.com) (Anthropic) se usó solo como herramienta de apoyo durante el desarrollo.
