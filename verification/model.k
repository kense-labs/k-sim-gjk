import std;
import sim_gjk from "..";

fn law(index: i64, expected: bool, actual: bool, post: bool) {
    print(index, " ", if expected { 1 } else { 0 }, " ", if actual { 1 } else { 0 }, " ", if post { 1 } else { 0 });
}

fn main() {
    var idx: i64 = 0;
    let bxs: i64[3] = [2, 4, 10];
    let hxs: i64[2] = [-1, 2];
    for bi in 0..3 {
        for hi in 0..2 {
            let bx = bxs[bi];
            let hx = hxs[hi];
            var p = sim_gjk::ConvexPair { ax: 0, ay: 0, ahx: hx, ahy: 2, bx: bx, by: 0, bhx: 2, bhy: 2 };
            let res = sim_gjk::distance_between(p);
            let exp = hx >= 0;
            let exp_g = if bx > hx + 2 { bx - (hx + 2) } else { 0 };
            let post = if exp {
                res.rc == 0 && res.gap_l1 == exp_g && res.separated == (exp_g > 0)
            } else {
                res.rc > 0 && res.gap_l1 == 0
            };
            law(idx, exp, res.ok, post);
            idx += 1;
        }
    }
}
