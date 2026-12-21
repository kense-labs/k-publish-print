namespace publish_print_core;

import std;

inline fn media_span(trim: i64, bleed: i64) -> i64 {
    return trim + bleed * 2;
}
