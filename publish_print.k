namespace publish_print;

import std;
import .internal.publish_print_core;

struct BleedCheck {
    ok:         bool = false,
    rc:         i64  = 0,
    media_w_mm: i64  = 0,
    media_h_mm: i64  = 0,
}

inline fn print_diagnostic(rc: i64) -> const u8[:] {
    if rc == 0 { return "ok"; }
    if rc == 1 { return "invalid_trim_box_dimensions"; }
    if rc == 2 { return "insufficient_print_bleed"; }
    return "bleed_exceeds_media_sheet";
}

inline fn check_bleed(trim_w: i64, trim_h: i64, bleed_mm: i64, min_bleed_mm: i64, sheet_w: i64, sheet_h: i64) -> BleedCheck {
    if trim_w <= 0 || trim_h <= 0 || min_bleed_mm < 0 || sheet_w <= 0 || sheet_h <= 0 {
        return BleedCheck { ok: false, rc: 1, .. };
    }
    if bleed_mm < min_bleed_mm {
        return BleedCheck { ok: false, rc: 2, .. };
    }
    let mw = publish_print_core::media_span(trim_w, bleed_mm);
    let mh = publish_print_core::media_span(trim_h, bleed_mm);
    if mw > sheet_w || mh > sheet_h {
        return BleedCheck { ok: false, rc: 3, media_w_mm: mw, media_h_mm: mh };
    }
    return BleedCheck { ok: true, rc: 0, media_w_mm: mw, media_h_mm: mh };
}
