import std;
import vector_path from "..";

fn main() {
    var p = vector_path::PathBuilder { capacity: 8, .. };
    let r1 = vector_path::move_to(p, 10, 20);
    let r2 = vector_path::line_to(p, 50, 80);
    assert(r1.ok && r2.ok && r2.bbox_w == 40 && r2.bbox_h == 60 && r2.count == 2);

    let e = vector_path::move_to(p, 150000, 0);
    assert(!e.ok && e.rc == 1);
    assert(vector_path::path_diagnostic(e.rc) == "coordinate_out_of_bounds");

    var p2 = vector_path::PathBuilder { capacity: 1, .. };
    assert(vector_path::move_to(p2, 0, 0).ok);
    assert(!vector_path::move_to(p2, 1, 1).ok);
    assert(vector_path::path_diagnostic(0) == "ok");
    assert(vector_path::path_diagnostic(1) == "coordinate_out_of_bounds");
    assert(vector_path::path_diagnostic(2) == "path_capacity_exceeded");
    assert(vector_path::path_diagnostic(99) == "unknown_error");
    print("E2E OK");
}
