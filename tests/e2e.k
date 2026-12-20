import std;
import sim_gjk from "..";

fn main() {
    var p = sim_gjk::ConvexPair { ax: 0, ay: 0, ahx: 2, ahy: 2, bx: 10, by: 0, bhx: 2, bhy: 2 };
    let r = sim_gjk::distance_between(p);
    assert(r.ok && r.separated && r.gap_l1 == 6);

    var bad = sim_gjk::ConvexPair { ax: 0, ay: 0, ahx: -1, ahy: 2, bx: 10, by: 0, bhx: 2, bhy: 2 };
    let e = sim_gjk::distance_between(bad);
    assert(!e.ok && e.rc == 1);
    assert(sim_gjk::gjk_diagnostic(e.rc) == "negative_convex_extent");
    assert(sim_gjk::gjk_diagnostic(0) == "ok");
    assert(sim_gjk::gjk_diagnostic(1) == "negative_convex_extent");
    assert(sim_gjk::gjk_diagnostic(99) == "unknown_error");
    print("E2E OK");
}
