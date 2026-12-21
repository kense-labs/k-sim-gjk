namespace sim_gjk;

import std;
import .internal.sim_gjk_core;

struct ConvexPair {
    ax:  i64 = 0,
    ay:  i64 = 0,
    ahx: i64 = 2,
    ahy: i64 = 2,
    bx:  i64 = 10,
    by:  i64 = 0,
    bhx: i64 = 2,
    bhy: i64 = 2,
}

struct GjkResult {
    ok:        bool = false,
    rc:        i64  = 0,
    separated: bool = false,
    gap_l1:    i64  = 0,
}

inline fn gjk_diagnostic(rc: i64) -> const u8[:] {
    if rc == 0 { return "ok"; }
    if rc == 1 { return "negative_convex_extent"; }
    return "unknown_error";
}

inline fn distance_between(req: ConvexPair&) -> GjkResult {
    if req.ahx < 0 || req.ahy < 0 || req.bhx < 0 || req.bhy < 0 {
        return GjkResult { ok: false, rc: 1, .. };
    }
    let gx = sim_gjk_core::axis_gap(req.ax, req.ahx, req.bx, req.bhx);
    let gy = sim_gjk_core::axis_gap(req.ay, req.ahy, req.by, req.bhy);
    let gap = gx + gy;
    return GjkResult { ok: true, rc: 0, separated: gap > 0, gap_l1: gap };
}
