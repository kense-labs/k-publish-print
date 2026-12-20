import std;
import publish_print from "..";

fn main() {
    // A4 210x297 + 3mm bleed -> 216x303 fits in 220x310
    let r = publish_print::check_bleed(210, 297, 3, 3, 220, 310);
    assert(r.ok && r.media_w_mm == 216 && r.media_h_mm == 303);

    let low = publish_print::check_bleed(210, 297, 1, 3, 220, 310);
    assert(!low.ok && low.rc == 2);
    assert(publish_print::print_diagnostic(low.rc) == "insufficient_print_bleed");

    let e1 = publish_print::check_bleed(0, 297, 3, 3, 220, 310);
    assert(!e1.ok && e1.rc == 1);
    let e3 = publish_print::check_bleed(210, 297, 10, 3, 220, 310);
    assert(!e3.ok && e3.rc == 3);
    assert(publish_print::print_diagnostic(0) == "ok");
    assert(publish_print::print_diagnostic(1) == "invalid_trim_box_dimensions");
    assert(publish_print::print_diagnostic(3) == "bleed_exceeds_media_sheet");
    print("E2E OK");
}
