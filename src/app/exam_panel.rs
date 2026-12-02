//! Pestaña «Examen»: elegir un ejercicio, preparar su carpeta, mostrar el
//! enunciado con pistas y comprobar el programa con los casos de prueba.

use super::{Confirm, Flow, State, Tab, TaskState, Viewer};
use crate::config;
use crate::dosbox::CancelHandle;
use crate::exam::{self, EXERCISES, Exercise, Origin};
use crate::theme;
use crate::toolchain;
use eframe::egui::{self, RichText};
use std::path::{Path, PathBuf};
use std::sync::mpsc::channel;
use std::time::Instant;

/// Ejercicio en curso.
pub struct ExamSession {
    pub index: usize,
    pub dir: PathBuf,
    pub started: Instant,
    /// Cuántas pistas se han mostrado (la primera son los módulos).
    pub hints_shown: usize,
    /// Resultado de cada caso de la última comprobación (`None` = sin correr).
    pub results: Vec<Option<CaseResult>>,
    pub grading: bool,
    pub checked: bool,
}

pub struct CaseResult {
    pub output: String,
    pub finished: bool,
    pub passed: bool,
}

impl ExamSession {
    pub fn exercise(&self) -> &'static Exercise {
        &EXERCISES[self.index]
    }

    fn passed(&self) -> usize {
        self.results.iter().flatten().filter(|r| r.passed).count()
    }
}

/// Carpeta donde el alumno resuelve los ejercicios: `Documentos/Examen`
/// (o `RTASM_EXAM_DIR`, para las pruebas).
fn exam_user_dir() -> std::io::Result<PathBuf> {
    if let Some(dir) = std::env::var_os("RTASM_EXAM_DIR") {
        return Ok(PathBuf::from(dir));
    }
    let base =
        dirs::document_dir().or_else(dirs::home_dir).ok_or_else(|| std::io::Error::other("no home directory"))?;
    Ok(base.join("Examen"))
}

/// Copia (reemplazando) los archivos de biblioteca del ejercicio a `dir`.
fn copy_library(docs: &Path, ex: &Exercise, dir: &Path) -> std::io::Result<()> {
    std::fs::create_dir_all(dir)?;
    for name in ex.library_files() {
        let module = exam::library_module(name).ok_or_else(|| std::io::Error::other(format!("{name}?")))?;
        std::fs::copy(module.source(docs), dir.join(module.file))?;
    }
    Ok(())
}

/// Escribe `text` en `path` con saltos de línea DOS.
fn write_dos(path: &Path, text: &str) -> std::io::Result<()> {
    std::fs::write(path, text.replace('\n', "\r\n"))
}

impl State {
    pub(super) fn toggle_exam_panel(&mut self) {
        self.open_tabs.push(Tab::Exam);
    }

    /// Clic en un ejercicio: si ya se había empezado, preguntar si se sigue.
    pub(super) fn request_exam(&mut self, index: usize) {
        let ex = &EXERCISES[index];
        let started = exam_user_dir().map(|d| d.join(ex.id).join(ex.main_file()).is_file()).unwrap_or(false);
        if started {
            self.confirm_push(Confirm {
                title: self.t("Port.ExamStartedTitle"),
                message: self.t("Port.ExamStartedMsg").replace("{id}", ex.id),
                yes: Flow::StartExam(index, false),
                no: Flow::StartExam(index, true),
                cancel: true,
            });
        } else {
            self.start_exam(index, true);
        }
    }

    /// Prepara la carpeta del ejercicio y abre sus dos archivos. `fresh`
    /// reemplaza lo que el alumno llevaba por las plantillas.
    pub(super) fn start_exam(&mut self, index: usize, fresh: bool) {
        let ex = &EXERCISES[index];
        let Some(docs) = config::find_docs_dir() else {
            self.message = Some((self.t("IDE.OpenError"), self.t("Port.ManualMissing")));
            return;
        };
        let prepared = exam_user_dir().and_then(|base| {
            let dir = base.join(ex.id);
            copy_library(&docs, ex, &dir)?;
            for (file, text) in
                [(ex.main_file(), exam::main_template(ex)), (ex.module.to_string(), exam::module_template(ex))]
            {
                let path = dir.join(file);
                if fresh || !path.is_file() {
                    write_dos(&path, &text)?;
                }
            }
            Ok(dir)
        });
        let dir = match prepared {
            Ok(d) => d,
            Err(e) => {
                self.message = Some((self.t("IDE.OpenError"), e.to_string()));
                return;
            }
        };
        if fresh {
            self.close_docs_in(&dir);
        }
        self.open_path(&dir.join(ex.module), false);
        self.open_path(&dir.join(ex.main_file()), false);
        self.exam = Some(ExamSession {
            index,
            dir,
            started: Instant::now(),
            hints_shown: 0,
            results: Vec::new(),
            grading: false,
            checked: false,
        });
        self.open_tabs.push(Tab::Exam);
    }

