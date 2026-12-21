namespace sim_gjk_core;

import std;

inline fn axis_gap(ca: i64, ha: i64, cb: i64, hb: i64) -> i64 {
    let d = abs(ca - cb) - (ha + hb);
    return if d > 0 { d } else { 0 };
}
