import std;
import publish_print from "..";

fn main() {
    // A4 210x297 + 3mm bleed -> 216x303 fits in 220x310
    let r = publish_print::check_bleed(210, 297, 3, 3, 220, 310);
    assert(r.ok && r.media_w_mm == 216 && r.media_h_mm == 303);

    let low = publish_print::check_bleed(210, 297, 1, 3, 220, 310);
    assert(!low.ok && low.rc == 2);
    assert(publish_print::print_diagnostic(low.rc) == "insufficient_print_bleed");
    print("E2E OK");
}
