//! Tabla ASCII (página de códigos 437, la de DOS): una ventana con los 256
//! códigos. Al hacer clic en un carácter o en uno de sus valores se copia al
//! portapapeles.

use eframe::egui::{self, RichText};

/// Hexadecimal como se escribe en TASM: con `h` y un 0 delante si empieza con
/// letra (`41h`, `0Dh`, `0FFh`).
pub fn tasm_hex(code: u8) -> String {
    let hex = format!("{code:02X}");
    if hex.starts_with(|c: char| c.is_ascii_alphabetic()) { format!("0{hex}h") } else { format!("{hex}h") }
}

const CONTROL_NAMES: [&str; 32] = [
    "NUL", "SOH", "STX", "ETX", "EOT", "ENQ", "ACK", "BEL", "BS", "HT", "LF", "VT", "FF", "CR", "SO", "SI", "DLE",
    "DC1", "DC2", "DC3", "DC4", "NAK", "SYN", "ETB", "CAN", "EM", "SUB", "ESC", "FS", "GS", "RS", "US",
];

/// Nombre de los caracteres de control (0-31 y 127).
pub fn control_name(code: u8) -> Option<&'static str> {
    match code {
        0..=31 => Some(CONTROL_NAMES[code as usize]),
        127 => Some("DEL"),
        _ => None,
    }
}

/// Carácter imprimible del código (ASCII o página 437); `None` si es de control.
fn printable(code: u8) -> Option<char> {
    if control_name(code).is_some() {
        return None;
    }
    if code < 0x80 { Some(code as char) } else { crate::dosbox::CP437_HIGH.chars().nth((code - 0x80) as usize) }
}

/// Lo que se ve en la tabla: el nombre si es de control, `SP` para el espacio
/// y el carácter de la página 437 en los demás.
pub fn label(code: u8) -> String {
    match (code, control_name(code), printable(code)) {
        (32, _, _) => "SP".into(),
        (_, Some(name), _) => name.into(),
        (_, None, Some(c)) => c.to_string(),
        _ => String::new(),
    }
}

/// Lo que se copia al hacer clic en el carácter: el propio carácter, o su
/// valor en hexadecimal si es de control (no se puede pegar en el código).
pub fn copy_text(code: u8) -> String {
    match printable(code) {
        Some(c) => c.to_string(),
        None => tasm_hex(code),
    }
}

/// Qué mitad de la tabla se ve.
#[derive(Clone, Copy, PartialEq, Eq, Default)]
enum Half {
    #[default]
    Ascii,
    Extended,
}

/// Ventana flotante con la tabla. `t` traduce los textos de la interfaz.
pub fn window(ctx: &egui::Context, open: &mut bool, t: &dyn Fn(&str) -> String) {
    if !*open {
        return;
    }
    let state_id = egui::Id::new("ascii-table");
    let (mut half, mut copied): (Half, Option<String>) = ctx.data(|d| d.get_temp(state_id)).unwrap_or_default();
    egui::Window::new(format!("🔣 {}", t("Port.AsciiTitle")))
        .open(open)
        .resizable(true)
        .default_size([640.0, 760.0])
        .show(ctx, |ui| {
            ui.horizontal(|ui| {
                ui.selectable_value(&mut half, Half::Ascii, "0 – 127");
                ui.selectable_value(&mut half, Half::Extended, format!("128 – 255 ({})", t("Port.AsciiCodePage")));
            });
            ui.label(RichText::new(t("Port.AsciiHelp")).small().weak());
            match &copied {
                Some(text) => ui.label(RichText::new(t("Port.AsciiCopied").replace("{text}", text)).strong()),
                None => ui.label(" "),
            };
            ui.separator();
            let range = match half {
                Half::Ascii => 0u8..=127,
                Half::Extended => 128u8..=255,
            };
            egui::ScrollArea::vertical().auto_shrink([false, false]).show(ui, |ui| {
                egui::Grid::new("ascii-grid").spacing([6.0, 4.0]).show(ui, |ui| {
                    for code in range {
                        if let Some(text) = cell(ui, code) {
                            ui.ctx().copy_text(text.clone());
                            copied = Some(text);
                        }
                        if code % 8 == 7 {
                            ui.end_row();
                        }
                    }
                });
            });
        });
    ctx.data_mut(|d| d.insert_temp(state_id, (half, copied)));
}

/// Una celda: el carácter grande y debajo su valor decimal y hexadecimal.
/// Regresa lo que hay que copiar si se hizo clic en algo.
fn cell(ui: &mut egui::Ui, code: u8) -> Option<String> {
    let mut clicked = None;
    ui.vertical_centered(|ui| {
        ui.set_min_width(64.0);
        let glyph = label(code);
        let size = if glyph.chars().count() > 1 { 12.0 } else { 20.0 };
        let tip = format!("{code} · {} · {}", tasm_hex(code), format_args!("{code:08b}b"));
        if ui
            .add(egui::Button::new(RichText::new(glyph).monospace().size(size)).min_size([46.0, 30.0].into()))
            .on_hover_text(tip)
            .clicked()
        {
            clicked = Some(copy_text(code));
        }
        ui.horizontal(|ui| {
            ui.spacing_mut().item_spacing.x = 4.0;
            if ui.add(egui::Button::new(RichText::new(code.to_string()).size(12.0)).frame(false)).clicked() {
                clicked = Some(code.to_string());
            }
            if ui.add(egui::Button::new(RichText::new(tasm_hex(code)).size(12.0).weak()).frame(false)).clicked() {
                clicked = Some(tasm_hex(code));
            }
        });
    });
    clicked
}

#[cfg(test)]
mod tests {
    use super::*;

    #[test]
    fn hex_has_a_leading_zero_when_it_starts_with_a_letter() {
        assert_eq!(tasm_hex(0x41), "41h");
        assert_eq!(tasm_hex(0x0D), "0Dh");
        assert_eq!(tasm_hex(0xFF), "0FFh");
        assert_eq!(tasm_hex(0x00), "00h");
    }

    #[test]
    fn control_characters_have_names() {
        assert_eq!(control_name(0), Some("NUL"));
        assert_eq!(control_name(10), Some("LF"));
        assert_eq!(control_name(13), Some("CR"));
        assert_eq!(control_name(27), Some("ESC"));
        assert_eq!(control_name(127), Some("DEL"));
        assert_eq!(control_name(65), None);
    }

    #[test]
    fn label_shows_names_space_and_code_page_437() {
        assert_eq!(label(13), "CR");
        assert_eq!(label(32), "SP");
        assert_eq!(label(65), "A");
        assert_eq!(label(0x82), "é");
        assert_eq!(label(0xC9), "╔");
    }

    #[test]
    fn copying_gives_the_character_or_the_hex_of_a_control() {
        assert_eq!(copy_text(65), "A");
        assert_eq!(copy_text(32), " ");
        assert_eq!(copy_text(0xA4), "ñ");
        assert_eq!(copy_text(13), "0Dh");
    }
}
