//! Simulador de examen: catálogo de ejercicios, plantillas y corrección de las
//! salidas.
//!
//! Cada ejercicio pide un programa principal (`EX07.ASM`) y un módulo aparte
//! (`EUCLIDES.ASM`) que escribe el alumno. En la carpeta del ejercicio se
//! copian además los módulos de biblioteca que puede usar (los del manual y
//! los que se agregaron para el examen). La corrección ejecuta el programa con
//! la entrada redirigida desde un archivo y busca los resultados en la salida.

mod catalog;

pub use catalog::{EXERCISES, LIBRARY};
use std::path::{Path, PathBuf};
use std::time::Duration;

/// Interfaz de un procedimiento (o macro): qué recibe y qué regresa.
pub struct Procedure {
    pub name: &'static str,
    pub summary: &'static str,
    pub params: &'static str,
    pub returns: &'static str,
}

/// Un caso de prueba: las líneas que se teclean y los resultados que deben
/// aparecer, en orden.
pub struct Case {
    pub input: &'static [&'static str],
    pub expected: &'static [&'static str],
}

impl Case {
    /// Lo que se redirige a la entrada del programa: cada línea termina con
    /// Enter (CR), como si se tecleara.
    pub fn input_bytes(&self) -> Vec<u8> {
        self.input.iter().flat_map(|line| line.bytes().chain(*b"\r")).collect()
    }
}

pub struct Exercise {
    /// También es el nombre del programa principal (`EX07` → `EX07.ASM`).
    pub id: &'static str,
    pub level: u8,
    pub title: &'static str,
    pub statement: &'static str,
    /// Cómo se ve en pantalla una ejecución.
    pub example: &'static str,
    /// Módulo que escribe el alumno.
    pub module: &'static str,
    pub procs: &'static [Procedure],
    /// Módulos de biblioteca que se copian a la carpeta (sin `DOS_MAC.INC`,
    /// que siempre se copia).
    pub library: &'static [&'static str],
    pub hints: &'static [&'static str],
    pub cases: &'static [Case],
    /// Si las mayúsculas cuentan al comparar (p. ej. en «tipo título»).
    pub match_case: bool,
}

/// Dónde está el archivo de biblioteca dentro de `docs`.
#[derive(Clone, Copy, PartialEq, Eq)]
pub enum Origin {
    /// Biblioteca de la guía de estudio (los procedimientos del manual).
    Guide,
    /// Agregado para el examen: no viene en el PDF.
    Exam,
}

pub struct LibraryModule {
    pub file: &'static str,
    pub summary: &'static str,
    pub origin: Origin,
    pub procs: &'static [Procedure],
}

/// Archivo de macros que necesitan STR_IO3 y CADNUM.
const ALWAYS_COPIED: &str = "DOS_MAC.INC";
const EXAM_DIR: &str = "Examen";

impl LibraryModule {
    pub fn source(&self, docs: &Path) -> PathBuf {
        match self.origin {
            Origin::Guide => docs.join("Guia_de_estudio").join("codigo").join(self.file),
            Origin::Exam => docs.join(EXAM_DIR).join("biblioteca").join(self.file),
        }
    }
}

pub fn library_module(file: &str) -> Option<&'static LibraryModule> {
    LIBRARY.iter().find(|m| m.file.eq_ignore_ascii_case(file))
}

impl Exercise {
    pub fn main_file(&self) -> String {
        format!("{}.ASM", self.id)
    }

    /// Archivos de biblioteca que se copian a la carpeta del ejercicio.
    pub fn library_files(&self) -> impl Iterator<Item = &'static str> + '_ {
        self.library.iter().copied().chain([ALWAYS_COPIED])
    }

    /// Módulos que el alumno puede usar (para la pista), sin el de macros.
    pub fn library_modules(&self) -> impl Iterator<Item = &'static LibraryModule> + '_ {
        self.library.iter().filter_map(|f| library_module(f))
    }

