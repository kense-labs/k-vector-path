import std;
import vector_path from "..";

fn law(index: i64, expected: bool, actual: bool, post: bool) {
    print(index, " ", if expected { 1 } else { 0 }, " ", if actual { 1 } else { 0 }, " ", if post { 1 } else { 0 });
}

fn main() {
    var idx: i64 = 0;
    let xs:   i64[4] = [-150000, -10, 50, 150000];
    let caps: i64[2] = [0, 4];
    for xi in 0..4 {
        for ci in 0..2 {
            let x = xs[xi];
            let cap = caps[ci];
            var p = vector_path::PathBuilder { capacity: cap, .. };
            let res = vector_path::move_to(p, x, 20);
            let exp = (abs(x) <= 100000) && (cap > 0);
            let post = if exp {
                res.rc == 0 && res.count == 1 && p.cur_x == x
            } else {
                res.rc > 0 && p.count == 0
            };
            law(idx, exp, res.ok, post);
            idx += 1;
        }
    }
}