    /// Cierra (sin preguntar) los editores de archivos de `dir`: se van a
    /// reemplazar por las plantillas.
    fn close_docs_in(&mut self, dir: &Path) {
        let ids: Vec<u64> = self
            .docs
            .iter()
            .filter(|(_, d)| d.path.as_deref().and_then(Path::parent) == Some(dir))
            .map(|(id, _)| *id)
            .collect();
        for id in ids {
            self.close_tabs.push(Tab::Editor(id));
        }
    }

    pub(super) fn request_solution(&mut self, index: usize) {
        self.confirm_push(Confirm {
            title: self.t("Port.ExamSolution"),
            message: self.t("Port.ExamSolutionConfirm"),
            yes: Flow::ShowSolution(index),
            no: Flow::None,
            cancel: false,
        });
    }

    /// Copia la solución a `EXnn/solucion` (con su biblioteca, para poder
    /// ejecutarla) y la abre.
    pub(super) fn show_solution(&mut self, index: usize) {
        let ex = &EXERCISES[index];
        let Some(docs) = config::find_docs_dir() else { return };
        let copied = exam_user_dir().and_then(|base| {
            let dir = base.join(ex.id).join("solucion");
            copy_library(&docs, ex, &dir)?;
            let src = exam::solution_dir(&docs, ex);
            for file in [ex.main_file(), ex.module.to_string()] {
                std::fs::copy(src.join(&file), dir.join(&file))?;
            }
            Ok(dir)
        });
        match copied {
            Ok(dir) => {
                self.close_docs_in(&dir);
                self.open_path(&dir.join(ex.module), false);
                self.open_path(&dir.join(ex.main_file()), false);
            }
            Err(e) => self.message = Some((self.t("IDE.OpenError"), e.to_string())),
        }
    }

    /// Guarda los archivos del ejercicio y lo comprueba con sus casos.
    pub(super) fn grade_exam(&mut self) {
        if self.task.is_some() {
            self.status = self.t("Port.Busy");
            return;
        }
        let Some(session) = &self.exam else { return };
        let (ex, dir) = (session.exercise(), session.dir.clone());
        let dirty: Vec<u64> = self
            .docs
            .iter()
            .filter(|(_, d)| d.is_dirty() && d.path.as_deref().and_then(Path::parent) == Some(dir.as_path()))
            .map(|(id, _)| *id)
            .collect();
        if !dirty.into_iter().all(|id| self.save_doc(id, false)) {
            return;
        }
        let Some((dosbox, bin_dir)) = self.check_backend() else { return };
        let req = toolchain::Request {
            steps: Vec::new(),
            source: dir.join(ex.main_file()),
            text_hash: 0,
            tasm_args: self.settings.tasm_args.clone(),
            tlink_args: self.settings.tlink_args.clone(),
            use_launcher: false,
            silent: self.settings.silent_tools,
            bin_dir,
            dosbox,
            launcher_msg: String::new(),
        };
        let inputs: Vec<Vec<u8>> = ex.cases.iter().map(exam::Case::input_bytes).collect();
        if let Some(s) = &mut self.exam {
            s.results = ex.cases.iter().map(|_| None).collect();
            s.grading = true;
            s.checked = true;
        }
        let (tx, rx) = channel();
        let cancel = CancelHandle::default();
        let c2 = cancel.clone();
        let i18n = self.i18n.clone();
        std::thread::spawn(move || toolchain::grade(req, inputs, tx, c2, move |k| i18n.t(k)));
        let label = self.t("Port.ExamChecking");
        self.status = format!("{label}…");
        self.task = Some(TaskState { rx, cancel, label, started: Instant::now(), terminal: false });
    }

    pub(super) fn record_case(&mut self, index: usize, output: String, finished: bool) {
        let Some(s) = &mut self.exam else { return };
        let ex = s.exercise();
        let Some(case) = ex.cases.get(index) else { return };
        let passed = finished && exam::case_passes(case.expected, &output, ex.match_case);
        if let Some(slot) = s.results.get_mut(index) {
            *slot = Some(CaseResult { output, finished, passed });
        }
    }

    pub(super) fn grading_finished(&mut self) {
        if let Some(s) = &mut self.exam {
            s.grading = false;
        }
    }
}

/// Lo que se pidió desde la pestaña (se hace después de dibujarla).
enum Request {
    Pick(usize),
    Back,
    OpenFiles,
    Grade,
    Solution,
    Folder,
}