    pub fn time_limit(&self) -> Duration {
        Duration::from_secs(match self.level {
            1 => 30 * 60,
            2 => 45 * 60,
            _ => 60 * 60,
        })
    }
}

/// Carpeta de las soluciones de un ejercicio dentro de `docs`.
pub fn solution_dir(docs: &Path, ex: &Exercise) -> PathBuf {
    docs.join(EXAM_DIR).join("soluciones").join(ex.id)
}

/// Cabecera de comentario con la interfaz de un procedimiento, en el estilo
/// del manual.
fn procedure_header(p: &Procedure) -> String {
    let field = |label: &str, text: &str| {
        let mut out = String::new();
        for (i, line) in text.lines().enumerate() {
            let prefix = if i == 0 { label } else { "" };
            out.push_str(&format!("; {prefix:<14}{line}\n"));
        }
        out
    };
    format!(
        ";{rule}\n; {name}\n;\n; {summary}\n;\n{params}{returns};{rule}\n",
        rule = "*".repeat(58),
        name = p.name.to_uppercase(),
        summary = p.summary.replace('\n', "\n; "),
        params = field("Parametros:", p.params),
        returns = field("Regresa:", p.returns),
    )
}

/// Plantilla del módulo que escribe el alumno: exporta los procedimientos que
/// pide el ejercicio, cada uno vacío y con su interfaz.
pub fn module_template(ex: &Exercise) -> String {
    let names: Vec<&str> = ex.procs.iter().map(|p| p.name).collect();
    let mut text = format!(
        ";{rule}\n; {file}\n;\n; Modulo que escribes tu: {names}.\n;{rule}\n\n\
         ;****** CODIGO DE INICIO **********************************\n\n\
         \x20       ideal\n        dosseg\n        model small\n\n\
         ;****** CODIGO DEL MODULO *********************************\n\n\
         \x20       codeseg\n\n\
         \x20       public  {publics}\n\n\
         ;****** PROCEDIMIENTOS ************************************\n",
        rule = "*".repeat(58),
        file = ex.module,
        names = names.join(", "),
        publics = names.join(", "),
    );
    for p in ex.procs {
        text.push('\n');
        text.push_str(&procedure_header(p));
        text.push_str(&format!(
            "proc    {name}\n        ; Escribe aqui el procedimiento\n        ret\nendp    {name}\n",
            name = p.name
        ));
    }
    text.push_str("\n;****** CODIGO DE TERMINACION *****************************\n\n        end\n");
    text
}

/// Plantilla del programa principal: la estructura del manual, lista para
/// escribir el programa.
pub fn main_template(ex: &Exercise) -> String {
    let library: Vec<String> = ex.library_modules().map(|m| m.file.trim_end_matches(".ASM").to_string()).collect();
    format!(
        ";{rule}\n; {main}\n;\n; Examen: {title}\n;\n; Modulos: {id} (este), {module} (lo escribes tu) y los\n\
         ; de la biblioteca: {library}.\n;{rule}\n\n\
         ;****** CODIGO DE INICIO **********************************\n\n\
         \x20       ideal\n        dosseg\n        model small\n        stack 256\n\n\
         ;****** DECLARACION DE CONSTANTES SIMBOLICAS **************\n\n\
         TAMCAD  equ     81\n\n\
         ;****** VARIABLES DEL PROGRAMA ****************************\n\n\
         \x20       dataseg\n\n\
         codsal  db      0\ncadena  db      TAMCAD dup(0)\nsigual  db      ' = ', 0\n\n\
         ;****** CODIGO DEL PROGRAMA *******************************\n\n\
         \x20       codeseg\n\n\
         \x20       ; Declara con extrn los procedimientos que uses, p. ej.:\n\
         \x20       ; extrn   aputs: proc, agets: proc\n\n\
         inicio:\n\
         \x20       mov     ax, @data       ; Inicializa el segmento\n\
         \x20       mov     ds, ax          ; de datos y el segmento\n\
         \x20       mov     es, ax          ; extra\n\n\
         \x20       ; Escribe aqui tu programa\n\n\
         salir:\n        mov     ah, 04Ch\n        mov     al, [codsal]\n        int     21h\n\n\
         ;****** CODIGO DE TERMINACION *****************************\n\n        end     inicio\n",
        rule = "*".repeat(58),
        main = ex.main_file(),
        title = ex.title,
        id = ex.id,
        module = ex.module.trim_end_matches(".ASM"),
        library = library.join(", "),
    )
}

