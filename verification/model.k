import std;
import publish_print from "..";

fn law(index: i64, expected: bool, actual: bool, post: bool) {
    print(index, " ", if expected { 1 } else { 0 }, " ", if actual { 1 } else { 0 }, " ", if post { 1 } else { 0 });
}

fn main() {
    var idx: i64 = 0;
    let blds: const i64[4] = [0, 2, 3, 6];
    let sws:  const i64[4] = [210, 216, 220, 230];
    for bi in 0..4 {
        for si in 0..4 {
            let mw = 210 + blds[bi] * 2;
            let exp = blds[bi] >= 3 && mw <= sws[si];
            let r = publish_print::check_bleed(210, 297, blds[bi], 3, sws[si], 320);
            let post = if exp { r.rc == 0 && r.media_w_mm == mw } else { r.rc > 0 };
            law(idx, exp, r.ok, post);
            idx += 1;
        }
    }
}