impl Viewer<'_> {
    pub(super) fn exam_tab(&mut self, ui: &mut egui::Ui) {
        let mut request = None;
        egui::ScrollArea::vertical().auto_shrink([false, false]).show(ui, |ui| {
            ui.add_space(4.0);
            match &self.s.exam {
                None => catalog_view(ui, self.s, &mut request),
                Some(_) => session_view(ui, self.s, &mut request),
            }
        });
        let s = &mut *self.s;
        match request {
            Some(Request::Pick(i)) => s.request_exam(i),
            Some(Request::Back) => s.exam = None,
            Some(Request::OpenFiles) => {
                if let Some(session) = &s.exam {
                    let (ex, dir) = (session.exercise(), session.dir.clone());
                    s.open_path(&dir.join(ex.module), false);
                    s.open_path(&dir.join(ex.main_file()), false);
                }
            }
            Some(Request::Grade) => s.grade_exam(),
            Some(Request::Solution) => {
                if let Some(i) = s.exam.as_ref().map(|e| e.index) {
                    s.request_solution(i);
                }
            }
            Some(Request::Folder) => {
                if let Some(d) = s.exam.as_ref().map(|e| e.dir.clone()) {
                    let _ = open::that_detached(d);
                }
            }
            None => {}
        }
    }
}

fn catalog_view(ui: &mut egui::Ui, s: &State, request: &mut Option<Request>) {
    ui.heading(format!("🎓 {}", s.t("Port.ExamTitle")));
    ui.label(s.t("Port.ExamIntro"));
    for level in 1..=3u8 {
        ui.add_space(10.0);
        let minutes = EXERCISES.iter().find(|e| e.level == level).map(|e| e.time_limit().as_secs() / 60).unwrap_or(0);
        ui.label(
            RichText::new(format!("{} · {minutes} min", s.t(&format!("Port.ExamLevel{level}")))).strong().size(15.0),
        );
        ui.separator();
        for (i, ex) in EXERCISES.iter().enumerate().filter(|(_, e)| e.level == level) {
            let text = RichText::new(format!("{}   {}", ex.id, ex.title));
            if ui.add(egui::Button::new(text).frame(false)).on_hover_text(ex.statement).clicked() {
                *request = Some(Request::Pick(i));
            }
        }
    }
}

fn session_view(ui: &mut egui::Ui, s: &mut State, request: &mut Option<Request>) {
    let busy = s.task.is_some();
    let c = theme::colors(s.settings.ide_theme);
    let t = |k: &str| s.t(k);
    let Some(session) = &s.exam else { return };
    let ex = session.exercise();

    ui.horizontal(|ui| {
        if ui.button(format!("⬅ {}", t("Port.ExamBack"))).clicked() {
            *request = Some(Request::Back);
        }
        let elapsed = session.started.elapsed().as_secs();
        let limit = ex.time_limit().as_secs();
        let color = if elapsed > limit { c.error } else { c.dim };
        ui.label(
            RichText::new(format!("⏱ {:02}:{:02} / {} min", elapsed / 60, elapsed % 60, limit / 60))
                .color(color)
                .monospace(),
        );
    });
    ui.ctx().request_repaint_after(std::time::Duration::from_secs(1));
    ui.add_space(4.0);
    ui.heading(format!("{} · {}", ex.id, ex.title));
    ui.add_space(4.0);
    ui.label(ex.statement);
    ui.add_space(6.0);
    ui.label(RichText::new(t("Port.ExamExample")).strong());
    code_block(ui, ex.example);

    ui.add_space(8.0);
    ui.label(
        RichText::new(t("Port.ExamYouWrite").replace("{main}", &ex.main_file()).replace("{module}", ex.module))
            .strong(),
    );
    for p in ex.procs {
        procedure_view(ui, s, p, false);
    }

    ui.add_space(8.0);
    let total_hints = 1 + ex.hints.len();
    ui.label(RichText::new(t("Port.ExamHints")).strong().size(15.0));
    for k in 0..session.hints_shown.min(total_hints) {
        ui.add_space(2.0);
        if k == 0 {
            ui.label(t("Port.ExamHintModules"));
            for m in ex.library_modules() {
                let new =
                    if m.origin == Origin::Exam { format!("  ({})", t("Port.ExamNewModule")) } else { String::new() };
                ui.label(RichText::new(format!("{}{new}", m.file)).monospace().strong());
                ui.label(RichText::new(m.summary).weak());
                for p in m.procs {
                    procedure_view(ui, s, p, true);
                }
            }
        } else {
            ui.label(format!("{k}. {}", ex.hints[k - 1]));
        }
    }
    let shown = session.hints_shown;
    let mut show_more = false;
    if shown < total_hints {
        let label = t("Port.ExamShowHint")
            .replace("{n}", &(shown + 1).to_string())
            .replace("{total}", &total_hints.to_string());
        show_more = ui.button(label).clicked();
    }

    ui.add_space(10.0);
    ui.horizontal_wrapped(|ui| {
        if ui
            .add_enabled(
                !busy,
                egui::Button::new(RichText::new(format!("✔ {}", t("Port.ExamCheck"))).strong().color(c.success)),
            )
            .clicked()
        {
            *request = Some(Request::Grade);
        }
        if ui.button(format!("📂 {}", t("Port.ExamOpenFiles"))).clicked() {
            *request = Some(Request::OpenFiles);
        }
        if ui.button(format!("🗁 {}", t("Port.ExamFolder"))).clicked() {
            *request = Some(Request::Folder);
        }
        if ui.button(format!("📖 {}", t("Port.ExamSolution"))).clicked() {
            *request = Some(Request::Solution);
        }
    });
    ui.label(RichText::new(t("Port.ExamCheckHelp")).small().color(c.dim));

    if session.checked {
        ui.add_space(8.0);
        results_view(ui, s, session);
    }
    if show_more && let Some(session) = &mut s.exam {
        session.hints_shown += 1;
    }
}