/// ¿Aparecen los resultados esperados en la salida del programa, en orden?
///
/// La salida incluye el eco de lo que se tecleó ("6/12 = 1/2"), así que basta
/// con que cada resultado aparezca después del anterior. Los espacios sobrantes
/// o faltantes no cuentan, pero un resultado no vale como parte de un número o
/// palabra más larga ("= 1/2" no está en "= 1/24").
pub fn case_passes(expected: &[&str], output: &str, match_case: bool) -> bool {
    let output = normalize(output, match_case);
    let mut from = 0;
    for want in expected {
        match find_whole(&output[from..], &normalize(want, match_case)) {
            Some(end) => from += end,
            None => return false,
        }
    }
    true
}

/// Une los espacios (y saltos de línea) en uno solo y quita los que van junto
/// a un signo: "6/12  =\r\n1/2" → "6/12=1/2".
fn normalize(text: &str, match_case: bool) -> String {
    let text = if match_case { text.to_string() } else { text.to_lowercase() };
    let words: Vec<&str> = text.split_whitespace().collect();
    let mut out = String::with_capacity(text.len());
    for (i, word) in words.iter().enumerate() {
        let joins_signs = |a: Option<char>, b: Option<char>| {
            a.is_some_and(|c| !c.is_alphanumeric()) || b.is_some_and(|c| !c.is_alphanumeric())
        };
        if i > 0 && !joins_signs(out.chars().last(), word.chars().next()) {
            out.push(' ');
        }
        out.push_str(word);
    }
    out
}

/// Posición donde termina la primera aparición de `needle` en `haystack` que
/// no sigue dentro de una palabra o número.
fn find_whole(haystack: &str, needle: &str) -> Option<usize> {
    haystack
        .match_indices(needle)
        .map(|(i, m)| i + m.len())
        .find(|&end| !haystack[end..].chars().next().is_some_and(char::is_alphanumeric))
}

#[cfg(test)]
mod tests {
    use super::*;

    #[test]
    fn passes_when_expected_follows_the_echoed_input() {
        assert!(case_passes(&["= 1/2"], "6/12 = 1/2", true));
    }

    #[test]
    fn fails_when_result_differs() {
        assert!(!case_passes(&["= 1/2"], "6/12 = 2/4", true));
    }

    #[test]
    fn a_longer_number_is_not_a_match() {
        assert!(!case_passes(&["= 1/2"], "6/12 = 1/24", true));
    }

    #[test]
    fn extra_or_missing_spaces_do_not_matter() {
        assert!(case_passes(&["= 3 palabras"], "el gato  =   3 palabras  ", true));
        assert!(case_passes(&["= 1/2"], "6/12=1/2", true));
    }

    #[test]
    fn case_is_ignored_only_when_asked() {
        assert!(case_passes(&["= SI es palindromo"], "ana = Si es palindromo", false));
        assert!(!case_passes(&["= Hola Mundo"], "hola mundo = hola mundo", true));
    }

    #[test]
    fn several_results_must_appear_in_order() {
        let out = "Datos: 5 1 9\nDato a buscar: 9 = posicion 2\nOtro? s\nDato a buscar: 4 = no se encuentra";
        assert!(case_passes(&["= posicion 2", "= no se encuentra"], out, true));
        assert!(!case_passes(&["= no se encuentra", "= posicion 2"], out, true));
    }

    #[test]
    fn line_breaks_count_as_spaces() {
        assert!(case_passes(&["= 5d = 101b"], "101b =\r\n5d = 101b", true));
    }