fn procedure_view(ui: &mut egui::Ui, s: &State, p: &exam::Procedure, weak: bool) {
    ui.indent(p.name, |ui| {
        ui.label(RichText::new(p.name).monospace().strong());
        let line = |label: String, text: &str| format!("{label} {}", text.replace('\n', " · "));
        let body = format!(
            "{}\n{}\n{}",
            p.summary,
            line(s.t("Port.ExamParams"), p.params),
            line(s.t("Port.ExamReturns"), p.returns)
        );
        ui.label(if weak { RichText::new(body).weak() } else { RichText::new(body) });
    });
}

fn results_view(ui: &mut egui::Ui, s: &State, session: &ExamSession) {
    let c = theme::colors(s.settings.ide_theme);
    let ex = session.exercise();
    let total = ex.cases.len();
    let passed = session.passed();
    let summary = s.t("Port.ExamPassed").replace("{ok}", &passed.to_string()).replace("{total}", &total.to_string());
    let color = if passed == total { c.success } else { c.warning };
    ui.label(RichText::new(summary).strong().size(15.0).color(color));
    if !session.grading && passed == total && total > 0 {
        ui.label(RichText::new(s.t("Port.ExamAllPassed")).color(c.success));
    }
    for (i, case) in ex.cases.iter().enumerate() {
        ui.add_space(4.0);
        let result = session.results.get(i).and_then(Option::as_ref);
        let (mark, mark_color) = match result {
            Some(r) if r.passed => ("✔", c.success),
            Some(_) => ("✘", c.error),
            None if session.grading => ("…", c.dim),
            None => ("–", c.dim),
        };
        ui.horizontal(|ui| {
            ui.label(RichText::new(mark).color(mark_color).strong());
            ui.label(RichText::new(format!("{} {}", s.t("Port.ExamCase"), i + 1)).strong());
        });
        ui.indent(("case", i), |ui| {
            ui.label(RichText::new(s.t("Port.ExamInput")).small());
            code_block(ui, &case.input.join("\n"));
            ui.label(RichText::new(s.t("Port.ExamExpected")).small());
            code_block(ui, &case.expected.join("\n…\n"));
            if let Some(r) = result {
                ui.label(RichText::new(s.t("Port.ExamGot")).small());
                code_block(ui, r.output.trim_end());
                if !r.finished {
                    ui.label(RichText::new(s.t("Port.ExamNotFinished")).small().color(c.error));
                }
            }
        });
    }
}

fn code_block(ui: &mut egui::Ui, text: &str) {
    egui::Frame::group(ui.style()).show(ui, |ui| {
        ui.add(egui::Label::new(RichText::new(text).monospace()).selectable(true));
    });
}

/// Para las capturas de prueba: el número de ejercicio de `examN`.
pub(super) fn devshot_exercise(mode: &str, prefix: &str) -> Option<usize> {
    mode.strip_prefix(prefix)?.parse::<usize>().ok().filter(|i| *i < EXERCISES.len())
}

/// Para las capturas de prueba: pone la solución en la carpeta del ejercicio.
pub(super) fn devshot_use_solution(s: &State) {
    let (Some(session), Some(docs)) = (&s.exam, config::find_docs_dir()) else { return };
    let ex = session.exercise();
    for file in [ex.main_file(), ex.module.to_string()] {
        let _ = std::fs::copy(exam::solution_dir(&docs, ex).join(&file), session.dir.join(&file));
    }
}