    #[test]
    fn each_input_line_ends_with_enter() {
        let case = Case { input: &["5 1 9", "s"], expected: &[] };
        assert_eq!(case.input_bytes(), b"5 1 9\rs\r");
    }

    #[test]
    fn module_template_exports_and_declares_every_procedure() {
        for ex in EXERCISES {
            let text = module_template(ex);
            let names: Vec<String> = ex.procs.iter().map(|p| p.name.to_uppercase()).collect();
            assert_eq!(crate::toolchain::publics(&text), names, "{}", ex.id);
            for p in ex.procs {
                assert!(text.contains(&format!("proc    {}", p.name)), "{}: falta {}", ex.id, p.name);
            }
            assert_eq!(
                crate::toolchain::source_kind(Path::new(ex.module), &text),
                crate::toolchain::SourceKind::Module
            );
        }
    }

    #[test]
    fn main_template_is_a_program() {
        for ex in EXERCISES {
            let text = main_template(ex);
            assert!(text.starts_with(";****"), "{}", ex.id);
            assert!(text.contains(&ex.main_file()), "{}", ex.id);
            let main = PathBuf::from(ex.main_file());
            assert_eq!(crate::toolchain::source_kind(&main, &text), crate::toolchain::SourceKind::Program);
        }
    }

    #[test]
    fn catalog_names_are_dos_names_and_unique() {
        let mut ids = std::collections::HashSet::new();
        for ex in EXERCISES {
            assert!(ids.insert(ex.id), "{} repetido", ex.id);
            assert!(crate::stage::is_dos_name(&ex.main_file()), "{}", ex.id);
            assert!(crate::stage::is_dos_name(ex.module), "{}", ex.module);
            assert!((1..=3).contains(&ex.level), "{}", ex.id);
            assert!(!ex.cases.is_empty() && !ex.procs.is_empty() && !ex.hints.is_empty(), "{}", ex.id);
            assert!(
                LIBRARY.iter().all(|m| !m.file.eq_ignore_ascii_case(ex.module)),
                "{} choca con la biblioteca",
                ex.id
            );
        }
    }

    fn docs() -> PathBuf {
        Path::new(env!("CARGO_MANIFEST_DIR")).join("docs")
    }

    #[test]
    fn every_library_file_exists() {
        for m in LIBRARY {
            assert!(m.source(&docs()).is_file(), "falta {}", m.file);
        }
    }

    /// La solución, con los archivos de biblioteca del ejercicio, define todo
    /// lo que importa y todo lo que incluye.
    #[test]
    fn every_solution_links_with_its_library() {
        for ex in EXERCISES {
            let dir = solution_dir(&docs(), ex);
            let mut texts = Vec::new();
            for f in [ex.main_file(), ex.module.to_string()] {
                let p = dir.join(&f);
                texts.push(std::fs::read_to_string(&p).unwrap_or_else(|_| panic!("falta {}", p.display())));
            }
            let mut files: Vec<String> = vec![ex.main_file(), ex.module.to_string()];
            for name in ex.library_files() {
                let m = library_module(name).unwrap_or_else(|| panic!("{}: {name} no está en LIBRARY", ex.id));
                texts.push(std::fs::read_to_string(m.source(&docs())).unwrap());
                files.push(name.to_string());
            }
            let publics: Vec<String> = texts.iter().flat_map(|t| crate::toolchain::publics(t)).collect();
            for t in &texts {
                for sym in crate::toolchain::extrns(t) {
                    assert!(publics.contains(&sym), "{}: nadie exporta {sym}", ex.id);
                }
                for inc in crate::toolchain::includes(t) {
                    assert!(files.iter().any(|f| f.eq_ignore_ascii_case(&inc)), "{}: falta {inc}", ex.id);
                }
            }
            for p in ex.procs {
                assert!(publics.contains(&p.name.to_uppercase()), "{}: la solución no exporta {}", ex.id, p.name);
            }
        }
    }
}
